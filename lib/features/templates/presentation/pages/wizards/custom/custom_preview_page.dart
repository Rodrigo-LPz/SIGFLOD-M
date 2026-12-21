import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';

import '../../../../../../config/theme/app_colors.dart';
import '../../../../../../config/theme/app_spacing.dart';
import '../../../../../../config/theme/app_text_styles.dart';
import '../../../../../../core/routes/app_routes.dart';
import '../../../../../../core/utils/file_size_formatter.dart';
import '../../../../../../l10n/app_localizations.dart';
import '../../../../../../shared/widgets/app_button.dart';
import '../../../../../../shared/widgets/app_card.dart';
import '../../../../../../shared/widgets/language_selector.dart';
import '../../../../data/repositories/template_firestore_repository.dart';
import '../../../../data/services/template_storage_service.dart';
import '../../../../domain/models/items/custom_item.dart';
import '../../../../domain/models/items/custom_item_draft.dart';
import '../../../../domain/models/template_enums.dart';
import '../../../../domain/models/template_model.dart';

// Pantalla final del wizard Personalizado donde el logopeda revisa todos los
// datos introducidos a lo largo de los pasos previos (datos generales, lista
// de items y ajustes finales) y, si todo esta correcto, dispara el guardado
// real en Firebase: subida de archivos multimedia a Storage y persistencia
// del documento de la plantilla en Firestore.
//
// La pantalla combina una vista de solo lectura (que ocupa casi toda la UI)
// con una barra de accion fija en la parte inferior que contiene el boton
// "Guardar Plantilla". Mientras el guardado esta en curso, el boton se
// reemplaza por un indicador detallado que muestra el porcentaje real, el
// tiempo transcurrido y una estimacion del tiempo restante calculada a
// partir de la velocidad real de los ultimos segundos, para que el logopeda
// perciba en todo momento que la operacion sigue avanzando y pueda detectar
// cuando algo va mal. Si algo falla, se muestra un dialogo con opciones de
// reintentar o cancelar.
class CustomPreviewPage extends StatefulWidget {
  const CustomPreviewPage({super.key});

  @override
  State<CustomPreviewPage> createState() => _CustomPreviewPageState();
}

class _CustomPreviewPageState extends State<CustomPreviewPage> {
  // Datos acumulados por el wizard a lo largo de todos los pasos previos.
  Map<String, dynamic> _wizardData = {};

  // Indica si el guardado esta actualmente en curso. Mientras sea true, el
  // boton de guardar se reemplaza por un indicador de progreso y se bloquea
  // cualquier otra interaccion para evitar disparar el guardado dos veces.
  bool _isSaving = false;

  // Mensaje de cabecera del progreso, con la forma "Subiendo archivos (X de Y)"
  // o el mensaje de finalizacion mientras se escribe el documento en Firestore.
  // Cuando es null, la UI pinta el estado inicial sin detalle de archivo.
  String? _progressHeaderMessage;

  // Snapshot actual del archivo que se esta subiendo. Cuando es null, la UI
  // pinta solo el mensaje de cabecera (fase de preparacion o fase final).
  _CurrentFileSnapshot? _currentFile;

  // Progreso actual del archivo que se esta subiendo.
  UploadProgress? _currentProgress;

  // Mando compartido entre la UI y el servicio de Storage, usado para que
  // el logopeda pueda pausar, reanudar o cancelar la subida en curso desde
  // los botones de la barra de progreso. Se construye en cada invocacion a
  // _saveTemplate y se descarta al terminar.
  UploadController? _uploadController;

  // Evita procesar los argumentos mas de una vez por instancia.
  bool _isInitialized = false;

  @override
  void dispose() {
    // Libera el controller si quedo vivo tras un hot reload o un pop
    // inesperado, evitando fugas del StreamController subyacente.
    unawaited(_uploadController?.dispose());
    super.dispose();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    if (!_isInitialized) {
      final args = ModalRoute.of(context)?.settings.arguments;

      if (args is Map<String, dynamic>) {
        _wizardData = Map<String, dynamic>.from(args);
      }

      _isInitialized = true;
    }
  }

  // Extrae y tipa de forma segura la lista de items desde el mapa del wizard.
  List<CustomItemDraft> get _items {
    final raw = _wizardData['items'];
    if (raw is List<CustomItemDraft>) return raw;
    if (raw is List) {
      return raw.whereType<CustomItemDraft>().toList();
    }
    return const [];
  }

  // Extrae con valor por defecto un string del mapa del wizard.
  String _stringField(String key, [String fallback = '']) {
    final v = _wizardData[key];
    return v is String ? v : fallback;
  }

  // Extrae con valor por defecto un int del mapa del wizard.
  int _intField(String key, int fallback) {
    final v = _wizardData[key];
    return v is int ? v : fallback;
  }

  // Extrae con valor por defecto un bool del mapa del wizard.
  bool _boolField(String key, bool fallback) {
    final v = _wizardData[key];
    return v is bool ? v : fallback;
  }

  // Dispara el guardado real: sube los archivos multimedia a Storage uno a
  // uno con reintentos automaticos, emitiendo progreso en tiempo real para
  // la UI, y cuando todos estan subidos persiste el documento de la plantilla
  // en Firestore. Si algo falla en cualquiera de las dos fases, se intenta
  // limpiar lo ya subido y se muestra al usuario un dialogo con la opcion de
  // reintentar o cancelar la operacion.
  Future<void> _saveTemplate() async {
    if (_isSaving) return;

    final t = AppLocalizations.of(context)!;

    // Chequeo preventivo de conectividad antes de arrancar las subidas.
    // Evita que el usuario espere varios minutos a un timeout de estancamiento
    // en el caso trivial en que el dispositivo no tiene red alguna (WiFi
    // apagada, modo avion, cable desconectado, etc.).
    final hasConnection = await _hasNetworkConnection();
    if (!hasConnection) {
      if (!mounted) return;
      final retry = await _showOfflineDialog();
      if (retry) {
        unawaited(_saveTemplate());
      }
      return;
    }

    final items = _items;
    final templateId = DateTime.now().millisecondsSinceEpoch.toString();

    // Construye un nuevo mando para esta operacion de guardado, para que
    // los botones de pausar / reanudar / cancelar de la barra de progreso
    // tengan algo a lo que hablar. Si quedaba uno vivo de un reintento
    // anterior, lo libera antes de reemplazarlo.
    await _uploadController?.dispose();
    final controller = UploadController();
    _uploadController = controller;

    // Calcula primero el numero total de archivos a subir para poder mostrar
    // el contador "X de Y" al usuario y transmitir sensacion de progreso
    // global, aunque cada archivo individual tenga su propio porcentaje.
    final uploadTargets = <_UploadTarget>[];
    for (final draft in items) {
      if (draft.imageBytes != null) {
        uploadTargets.add(_UploadTarget.image(draft));
      }
      if (draft.audioBytes != null) {
        uploadTargets.add(_UploadTarget.audio(draft));
      }
      if (draft.videoBytes != null) {
        uploadTargets.add(_UploadTarget.video(draft));
      }
    }
    final totalUploads = uploadTargets.length;

    setState(() {
      _isSaving = true;
      _progressHeaderMessage = totalUploads == 0
          ? t.customPreviewSaving
          : t.customPreviewUploadingLabel(0, totalUploads);
      _currentFile = null;
      _currentProgress = null;
    });

    // Mapas para acumular las URLs definitivas por draft y tipo mientras
    // se van completando las subidas individuales. Se materializan despues
    // en la lista final de CustomItem persistida en Firestore.
    final imageUrls = <String, String?>{};
    final audioUrls = <String, String?>{};
    final videoUrls = <String, String?>{};

    try {
      for (int i = 0; i < uploadTargets.length; i++) {
        final target = uploadTargets[i];
        final sizeBytes = _sizeOf(target);

        setState(() {
          _progressHeaderMessage = t.customPreviewUploadingLabel(
            i + 1,
            totalUploads,
          );
          _currentFile = _CurrentFileSnapshot(
            typeLabel: _typeLabelOf(target, t),
            sizeBytes: sizeBytes,
          );
          _currentProgress = UploadProgress(
            bytesTransferred: 0,
            totalBytes: sizeBytes,
            elapsedSeconds: 0,
            estimatedRemainingSeconds: null,
          );
        });

        final url = await _runUpload(
          target: target,
          templateId: templateId,
          controller: controller,
        );

        switch (target.kind) {
          case _UploadKind.image:
            imageUrls[target.draft.id] = url;
            break;
          case _UploadKind.audio:
            audioUrls[target.draft.id] = url;
            break;
          case _UploadKind.video:
            videoUrls[target.draft.id] = url;
            break;
        }
      }
    } on UploadCancelledByUser {
      // El usuario cancelo desde la UI. Limpia lo ya subido pero no muestra
      // dialogo de error (la cancelacion fue intencionada), solo un SnackBar
      // breve confirmando la cancelacion antes de volver al estado inicial.
      await TemplateStorageService.instance.deleteTemplateFolder(templateId);

      if (!mounted) return;
      setState(() {
        _isSaving = false;
        _progressHeaderMessage = null;
        _currentFile = null;
        _currentProgress = null;
      });
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text(t.customPreviewCancelledToast)));
      return;
    } catch (_) {
      // Cleanup best-effort: si quedo algun archivo subido, se intenta borrar
      // la carpeta entera de la plantilla en Storage para no dejar huerfanos
      // en el bucket. El guardado se cancela sin tocar Firestore, porque el
      // documento aun no se ha escrito.
      await TemplateStorageService.instance.deleteTemplateFolder(templateId);

      if (!mounted) return;
      setState(() {
        _isSaving = false;
        _progressHeaderMessage = null;
        _currentFile = null;
        _currentProgress = null;
      });

      await _showErrorAndMaybeRetry(message: t.customPreviewErrorUploadMessage);
      return;
    }

    // Fase 2 — Escritura del documento de la plantilla en Firestore. Si esta
    // fase falla despues de haber subido todos los archivos, el cleanup borra
    // tambien la carpeta de Storage para dejar el estado completamente limpio
    // antes de mostrar el error al usuario.
    if (!mounted) return;
    setState(() {
      _progressHeaderMessage = t.customPreviewSavingFinalizing;
      _currentFile = null;
      _currentProgress = null;
    });

    // Materializa la lista final de items con las URLs definitivas, usando
    // como fallback las URLs previas del draft cuando corresponda (por si en
    // el futuro soportamos edicion de plantillas ya guardadas).
    final uploadedItems = items.map((draft) {
      return CustomItem(
        id: draft.id,
        text: draft.text,
        imageUrl: imageUrls[draft.id] ?? draft.imageUrl,
        audioUrl: audioUrls[draft.id] ?? draft.audioUrl,
        videoUrl: videoUrls[draft.id] ?? draft.videoUrl,
      );
    }).toList();

    final template = CustomTemplate(
      id: templateId,
      name: _stringField('name'),
      objective: _stringField('objective'),
      recommendedAge: _stringField('recommendedAge'),
      level: TemplateLevelMapper.fromCode(_stringField('level')),
      observations: _stringField('observations'),
      createdAt: DateTime.now(),
      items: uploadedItems,
      repetitions: _intField('repetitions', 3),
      timeLimitMinutes: _intField('timeLimitMinutes', 5),
      guidedMode: _boolField('guidedMode', true),
      soundsEnabled: _boolField('soundsEnabled', true),
      feedbackEnabled: _boolField('feedbackEnabled', true),
      positiveReinforcementEnabled: _boolField(
        'positiveReinforcementEnabled',
        true,
      ),
    );

    try {
      await TemplateFirestoreRepository.instance.addTemplate(template);
    } catch (_) {
      // Rollback: borra los archivos ya subidos para no dejar huerfanos.
      await TemplateStorageService.instance.deleteTemplateFolder(templateId);

      if (!mounted) return;
      setState(() {
        _isSaving = false;
        _progressHeaderMessage = null;
        _currentFile = null;
        _currentProgress = null;
      });

      await _showErrorAndMaybeRetry(
        message: t.customPreviewErrorFirestoreMessage,
      );
      return;
    }

    if (!mounted) return;

    // Exito: SnackBar de confirmacion y vuelta a la lista de plantillas,
    // desapilando todas las pantallas del wizard para que el logopeda no
    // pueda volver atras con el boton de retroceso.
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(t.customPreviewSuccess)));

    Navigator.of(
      context,
    ).popUntil((route) => route.settings.name == AppRoutes.templates);
  }

  // Lanza la subida de un archivo concreto, suscribiendose a la corriente de
  // progreso para actualizar el snapshot visible en pantalla y devolviendo
  // la URL final cuando la subida termina con exito.
  Future<String> _runUpload({
    required _UploadTarget target,
    required String templateId,
    required UploadController controller,
  }) async {
    final completer = Completer<String>();
    late final StreamSubscription<UploadResult> subscription;

    final stream = switch (target.kind) {
      _UploadKind.image => TemplateStorageService.instance.uploadItemImage(
        templateId: templateId,
        itemId: target.draft.id,
        bytes: target.draft.imageBytes!,
        controller: controller,
      ),
      _UploadKind.audio => TemplateStorageService.instance.uploadItemAudio(
        templateId: templateId,
        itemId: target.draft.id,
        bytes: target.draft.audioBytes!,
        contentType: target.draft.audioContentType,
        controller: controller,
      ),
      _UploadKind.video => TemplateStorageService.instance.uploadItemVideo(
        templateId: templateId,
        itemId: target.draft.id,
        bytes: target.draft.videoBytes!,
        contentType: target.draft.videoContentType,
        controller: controller,
      ),
    };

    subscription = stream.listen(
      (event) {
        switch (event) {
          case UploadProgressEvent(:final progress):
            if (!mounted) return;
            setState(() {
              _currentProgress = progress;
            });
            break;
          case UploadSuccessEvent(:final downloadUrl):
            if (!completer.isCompleted) completer.complete(downloadUrl);
            break;
        }
      },
      onError: (Object error, StackTrace stack) {
        if (completer.isCompleted) return;
        // Preserva el tipo exacto UploadCancelledByUser para que el bloque
        // "on UploadCancelledByUser" del llamante pueda distinguirlo de un
        // error generico de red y mostrar al usuario el SnackBar amable
        // "Subida cancelada" en vez del dialogo "Error al guardar".
        if (error is UploadCancelledByUser) {
          completer.completeError(error, stack);
        } else {
          completer.completeError(error, stack);
        }
      },
      cancelOnError: true,
    );

    try {
      return await completer.future;
    } finally {
      await subscription.cancel();
    }
  }

  // Muestra un dialogo pidiendo confirmacion al usuario antes de cancelar
  // la subida, porque es una accion destructiva: los archivos ya subidos a
  // Storage se perderan y la plantilla no se guardara en Firestore. Si
  // confirma, delega en el controller para que el servicio corte la subida
  // en el proximo tick.
  Future<void> _handleCancelRequested() async {
    final t = AppLocalizations.of(context)!;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(t.customPreviewCancelConfirmTitle),
          content: Text(t.customPreviewCancelConfirmMessage),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: Text(t.customPreviewCancelConfirmKeep),
            ),
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, true),
              child: Text(
                t.customPreviewCancelConfirmCancel,
                style: const TextStyle(color: Colors.red),
              ),
            ),
          ],
        );
      },
    );
    if (confirmed == true) {
      _uploadController?.cancel();
    }
  }

  // Comprueba si el dispositivo tiene algun tipo de conexion a internet en
  // este momento. No garantiza que esa conexion funcione realmente contra
  // Firebase (podria haber un captive portal, o un bloqueo intermedio), pero
  // atrapa el caso mas comun y barato: WiFi apagada, modo avion o cable
  // desconectado, en los que el SDK de Firebase se colgaria indefinidamente.
  Future<bool> _hasNetworkConnection() async {
    try {
      final results = await Connectivity().checkConnectivity();
      // La API devuelve una lista de tipos de conexion simultaneos. El
      // dispositivo se considera sin red si todos los elementos son "none".
      return results.any((r) => r != ConnectivityResult.none);
    } catch (_) {
      // Si la comprobacion falla por cualquier motivo, optamos por seguir
      // adelante y que el flujo normal de reintentos/timeout se encargue de
      // detectar el problema, en lugar de bloquear al usuario por un error
      // del propio chequeo de conectividad.
      return true;
    }
  }

  // Muestra el dialogo bloqueante que avisa al logopeda de que no se detecta
  // conexion al empezar el guardado, con opcion de reintentar (vuelve a
  // disparar el guardado completo) o cancelar y permanecer en la preview.
  Future<bool> _showOfflineDialog() async {
    final t = AppLocalizations.of(context)!;
    final result = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(t.customPreviewOfflineTitle),
          content: Text(t.customPreviewOfflineMessage),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: Text(t.customPreviewErrorCancel),
            ),
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, true),
              child: Text(t.customPreviewErrorRetry),
            ),
          ],
        );
      },
    );
    return result == true;
  }

  // Muestra un dialogo de error con la opcion de reintentar el guardado o
  // cancelarlo y volver a la pantalla de previsualizacion para corregir
  // algo. Si el usuario elige reintentar, se vuelve a invocar _saveTemplate.
  Future<void> _showErrorAndMaybeRetry({required String message}) async {
    final t = AppLocalizations.of(context)!;
    final retry = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(t.customPreviewErrorTitle),
          content: Text(message),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: Text(t.customPreviewErrorCancel),
            ),
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, true),
              child: Text(t.customPreviewErrorRetry),
            ),
          ],
        );
      },
    );

    if (retry == true && mounted) {
      // Reintenta el guardado completo (archivos + Firestore). Usa un nuevo
      // templateId para que el reintento no reutilice carpetas que acaban de
      // eliminarse y partan siempre de un estado limpio.
      unawaited(_saveTemplate());
    }
  }

  // Devuelve el tamano en bytes del archivo del target actual, segun su tipo.
  int _sizeOf(_UploadTarget target) {
    switch (target.kind) {
      case _UploadKind.image:
        return target.draft.imageBytes!.length;
      case _UploadKind.audio:
        return target.draft.audioBytes!.length;
      case _UploadKind.video:
        return target.draft.videoBytes!.length;
    }
  }

  // Devuelve la etiqueta localizada del tipo del target actual.
  String _typeLabelOf(_UploadTarget target, AppLocalizations t) {
    switch (target.kind) {
      case _UploadKind.image:
        return t.customPreviewMediaImage;
      case _UploadKind.audio:
        return t.customPreviewMediaAudio;
      case _UploadKind.video:
        return t.customPreviewMediaVideo;
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final items = _items;

    return Scaffold(
      appBar: AppBar(
        title: Text(t.customPreviewTitle),
        centerTitle: true,
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: AppSpacing.md),
            child: Center(child: LanguageSelector()),
          ),
        ],
      ),
      body: Column(
        children: [
          // Zona scrolleable con el resumen de todos los datos y los items.
          // En pantallas anchas (umbral 720 px) las secciones "Datos
          // Generales" y "Ajustes Finales" se muestran lado a lado en dos
          // columnas para reducir la distancia visual entre el label de
          // cada fila y su valor, que a ancho completo era demasiado larga
          // y dificultaba la lectura de un vistazo. En pantallas estrechas
          // se mantienen apiladas, porque dos tablas de datos en paralelo
          // en <720 px no se leerian bien.
          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final isWide = constraints.maxWidth >= 720;
                return ListView(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  children: [
                    if (isWide)
                      // Layout de dos columnas: Datos Generales a la
                      // izquierda, Ajustes Finales a la derecha, cada una
                      // con su cabecera, para que el usuario escanee ambas
                      // tablas sin recorrer tanto espacio horizontal.
                      IntrinsicHeight(
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  _SectionHeader(
                                    title: t.customPreviewGeneralSection,
                                  ),
                                  _GeneralDataCard(wizardData: _wizardData),
                                ],
                              ),
                            ),
                            const SizedBox(width: AppSpacing.md),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  _SectionHeader(
                                    title: t.customPreviewSettingsSection,
                                  ),
                                  _SettingsCard(wizardData: _wizardData),
                                ],
                              ),
                            ),
                          ],
                        ),
                      )
                    else ...[
                      _SectionHeader(title: t.customPreviewGeneralSection),
                      _GeneralDataCard(wizardData: _wizardData),
                      const SizedBox(height: AppSpacing.lg),
                      _SectionHeader(title: t.customPreviewSettingsSection),
                      _SettingsCard(wizardData: _wizardData),
                    ],

                    const SizedBox(height: AppSpacing.lg),

                    _SectionHeader(
                      title: t.customPreviewContentSection,
                      subtitle: t.customPreviewItemsCount(items.length),
                    ),
                    ...items.asMap().entries.map(
                      (entry) =>
                          _ItemPreviewCard(index: entry.key, item: entry.value),
                    ),

                    // Espacio inferior para que el ultimo item no quede
                    // pegado a la barra de accion fija de la parte inferior.
                    const SizedBox(height: AppSpacing.md),
                  ],
                );
              },
            ),
          ),

          // Barra de accion fija con el boton de guardar. Durante el guardado
          // el boton se reemplaza por un indicador de progreso detallado que
          // informa del porcentaje real, el tiempo transcurrido y el tiempo
          // restante estimado, para que el logopeda sepa que la operacion
          // sigue avanzando incluso con conexiones lentas o archivos grandes.
          _SaveActionBar(
            isSaving: _isSaving,
            headerMessage: _progressHeaderMessage,
            currentFile: _currentFile,
            progress: _currentProgress,
            controller: _uploadController,
            onSave: _saveTemplate,
            onCancelRequested: _handleCancelRequested,
          ),
        ],
      ),
    );
  }
}

// Captura visual del archivo que se esta subiendo en este instante, con los
// datos que la UI necesita pintar fuera del snapshot de progreso en bytes.
class _CurrentFileSnapshot {
  final String typeLabel;
  final int sizeBytes;

  const _CurrentFileSnapshot({
    required this.typeLabel,
    required this.sizeBytes,
  });
}

// Tipo de media del que se va a realizar una subida individual.
enum _UploadKind { image, audio, video }

// Descriptor de una subida pendiente, con el tipo y el draft al que pertenece.
class _UploadTarget {
  final _UploadKind kind;
  final CustomItemDraft draft;

  const _UploadTarget._(this.kind, this.draft);

  factory _UploadTarget.image(CustomItemDraft draft) =>
      _UploadTarget._(_UploadKind.image, draft);
  factory _UploadTarget.audio(CustomItemDraft draft) =>
      _UploadTarget._(_UploadKind.audio, draft);
  factory _UploadTarget.video(CustomItemDraft draft) =>
      _UploadTarget._(_UploadKind.video, draft);
}

// Cabecera reutilizable de cada seccion del resumen, con un titulo principal
// y un subtitulo opcional alineado a la derecha (usado, por ejemplo, para el
// contador de items en la seccion de contenido).
class _SectionHeader extends StatelessWidget {
  final String title;
  final String? subtitle;

  const _SectionHeader({required this.title, this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
        left: AppSpacing.xs,
        right: AppSpacing.xs,
        bottom: AppSpacing.sm,
      ),
      child: Row(
        children: [
          Expanded(child: Text(title, style: AppTextStyles.title)),
          if (subtitle != null)
            Text(subtitle!, style: AppTextStyles.bodySecondary),
        ],
      ),
    );
  }
}

// Tarjeta con los datos generales de la plantilla: nombre, objetivo, edad
// recomendada, nivel y observaciones.
class _GeneralDataCard extends StatelessWidget {
  final Map<String, dynamic> wizardData;

  const _GeneralDataCard({required this.wizardData});

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;

    final name = (wizardData['name'] as String?) ?? '';
    final objective = (wizardData['objective'] as String?) ?? '';
    final age = (wizardData['recommendedAge'] as String?) ?? '';
    final levelCode = (wizardData['level'] as String?) ?? '';
    final observations = (wizardData['observations'] as String?) ?? '';

    final level = TemplateLevelMapper.fromCode(levelCode);

    return AppCard(
      margin: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _DataRow(label: t.customPreviewFieldName, value: name),
          const _RowDivider(),
          _DataRow(label: t.customPreviewFieldObjective, value: objective),
          const _RowDivider(),
          _DataRow(label: t.customPreviewFieldAge, value: age),
          const _RowDivider(),
          _DataRow(
            label: t.customPreviewFieldLevel,
            value: level.localized(context),
          ),
          const _RowDivider(),
          _DataRow(
            label: t.customPreviewFieldObservations,
            value: observations.isEmpty
                ? t.customPreviewObservationsEmpty
                : observations,
            isEmphasized: observations.isEmpty,
          ),
        ],
      ),
    );
  }
}

// Tarjeta con los ajustes finales de la plantilla: repeticiones, limite de
// tiempo y flags booleanos (modo guiado, sonidos, retroalimentacion, etc).
class _SettingsCard extends StatelessWidget {
  final Map<String, dynamic> wizardData;

  const _SettingsCard({required this.wizardData});

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;

    final repetitions = (wizardData['repetitions'] as int?) ?? 3;
    final timeLimit = (wizardData['timeLimitMinutes'] as int?) ?? 5;
    final guidedMode = (wizardData['guidedMode'] as bool?) ?? true;
    final sounds = (wizardData['soundsEnabled'] as bool?) ?? true;
    final feedback = (wizardData['feedbackEnabled'] as bool?) ?? true;
    final positiveReinforcement =
        (wizardData['positiveReinforcementEnabled'] as bool?) ?? true;

    String boolLabel(bool value) =>
        value ? t.customPreviewYes : t.customPreviewNo;

    return AppCard(
      margin: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _DataRow(
            label: t.customPreviewFieldRepetitions,
            value: '$repetitions',
          ),
          const _RowDivider(),
          _DataRow(
            label: t.customPreviewFieldTimeLimit,
            value: t.customPreviewMinutes(timeLimit),
          ),
          const _RowDivider(),
          _DataRow(
            label: t.customPreviewFieldGuidedMode,
            value: boolLabel(guidedMode),
          ),
          const _RowDivider(),
          _DataRow(label: t.customPreviewFieldSounds, value: boolLabel(sounds)),
          const _RowDivider(),
          _DataRow(
            label: t.customPreviewFieldFeedback,
            value: boolLabel(feedback),
          ),
          const _RowDivider(),
          _DataRow(
            label: t.customPreviewFieldPositiveReinforcement,
            value: boolLabel(positiveReinforcement),
          ),
        ],
      ),
    );
  }
}

// Fila de dato con su etiqueta a la izquierda y el valor a la derecha.
// El valor se muestra con enfasis apagado cuando es un placeholder generado
// por ausencia del dato original (p. ej. "Sin observaciones"), para que el
// logopeda distinga visualmente entre un dato real y un vacio informativo.
class _DataRow extends StatelessWidget {
  final String label;
  final String value;
  final bool isEmphasized;

  const _DataRow({
    required this.label,
    required this.value,
    this.isEmphasized = false,
  });

  @override
  Widget build(BuildContext context) {
    final valueStyle = isEmphasized
        ? AppTextStyles.bodySecondary.copyWith(fontStyle: FontStyle.italic)
        : AppTextStyles.body.copyWith(fontWeight: FontWeight.w500);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(label, style: AppTextStyles.bodySecondary),
          ),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Text(value, style: valueStyle, textAlign: TextAlign.right),
          ),
        ],
      ),
    );
  }
}

// Linea separadora fina entre filas de datos dentro de una misma tarjeta.
class _RowDivider extends StatelessWidget {
  const _RowDivider();

  @override
  Widget build(BuildContext context) {
    return Divider(height: 1, color: Colors.grey.shade200);
  }
}

// Tarjeta visual de un item del contenido, con su miniatura o icono a la
// izquierda (segun el tipo de media disponible), su numero y texto en el
// centro y los badges del tipo de media a la derecha.
class _ItemPreviewCard extends StatelessWidget {
  final int index;
  final CustomItemDraft item;

  const _ItemPreviewCard({required this.index, required this.item});

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;

    return AppCard(
      margin: const EdgeInsets.only(bottom: AppSpacing.sm),
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          _ItemThumbnails(item: item),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  t.customPreviewItemNumber(index + 1),
                  style: AppTextStyles.label,
                ),
                const SizedBox(height: 2),
                Text(
                  item.text,
                  style: AppTextStyles.body.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: AppSpacing.xs),
                _MediaBadges(item: item),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// Conjunto de miniaturas del item que pinta una tarjeta de 56x56 px por cada
// tipo de media adjuntado (imagen, audio, vídeo) en ese orden fijo. Cuando
// el item solo tiene uno de los tres tipos, el conjunto se reduce a una
// unica miniatura, manteniendo el aspecto historico de "una tarjeta a la
// izquierda del texto". Cuando el item combina varios tipos, se muestran
// juntas en una fila con pequeno gap entre ellas, y si la pantalla es tan
// estrecha que no caben todas en linea el Wrap las apila automaticamente
// en una segunda fila sin necesidad de calculos manuales de layout.
//
// Si el item no tiene ningun archivo adjunto, pinta una miniatura neutral
// gris con un icono generico, para que el layout de la tarjeta nunca quede
// vacio o descolocado por ausencia de media.
class _ItemThumbnails extends StatelessWidget {
  final CustomItemDraft item;

  const _ItemThumbnails({required this.item});

  @override
  Widget build(BuildContext context) {
    final hasAny = item.hasImage || item.hasAudio || item.hasVideo;

    if (!hasAny) {
      return _ThumbnailBox(
        bgColor: Colors.grey.shade200,
        child: Icon(Icons.notes, size: 28, color: Colors.grey.shade600),
      );
    }

    // Construye la lista de miniaturas en el orden fijo imagen -> audio ->
    // video. Las medias ausentes simplemente no se anaden, por lo que si el
    // item solo tiene audio y video el Wrap muestra directamente ese orden
    // sin huecos intermedios.
    final thumbnails = <Widget>[];
    if (item.hasImage) thumbnails.add(_buildImageThumbnail());
    if (item.hasAudio) thumbnails.add(_buildAudioThumbnail());
    if (item.hasVideo) thumbnails.add(_buildVideoThumbnail());

    return Wrap(spacing: 8, runSpacing: 8, children: thumbnails);
  }

  // Miniatura del tipo imagen. Si hay bytes pendientes de subida los pinta
  // directamente, si no intenta la URL remota, y si ambas opciones fallan
  // cae en un icono generico sobre el color de fondo de imagen (transparente
  // porque la caja cubre todo el espacio con la imagen o el icono).
  Widget _buildImageThumbnail() {
    const double size = 56;
    Widget content;

    if (item.imageBytes != null) {
      content = ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: Image.memory(
          item.imageBytes!,
          width: size,
          height: size,
          fit: BoxFit.cover,
        ),
      );
    } else if (item.imageUrl != null) {
      content = ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: Image.network(
          item.imageUrl!,
          width: size,
          height: size,
          fit: BoxFit.cover,
          errorBuilder: (_, _, _) =>
              const Icon(Icons.image_outlined, size: 28, color: Colors.white),
        ),
      );
    } else {
      content = const Icon(Icons.image_outlined, size: 28, color: Colors.white);
    }

    return _ThumbnailBox(bgColor: Colors.transparent, child: content);
  }

  // Miniatura del tipo audio: icono de nota musical sobre un fondo naranja
  // caracteristico del tipo.
  Widget _buildAudioThumbnail() {
    return _ThumbnailBox(
      bgColor: Colors.orange.shade400,
      child: const Icon(Icons.audiotrack, size: 28, color: Colors.white),
    );
  }

  // Miniatura del tipo video: icono de camara de video sobre un fondo rojo
  // caracteristico del tipo.
  Widget _buildVideoThumbnail() {
    return _ThumbnailBox(
      bgColor: Colors.red.shade400,
      child: const Icon(Icons.videocam, size: 28, color: Colors.white),
    );
  }
}

// Caja base de 56x56 px con esquinas redondeadas usada por cada miniatura
// individual. Centraliza el aspecto visual (tamano, radio y alineacion del
// contenido) para que todas las miniaturas sean visualmente identicas y
// cualquier cambio de dimensiones futuras se haga en un unico sitio.
class _ThumbnailBox extends StatelessWidget {
  final Color bgColor;
  final Widget child;

  const _ThumbnailBox({required this.bgColor, required this.child});

  @override
  Widget build(BuildContext context) {
    const double size = 56;
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(10),
      ),
      alignment: Alignment.center,
      child: child,
    );
  }
}

// Fila de etiquetas que indican los tipos de multimedia presentes en el item.
// Cada etiqueta combina un icono muy compacto con el nombre original del
// archivo adjuntado para que el logopeda pueda confirmar de un vistazo que
// el archivo cargado es el que esperaba. Cuando el item no tiene ningun
// archivo adjunto, muestra un texto discreto "Sin multimedia" en su lugar.
class _MediaBadges extends StatelessWidget {
  final CustomItemDraft item;

  const _MediaBadges({required this.item});

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;

    if (!item.hasImage && !item.hasAudio && !item.hasVideo) {
      return Text(t.customPreviewItemNoMedia, style: AppTextStyles.label);
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (item.hasImage)
          _TinyBadge(icon: Icons.image_outlined, fileName: item.imageFileName),
        if (item.hasAudio) ...[
          if (item.hasImage) const SizedBox(height: 2),
          _TinyBadge(icon: Icons.audiotrack, fileName: item.audioFileName),
        ],
        if (item.hasVideo) ...[
          if (item.hasImage || item.hasAudio) const SizedBox(height: 2),
          _TinyBadge(icon: Icons.videocam, fileName: item.videoFileName),
        ],
      ],
    );
  }
}

// Insignia muy compacta que combina un icono representando el tipo de media
// con el nombre original del archivo adjuntado, mostrado a su derecha en un
// texto pequeno gris. Si por alguna razon no hay nombre de archivo guardado
// (p. ej. plantillas antiguas creadas antes de este cambio), solo se pinta
// el icono, para que el cuadro visual nunca quede en estado inconsistente.
class _TinyBadge extends StatelessWidget {
  final IconData icon;
  final String? fileName;

  const _TinyBadge({required this.icon, this.fileName});

  @override
  Widget build(BuildContext context) {
    final iconBox = Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Icon(icon, size: 14, color: Colors.grey.shade700),
    );

    if (fileName == null || fileName!.isEmpty) {
      return iconBox;
    }

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        iconBox,
        const SizedBox(width: 6),
        Flexible(
          child: Text(
            fileName!,
            style: AppTextStyles.label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}

// Barra de accion fija en la parte inferior de la pantalla que contiene el
// boton principal "Guardar Plantilla". Durante el guardado el boton se
// reemplaza por un indicador detallado de progreso con tres lineas: la
// cabecera con el contador global de archivos, el detalle del archivo actual
// con tamano y porcentaje, y el desglose de tiempos (restante y transcurrido).
// Ese nivel de informacion mantiene al logopeda al tanto de que la operacion
// esta avanzando y le permite detectar visualmente si algo se estanca.
class _SaveActionBar extends StatelessWidget {
  final bool isSaving;
  final String? headerMessage;
  final _CurrentFileSnapshot? currentFile;
  final UploadProgress? progress;
  final UploadController? controller;
  final VoidCallback onSave;
  final VoidCallback onCancelRequested;

  const _SaveActionBar({
    required this.isSaving,
    required this.headerMessage,
    required this.currentFile,
    required this.progress,
    required this.controller,
    required this.onSave,
    required this.onCancelRequested,
  });

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;

    return Container(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.md,
        AppSpacing.md,
        AppSpacing.md,
        AppSpacing.md,
      ),
      decoration: BoxDecoration(
        color: AppColors.surface,
        border: Border(top: BorderSide(color: Colors.grey.shade200, width: 1)),
      ),
      child: SafeArea(
        top: false,
        child: isSaving
            ? _buildSavingState(context, t)
            : AppButton(
                label: t.customPreviewSaveButton,
                onPressed: onSave,
                size: AppButtonSize.large,
              ),
      ),
    );
  }

  Widget _buildSavingState(BuildContext context, AppLocalizations t) {
    final file = currentFile;
    final prog = progress;
    final hasFileDetail = file != null && prog != null;
    final errorColor = Theme.of(context).colorScheme.error;
    final primaryColor = Theme.of(context).colorScheme.primary;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Barra de progreso determinista cuando hay datos del archivo, e
        // indeterminada durante las fases de preparacion/finalizacion en las
        // que no hay un porcentaje significativo que mostrar. Una barra
        // pausada se congela en su valor actual (no se repinta a hueco).
        if (hasFileDetail)
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: LinearProgressIndicator(
              value: prog.fraction.clamp(0.0, 1.0),
              minHeight: 6,
            ),
          )
        else
          const LinearProgressIndicator(minHeight: 6),

        const SizedBox(height: AppSpacing.sm),

        if (headerMessage != null)
          Text(
            headerMessage!,
            style: AppTextStyles.body.copyWith(fontWeight: FontWeight.w500),
            textAlign: TextAlign.center,
          ),

        if (hasFileDetail) ...[
          const SizedBox(height: 2),
          Text(
            t.customPreviewUploadingFileLine(
              file.typeLabel,
              FileSizeFormatter.format(context, file.sizeBytes),
              prog.percent,
            ),
            style: AppTextStyles.bodySecondary,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 2),
          // Cuando la subida esta pausada, la linea de tiempos se sustituye
          // por una etiqueta clara "Subida pausada" en color primario para
          // que el usuario entienda que el cronometro esta detenido por
          // decision suya, no por un problema de red.
          if (prog.isPaused)
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.pause_circle_outline, size: 16, color: primaryColor),
                const SizedBox(width: 4),
                Text(
                  t.customPreviewPausedLabel,
                  style: AppTextStyles.label.copyWith(
                    color: primaryColor,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            )
          else
            Text(
              _buildTimeLine(t, prog),
              style: AppTextStyles.label,
              textAlign: TextAlign.center,
            ),
          // Aviso de estancamiento, encabezado por un icono de advertencia
          // Material en color de error. Nunca se muestra cuando la subida
          // esta pausada, porque entonces la falta de progreso es esperable.
          if (prog.isStalled && !prog.isPaused) ...[
            const SizedBox(height: AppSpacing.xs),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 2, right: 4),
                  child: Icon(
                    Icons.warning_amber_rounded,
                    size: 18,
                    color: errorColor,
                  ),
                ),
                Flexible(
                  child: Text(
                    t.customPreviewStallWarning,
                    style: AppTextStyles.bodySecondary.copyWith(
                      color: errorColor,
                      fontWeight: FontWeight.w500,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ],
            ),
          ],
        ],

        // Controles de pausa y cancelacion de la subida. Solo se muestran
        // cuando hay un UploadController activo (evitamos pintar botones
        // sin efecto durante la fase de finalizacion en Firestore o antes
        // de que arranque el primer archivo).
        if (controller != null) ...[
          const SizedBox(height: AppSpacing.md),
          _UploadControlButtons(
            controller: controller!,
            onCancelRequested: onCancelRequested,
          ),
        ],
      ],
    );
  }

  // Construye la linea de tiempos: si ya hay estimacion de restante, muestra
  // restante y transcurrido juntos; si aun no la hay (primer segundo de la
  // subida, por ejemplo), muestra solo el transcurrido para evitar pintar
  // un placeholder que confunda al usuario.
  String _buildTimeLine(AppLocalizations t, UploadProgress prog) {
    final elapsedLabel = _formatDuration(t, prog.elapsedSeconds);
    final remainingSeconds = prog.estimatedRemainingSeconds;
    if (remainingSeconds == null) {
      return t.customPreviewTimeElapsedOnlyLine(elapsedLabel);
    }
    final remainingLabel = _formatDuration(t, remainingSeconds);
    return t.customPreviewTimeBothLine(remainingLabel, elapsedLabel);
  }

  // Formatea una duracion en segundos a un texto humano: "15 seg", "2 min
  // 15 seg" o "1 h 25 min", segun el orden de magnitud. Para tiempos de 0
  // segundos se muestra "0 seg" explicitamente para que el usuario perciba
  // la cuenta aunque sea el primer tick del cronometro.
  String _formatDuration(AppLocalizations t, int totalSeconds) {
    if (totalSeconds < 0) totalSeconds = 0;

    if (totalSeconds >= 3600) {
      final hours = totalSeconds ~/ 3600;
      final minutes = (totalSeconds % 3600) ~/ 60;
      return t.durationHoursMinutesShort(hours, minutes);
    }

    if (totalSeconds >= 60) {
      final minutes = totalSeconds ~/ 60;
      final seconds = totalSeconds % 60;
      return t.durationMinutesSecondsShort(minutes, seconds);
    }

    return t.durationSecondsShort(totalSeconds);
  }
}

// Fila de dos botones ("Pausar" o "Reanudar" a la izquierda, "Cancelar" a la
// derecha) que permite al logopeda detener temporalmente o abortar la subida
// en curso. Escucha el stateStream del UploadController para que el boton
// principal alterne automaticamente entre "Pausar" y "Reanudar" segun el
// estado actual del mando, sin necesidad de forzar setState desde fuera.
//
// El boton "Cancelar" delega en el callback onCancelRequested en lugar de
// llamar a controller.cancel() directamente, para que la UI pueda mostrar
// un dialogo de confirmacion antes de materializar la cancelacion.
class _UploadControlButtons extends StatelessWidget {
  final UploadController controller;
  final VoidCallback onCancelRequested;

  const _UploadControlButtons({
    required this.controller,
    required this.onCancelRequested,
  });

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;

    return StreamBuilder<UploadControlState>(
      stream: controller.stateStream,
      initialData: controller.state,
      builder: (context, snapshot) {
        final state = snapshot.data ?? UploadControlState.running;
        final isPaused = state == UploadControlState.paused;
        final isCancelled = state == UploadControlState.cancelled;

        return Row(
          children: [
            Expanded(
              child: OutlinedButton.icon(
                onPressed: isCancelled
                    ? null
                    : () {
                        if (isPaused) {
                          controller.resume();
                        } else {
                          controller.pause();
                        }
                      },
                icon: Icon(
                  isPaused ? Icons.play_arrow_rounded : Icons.pause_rounded,
                  size: 20,
                ),
                label: Text(
                  isPaused
                      ? t.customPreviewResumeButton
                      : t.customPreviewPauseButton,
                ),
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: OutlinedButton.icon(
                onPressed: isCancelled ? null : onCancelRequested,
                style: OutlinedButton.styleFrom(
                  foregroundColor: Theme.of(context).colorScheme.error,
                ),
                icon: const Icon(Icons.close_rounded, size: 20),
                label: Text(t.customPreviewCancelButton),
              ),
            ),
          ],
        );
      },
    );
  }
}
