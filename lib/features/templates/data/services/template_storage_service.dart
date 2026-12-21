import 'dart:async';
import 'dart:typed_data';

import 'package:firebase_storage/firebase_storage.dart';

// Mando a distancia que la capa de presentacion crea y pasa al servicio para
// poder pausar, reanudar o cancelar una subida en curso desde los botones de
// la UI. El servicio escucha los cambios de estado de este controller en
// cada tick del bucle de progreso y los traduce en llamadas al UploadTask
// subyacente (pause / resume / cancel).
//
// Es intencionalmente ligero: no mantiene referencias al UploadTask ni sabe
// nada del servicio; solo expone un estado observable y los metodos para
// cambiarlo. Esto permite a la UI construir uno ANTES de arrancar la subida
// y mantenerlo vivo mas alla del ciclo de un archivo concreto.
enum UploadControlState { running, paused, cancelled }

class UploadController {
  // Estado actual del mando. Arranca siempre en running y solo puede pasar
  // a cancelled cuando el usuario pulsa "Cancelar"; paused es reversible.
  UploadControlState _state = UploadControlState.running;

  // Notifica a los suscriptores cada vez que cambia el estado, para que la
  // UI pueda repintar botones y mensajes sin esperar al siguiente tick de
  // progreso que emita el servicio.
  final _notifier = StreamController<UploadControlState>.broadcast();

  UploadControlState get state => _state;
  Stream<UploadControlState> get stateStream => _notifier.stream;

  bool get isRunning => _state == UploadControlState.running;
  bool get isPaused => _state == UploadControlState.paused;
  bool get isCancelled => _state == UploadControlState.cancelled;

  // Solicita pausar la subida en curso. La pausa es efectiva en el proximo
  // tick del bucle de progreso del servicio, que lo traducira en una
  // llamada a UploadTask.pause() del Firebase SDK.
  void pause() {
    if (_state != UploadControlState.running) return;
    _state = UploadControlState.paused;
    if (!_notifier.isClosed) _notifier.add(_state);
  }

  // Solicita reanudar una subida previamente pausada.
  void resume() {
    if (_state != UploadControlState.paused) return;
    _state = UploadControlState.running;
    if (!_notifier.isClosed) _notifier.add(_state);
  }

  // Solicita cancelar permanentemente la subida. No es reversible; el
  // llamante tendra que crear un nuevo UploadController para reintentar.
  void cancel() {
    if (_state == UploadControlState.cancelled) return;
    _state = UploadControlState.cancelled;
    if (!_notifier.isClosed) _notifier.add(_state);
  }

  // Libera recursos. Debe llamarse cuando la UI termine de usar el
  // controller (p. ej. desde dispose() del State correspondiente).
  Future<void> dispose() async {
    await _notifier.close();
  }
}

// Excepcion lanzada cuando el usuario cancela la subida desde la UI. Se
// diferencia del resto de errores para que la capa de presentacion pueda
// tratarla de forma especial (no mostrar dialogo de error, solo volver al
// estado inicial de la preview).
class UploadCancelledByUser implements Exception {
  const UploadCancelledByUser();
  @override
  String toString() => 'UploadCancelledByUser: upload cancelled by the user';
}

// Snapshot del progreso de una subida individual en curso, emitido por la
// corriente que devuelve cada metodo de subida. La capa de presentacion se
// suscribe a esa corriente para pintar el porcentaje, el tiempo transcurrido
// y el tiempo restante estimado basandose en la velocidad real de los
// ultimos segundos de transferencia.
class UploadProgress {
  // Bytes ya transferidos al servidor en el intento actual.
  final int bytesTransferred;

  // Bytes totales del archivo que se esta subiendo.
  final int totalBytes;

  // Segundos transcurridos desde el inicio del intento actual.
  final int elapsedSeconds;

  // Segundos restantes estimados hasta completar la subida, calculados a
  // partir de la velocidad real promedio de los ultimos segundos. Es null
  // mientras no haya datos suficientes para calcularlo con fiabilidad.
  final int? estimatedRemainingSeconds;

  // Indica si la subida lleva un periodo prolongado sin transferir bytes
  // nuevos (vease _kStallWarningSeconds). La UI puede usarlo para mostrar
  // un aviso suave antes de que se agote el timeout de cancelacion y evitar
  // que el usuario crea que la aplicacion esta colgada.
  final bool isStalled;

  // Indica si la subida esta actualmente pausada por decision del usuario
  // desde la UI. Cuando es true, la UI muestra un estado "Pausado" en lugar
  // del porcentaje y tiempos dinamicos, y los chequeos de estancamiento
  // quedan en pausa (una subida pausada no se cancela por timeout).
  final bool isPaused;

  const UploadProgress({
    required this.bytesTransferred,
    required this.totalBytes,
    required this.elapsedSeconds,
    required this.estimatedRemainingSeconds,
    this.isStalled = false,
    this.isPaused = false,
  });

  // Fraccion del archivo subida, entre 0.0 y 1.0, apta para pasarla al valor
  // de un LinearProgressIndicator o para calcular el porcentaje en pantalla.
  double get fraction {
    if (totalBytes <= 0) return 0;
    return bytesTransferred / totalBytes;
  }

  // Porcentaje entero de la subida, apto para mostrar al usuario.
  int get percent {
    return (fraction * 100).clamp(0, 100).round();
  }
}

// Servicio responsable de subir los archivos multimedia de una plantilla
// Personalizada a Firebase Storage. Encapsula la logica de reintentos con
// backoff exponencial, el calculo del timeout proporcional al tamano del
// archivo y la emision de eventos de progreso reales en tiempo real a la
// capa de presentacion para mostrar un feedback honesto al usuario.
//
// El patron de reintentos es el estandar de la industria: 3 intentos por
// archivo, con esperas de 1s, 2s y 4s entre ellos, para absorber picos de
// red transitorios sin molestar al usuario y solo mostrar error cuando la
// red realmente no deja completar la operacion.
//
// Cada intento tiene su propio timeout proporcional al tamano del archivo,
// calculado como max(20 segundos, tamano_en_MB * 10 segundos). Esto evita
// que una desconexion de red prolongada deje al usuario esperando varios
// minutos mientras el SDK de Firebase Storage se cuelga esperando a que
// vuelva la conectividad.
//
// Las rutas de archivos siguen el patron:
//   templates/{templateId}/items/{itemId}/{tipo}/file.{ext}
//
// donde {tipo} es "image", "audio" o "video". Esta jerarquia tiene cada
// nivel con un significado explicito, encaja con las reglas de seguridad
// de Firebase Storage (que validan tamano y contentType por tipo) y deja
// sitio para anadir archivos adicionales del mismo tipo en el futuro (por
// ejemplo, miniaturas de imagenes) sin romper la estructura ya existente.
class TemplateStorageService {
  // Constructor privado — patron Singleton.
  TemplateStorageService._();

  // Expone la instancia global reutilizable.
  static final TemplateStorageService instance = TemplateStorageService._();

  // Referencia a la raiz de Firebase Storage para la app.
  final FirebaseStorage _storage = FirebaseStorage.instance;

  // Numero maximo de intentos de subida por archivo antes de dar error.
  static const int _kMaxUploadAttempts = 3;

  // Esperas en segundos entre reintentos, con progresion exponencial.
  static const List<int> _kRetryDelaysSeconds = [1, 2, 4];

  // Segundos sin ningun byte transferido tras los cuales se considera que la
  // subida esta estancada y se cancela el intento actual. Este enfoque es
  // independiente del tamano del archivo (un video enorme subiendo lento
  // esta vivo; un archivo pequeno parado 60 segundos esta muerto) y evita
  // que el usuario espere varios minutos ante una red caida.
  static const int _kStallTimeoutSeconds = 60;

  // Segundos sin progreso tras los cuales se emite al llamante una senal de
  // "subida estancada" (sin cancelar nada), para que la UI pueda mostrar un
  // aviso suave al usuario antes de que se agote el timeout de cancelacion.
  static const int _kStallWarningSeconds = 30;

  // Sube la imagen de un item a Storage emitiendo progreso en tiempo real
  // y, al finalizar, la URL publica de descarga como ultimo evento (que el
  // llamante puede ignorar si solo le interesa saber cuando acaba).
  Stream<UploadResult> uploadItemImage({
    required String templateId,
    required String itemId,
    required Uint8List bytes,
    String contentType = 'image/jpeg',
    String extension = 'jpg',
    UploadController? controller,
  }) {
    final path = 'templates/$templateId/items/$itemId/image/file.$extension';
    return _uploadWithRetry(
      path: path,
      bytes: bytes,
      contentType: contentType,
      controller: controller,
    );
  }

  // Sube el audio de un item a Storage emitiendo progreso en tiempo real.
  Stream<UploadResult> uploadItemAudio({
    required String templateId,
    required String itemId,
    required Uint8List bytes,
    String? contentType,
    String? extension,
    UploadController? controller,
  }) {
    final resolvedExtension =
        extension ?? _extensionFromAudioContentType(contentType);
    final resolvedContentType = contentType ?? 'audio/mpeg';
    final path =
        'templates/$templateId/items/$itemId/audio/file.$resolvedExtension';
    return _uploadWithRetry(
      path: path,
      bytes: bytes,
      contentType: resolvedContentType,
      controller: controller,
    );
  }

  // Sube el video de un item a Storage emitiendo progreso en tiempo real.
  Stream<UploadResult> uploadItemVideo({
    required String templateId,
    required String itemId,
    required Uint8List bytes,
    String? contentType,
    String? extension,
    UploadController? controller,
  }) {
    final resolvedExtension =
        extension ?? _extensionFromVideoContentType(contentType);
    final resolvedContentType = contentType ?? 'video/mp4';
    final path =
        'templates/$templateId/items/$itemId/video/file.$resolvedExtension';
    return _uploadWithRetry(
      path: path,
      bytes: bytes,
      contentType: resolvedContentType,
      controller: controller,
    );
  }

  // Elimina la carpeta completa de una plantilla en Storage. Se utiliza como
  // cleanup cuando la operacion global de guardado falla despues de haber
  // subido ya algunos archivos, para no dejar huerfanos en el bucket.
  //
  // La operacion es best-effort: si algun archivo no se puede eliminar, se
  // ignora silenciosamente para no enmascarar el error original que motivo
  // el cleanup.
  Future<void> deleteTemplateFolder(String templateId) async {
    try {
      final ref = _storage.ref('templates/$templateId');
      final listResult = await ref.listAll();

      // Elimina recursivamente todos los subdirectorios de items.
      for (final prefix in listResult.prefixes) {
        await _deletePrefixRecursively(prefix);
      }

      // Elimina los archivos directos de la carpeta (por si los hubiera).
      for (final item in listResult.items) {
        try {
          await item.delete();
        } catch (_) {
          // Ignorado: cleanup best-effort.
        }
      }
    } catch (_) {
      // Ignorado: cleanup best-effort. El error original ya se esta
      // propagando al llamante y es el que debe ver el usuario.
    }
  }

  // Elimina recursivamente todos los archivos bajo una referencia de carpeta.
  Future<void> _deletePrefixRecursively(Reference prefix) async {
    try {
      final listResult = await prefix.listAll();

      for (final subPrefix in listResult.prefixes) {
        await _deletePrefixRecursively(subPrefix);
      }

      for (final item in listResult.items) {
        try {
          await item.delete();
        } catch (_) {
          // Ignorado: cleanup best-effort.
        }
      }
    } catch (_) {
      // Ignorado: cleanup best-effort.
    }
  }

  // Sube un archivo a la ruta indicada emitiendo eventos de progreso reales
  // en tiempo real durante el intento activo, con reintentos automaticos en
  // caso de fallo y cancelacion por estancamiento (sin bytes nuevos durante
  // _kStallTimeoutSeconds) para evitar colgarse eternamente ante caidas de
  // red o servidores no responsivos.
  //
  // La corriente emite primero varios UploadResult.progress mientras la
  // subida avanza, y termina emitiendo exactamente un UploadResult.success
  // con la URL de descarga definitiva. Si los tres intentos fallan, propaga
  // el ultimo error como error de la corriente.
  Stream<UploadResult> _uploadWithRetry({
    required String path,
    required Uint8List bytes,
    required String contentType,
    UploadController? controller,
  }) async* {
    Object? lastError;
    StackTrace? lastStack;

    for (int attempt = 0; attempt < _kMaxUploadAttempts; attempt++) {
      // Si el usuario cancelo entre intentos, aborta sin molestarlo con un
      // nuevo intento ni con un dialogo de error de red.
      if (controller?.isCancelled == true) {
        throw const UploadCancelledByUser();
      }
      try {
        yield* _singleAttempt(
          path: path,
          bytes: bytes,
          contentType: contentType,
          controller: controller,
        );
        // Si el intento termino sin excepcion, la subida fue un exito y ya
        // emitimos el UploadResult.success desde _singleAttempt, por lo que
        // solo falta cortar el bucle de reintentos.
        return;
      } on UploadCancelledByUser {
        // La cancelacion del usuario no debe reintentarse ni oculta con el
        // texto generico de "error de red": se propaga tal cual al llamante
        // para que decida como mostrarsela (si hace falta).
        rethrow;
      } catch (error, stack) {
        lastError = error;
        lastStack = stack;

        // Si queda al menos un intento mas, espera el backoff correspondiente
        // antes de volver a probar. El indice del array de delays coincide
        // con el numero del intento que acaba de fallar.
        if (attempt < _kMaxUploadAttempts - 1) {
          final delaySeconds = _kRetryDelaysSeconds[attempt];
          await Future<void>.delayed(Duration(seconds: delaySeconds));
        }
      }
    }

    // Agotados los reintentos, propaga el ultimo error con su stack original.
    Error.throwWithStackTrace(
      lastError ?? Exception('Upload failed with no captured error'),
      lastStack ?? StackTrace.current,
    );
  }

  // Ejecuta un unico intento de subida, emitiendo eventos de progreso en
  // tiempo real a partir de los snapshots que publica el UploadTask. Si
  // durante _kStallTimeoutSeconds no se transfiere ningun byte nuevo, se
  // cancela el intento por estancamiento y se lanza TimeoutException, que
  // el bucle externo capturara para pasar al siguiente intento o propagar
  // el error final. Antes de llegar al limite, cuando han pasado mas de
  // _kStallWarningSeconds sin bytes nuevos, se emite el flag isStalled en
  // UploadProgress para que la UI pueda avisar al usuario sin cancelar la
  // subida todavia.
  Stream<UploadResult> _singleAttempt({
    required String path,
    required Uint8List bytes,
    required String contentType,
    UploadController? controller,
  }) async* {
    final ref = _storage.ref(path);
    final metadata = SettableMetadata(contentType: contentType);
    final uploadTask = ref.putData(bytes, metadata);

    final startedAt = DateTime.now();
    final attemptCompleter = Completer<String>();

    // Estado de seguimiento del estancamiento: ultimo recuento de bytes
    // conocido y momento en que cambio por ultima vez. Se usa para decidir
    // cuando emitir el aviso isStalled y cuando cancelar por timeout.
    int lastBytesTransferred = 0;
    DateTime lastProgressAt = startedAt;

    // Estado local del control: refleja si se ha pedido pausar a Firebase
    // Storage para no llamar a pause() o resume() multiples veces y para
    // excluir las pausas del tiempo que cuenta para el estancamiento.
    bool pauseRequestedToSdk = false;
    // Momento en que el servicio pidio la pausa a Firebase, para poder
    // desplazar la ventana de estancamiento cuando se reanuda.
    DateTime? pausedAt;

    // Suscripcion a los snapshots del UploadTask para traducirlos a la
    // corriente interna de UploadResult que pintara la UI. El download URL
    // solo se solicita al servidor tras alcanzar el estado success, para no
    // generar peticiones adicionales mientras la subida esta en curso.
    final subscription = uploadTask.snapshotEvents.listen(
      (snapshot) async {
        switch (snapshot.state) {
          case TaskState.success:
            try {
              final url = await ref.getDownloadURL();
              if (!attemptCompleter.isCompleted) {
                attemptCompleter.complete(url);
              }
            } catch (error, stack) {
              if (!attemptCompleter.isCompleted) {
                attemptCompleter.completeError(error, stack);
              }
            }
            break;
          case TaskState.error:
          case TaskState.canceled:
            if (!attemptCompleter.isCompleted) {
              attemptCompleter.completeError(
                FirebaseException(
                  plugin: 'firebase_storage',
                  code: 'upload-task-${snapshot.state.name}',
                  message: 'Upload task ended in state ${snapshot.state.name}',
                ),
              );
            }
            break;
          case TaskState.paused:
          case TaskState.running:
            // Nada que hacer aqui: los eventos de progreso los emite el bucle
            // periodico que va por fuera de este listener, para desacoplar la
            // frecuencia de pintado del ritmo real de snapshots del SDK.
            break;
        }
      },
      onError: (Object error, StackTrace stack) {
        if (!attemptCompleter.isCompleted) {
          attemptCompleter.completeError(error, stack);
        }
      },
      cancelOnError: true,
    );

    // Bucle periodico que emite un UploadResult.progress aproximadamente
    // cada medio segundo mientras la subida esta en curso. Lee el snapshot
    // mas reciente del propio UploadTask, lo que garantiza que los numeros
    // mostrados en pantalla siempre reflejen el estado real de la subida,
    // y comprueba el estancamiento para disparar el aviso a la UI o la
    // cancelacion del intento segun corresponda.
    final progressTicks = Stream.periodic(
      const Duration(milliseconds: 500),
      (_) => DateTime.now(),
    );

    final mergedController = StreamController<UploadResult>();

    late final StreamSubscription<DateTime> tickSubscription;
    tickSubscription = progressTicks.listen((now) async {
      // Antes de tocar el snapshot, consulta el mando de la UI para honrar
      // las peticiones del usuario de pausar, reanudar o cancelar.
      if (controller != null) {
        // Cancelacion inmediata: cierra el intento con una excepcion dedicada
        // ANTES de pedir a Firebase cancelar el UploadTask, porque el propio
        // cancel() dispara un snapshot canceled que, si llegara primero al
        // completer, lo marcaria como FirebaseException generica y el bucle
        // externo acabaria mostrando el dialogo "Error al guardar" en lugar
        // del SnackBar amable "Subida cancelada" que corresponde cuando la
        // cancelacion la pidio el propio usuario desde la UI.
        if (controller.isCancelled) {
          if (!attemptCompleter.isCompleted) {
            attemptCompleter.completeError(const UploadCancelledByUser());
            try {
              await uploadTask.cancel();
            } catch (_) {
              // Ignorado: cancelacion best-effort, la excepcion correcta ya
              // esta propagandose por el completer.
            }
          }
          return;
        }

        // Pausa: pide a Firebase pausar el UploadTask y marca el momento para
        // descontarlo despues del tiempo acumulado sin progreso.
        if (controller.isPaused && !pauseRequestedToSdk) {
          try {
            await uploadTask.pause();
          } catch (_) {
            // Ignorado: si Firebase no puede pausar (p. ej. ya terminado),
            // seguimos informando al usuario de que esta pausado y punto.
          }
          pauseRequestedToSdk = true;
          pausedAt = now;
        }

        // Reanudacion: pide a Firebase reanudar y mueve el reloj del
        // estancamiento tantos segundos como haya durado la pausa, para que
        // una pausa larga no dispare el timeout nada mas reanudarse.
        if (!controller.isPaused && pauseRequestedToSdk) {
          try {
            await uploadTask.resume();
          } catch (_) {
            // Ignorado.
          }
          if (pausedAt != null) {
            final pauseDuration = now.difference(pausedAt!);
            lastProgressAt = lastProgressAt.add(pauseDuration);
          }
          pauseRequestedToSdk = false;
          pausedAt = null;
        }
      }

      final snapshot = uploadTask.snapshot;
      final elapsedMs = now.difference(startedAt).inMilliseconds;
      final elapsedSeconds = (elapsedMs / 1000).floor();
      final bytesTransferred = snapshot.bytesTransferred;
      final totalBytes = snapshot.totalBytes;
      final isPausedNow = controller?.isPaused ?? false;

      // Actualiza el seguimiento de estancamiento: si han llegado bytes
      // nuevos desde el ultimo tick, resetea el reloj de estancamiento.
      if (bytesTransferred > lastBytesTransferred) {
        lastBytesTransferred = bytesTransferred;
        lastProgressAt = now;
      }
      final secondsSinceLastProgress = now.difference(lastProgressAt).inSeconds;

      // Si se ha superado el umbral de cancelacion, mata el intento con un
      // TimeoutException descriptivo. Esto despierta al bucle externo para
      // que pase al siguiente intento o propague el error final al llamante.
      // Mientras la subida esta pausada por el usuario, el timeout queda
      // suspendido: una pausa larga NO debe interpretarse como estancamiento.
      if (!isPausedNow && secondsSinceLastProgress >= _kStallTimeoutSeconds) {
        if (!attemptCompleter.isCompleted) {
          attemptCompleter.completeError(
            TimeoutException(
              'Upload stalled: no bytes transferred for '
              '$_kStallTimeoutSeconds seconds',
              const Duration(seconds: _kStallTimeoutSeconds),
            ),
          );
          try {
            uploadTask.cancel();
          } catch (_) {
            // Ignorado: la cancelacion es best-effort, el error ya se esta
            // propagando y es lo unico que importa aqui.
          }
        }
        return;
      }

      // Estima los segundos restantes a partir de la velocidad real promedio
      // observada desde el inicio del intento. Se calcula solo cuando ya ha
      // transcurrido al menos un segundo y se han transferido bytes, para
      // evitar divisiones por cero o cifras volatiles en el arranque.
      int? estimatedRemaining;
      if (elapsedMs > 1000 && bytesTransferred > 0) {
        final bytesPerMs = bytesTransferred / elapsedMs;
        final remainingBytes = totalBytes - bytesTransferred;
        if (bytesPerMs > 0 && remainingBytes > 0) {
          final remainingMs = remainingBytes / bytesPerMs;
          estimatedRemaining = (remainingMs / 1000).ceil();
        } else if (remainingBytes <= 0) {
          estimatedRemaining = 0;
        }
      }

      // Marca la subida como estancada cuando se supera el umbral de aviso,
      // para que la UI pueda mostrar un mensaje al usuario antes de que se
      // agote el timeout de cancelacion. Las subidas pausadas nunca se
      // marcan como estancadas: su "falta de progreso" es intencional.
      final isStalled =
          !isPausedNow && secondsSinceLastProgress >= _kStallWarningSeconds;

      mergedController.add(
        UploadResult.progress(
          UploadProgress(
            bytesTransferred: bytesTransferred,
            totalBytes: totalBytes,
            elapsedSeconds: elapsedSeconds,
            estimatedRemainingSeconds: estimatedRemaining,
            isStalled: isStalled,
            isPaused: isPausedNow,
          ),
        ),
      );
    });

    // Espera el resultado final del intento, cancelando las suscripciones
    // periodicas al terminar para no fugar timers ni listeners entre
    // reintentos consecutivos.
    Future<String> awaitAttempt() async {
      try {
        return await attemptCompleter.future;
      } finally {
        await tickSubscription.cancel();
        await subscription.cancel();
      }
    }

    // Arranca la espera del resultado final en segundo plano y vuelca su
    // resultado al controlador compartido para que la corriente externa lo
    // emita como ultimo evento, como success o como error.
    unawaited(() async {
      try {
        final url = await awaitAttempt();
        if (!mergedController.isClosed) {
          mergedController.add(UploadResult.success(url));
          await mergedController.close();
        }
      } catch (error, stack) {
        if (!mergedController.isClosed) {
          mergedController.addError(error, stack);
          await mergedController.close();
        }
      }
    }());

    yield* mergedController.stream;
  }

  // Deduce una extension razonable a partir del contentType de un audio.
  // Por defecto asume mpeg (mp3), que es el formato mas habitual en moviles.
  String _extensionFromAudioContentType(String? contentType) {
    if (contentType == null) return 'mp3';
    final lower = contentType.toLowerCase();
    if (lower.contains('mpeg') || lower.contains('mp3')) return 'mp3';
    if (lower.contains('wav')) return 'wav';
    if (lower.contains('aac')) return 'aac';
    if (lower.contains('ogg')) return 'ogg';
    if (lower.contains('m4a') || lower.contains('mp4')) return 'm4a';
    if (lower.contains('webm')) return 'webm';
    return 'mp3';
  }

  // Deduce una extension razonable a partir del contentType de un video.
  // Por defecto asume mp4, que es el formato mas habitual en moviles.
  String _extensionFromVideoContentType(String? contentType) {
    if (contentType == null) return 'mp4';
    final lower = contentType.toLowerCase();
    if (lower.contains('mp4')) return 'mp4';
    if (lower.contains('webm')) return 'webm';
    if (lower.contains('quicktime') || lower.contains('mov')) return 'mov';
    if (lower.contains('3gpp')) return '3gp';
    return 'mp4';
  }
}

// Union de los dos tipos de eventos que emite la corriente de subida: los
// snapshots periodicos de progreso y el evento terminal de exito con la URL
// de descarga. Se modela como sealed class para que la capa de presentacion
// pueda hacer pattern matching exhaustivo en un switch sin perder casos.
sealed class UploadResult {
  const UploadResult();

  factory UploadResult.progress(UploadProgress progress) = UploadProgressEvent;
  factory UploadResult.success(String downloadUrl) = UploadSuccessEvent;
}

// Evento emitido periodicamente durante una subida en curso con el estado
// actual del progreso real.
class UploadProgressEvent extends UploadResult {
  final UploadProgress progress;
  const UploadProgressEvent(this.progress);
}

// Evento terminal emitido una unica vez al finalizar la subida correctamente.
// Contiene la URL publica de descarga que debe guardarse en el documento de
// la plantilla en Firestore.
class UploadSuccessEvent extends UploadResult {
  final String downloadUrl;
  const UploadSuccessEvent(this.downloadUrl);
}
