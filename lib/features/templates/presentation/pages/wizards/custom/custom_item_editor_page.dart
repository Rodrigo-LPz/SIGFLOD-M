import 'dart:async';

import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../../../config/theme/app_spacing.dart';
import '../../../../../../config/theme/app_text_styles.dart';
import '../../../../../../core/services/image_service.dart';
import '../../../../../../core/utils/file_size_formatter.dart';
import '../../../../../../l10n/app_localizations.dart';
import '../../../../../../shared/widgets/app_button.dart';
import '../../../../../../shared/widgets/app_card.dart';
import '../../../../../../shared/widgets/app_text_field.dart';
import '../../../../../../shared/widgets/language_selector.dart';
import '../../../../../../shared/widgets/media_previews/audio_player_page.dart';
import '../../../../../../shared/widgets/media_previews/image_viewer_page.dart';
import '../../../../../../shared/widgets/media_previews/video_player_page.dart';
import '../../../../domain/models/items/custom_item_draft.dart';

// Limite de longitud aplicado al campo de texto del item, siguiendo el mismo
// patron que el formulario de alta de pacientes y los demas campos del wizard.
const int _kCustomItemTextMaxLength = 300;

// Umbrales a partir de los cuales un archivo se considera "pesado" y se
// muestra un dialogo informativo al logopeda al adjuntarlo. Son valores
// adaptativos por tipo, elegidos para que el aviso aparezca cuando realmente
// afectaria a la experiencia de subida/descarga, no en archivos de tamano
// razonable para su tipo.
const int _kHeavyImageBytes = 10 * 1024 * 1024; // 10 MB
const int _kHeavyAudioBytes = 15 * 1024 * 1024; // 15 MB
const int _kHeavyVideoBytes = 100 * 1024 * 1024; // 100 MB

// URLs oficiales de las herramientas gratuitas recomendadas al logopeda para
// comprimir archivos antes de volver a adjuntarlos. Centralizadas aqui para
// que un cambio puntual (p. ej. actualizar un dominio) sea trivial.
const String _kToolHandBrakeUrl = 'https://handbrake.fr';
const String _kToolCloudConvertUrl = 'https://cloudconvert.com';
const String _kToolAudacityUrl = 'https://www.audacityteam.org';
const String _kToolOnlineAudioConverterUrl =
    'https://online-audio-converter.com';
const String _kToolTinyPngUrl = 'https://tinypng.com';
const String _kToolSquooshUrl = 'https://squoosh.app';

// Tipo de media al que se refiere un archivo adjuntado o rechazado por el
// dialogo de "archivo pesado". Encapsula el enum para no acoplar el editor
// al modelo de dominio.
enum _MediaKind { image, audio, video }

// Resultado que devuelve el dialogo de aviso de archivo pesado: el usuario
// puede confirmar seguir con el archivo tal cual, o pedir cambiarlo por otro.
enum _HeavyFileDecision { useAnyway, changeFile }

// Pantalla aparte donde el logopeda edita un item de plantilla Personalizada, gestionando su texto y sus archivos multimedia opcionales (imagen, audio y vídeo). Los archivos seleccionados permanecen en memoria como bytes y solo se subirán al bucket de Storage cuando se finalice el wizard completo.
class CustomItemEditorPage extends StatefulWidget {
  const CustomItemEditorPage({super.key});

  @override
  State<CustomItemEditorPage> createState() => _CustomItemEditorPageState();
}

class _CustomItemEditorPageState extends State<CustomItemEditorPage> {
  // Controlador del campo de texto del item.
  late final TextEditingController _textController;

  // Error inline del campo de texto del item. Se muestra en rojo bajo el campo
  // cuando el logopeda intenta guardar sin haber escrito nada, y se limpia
  // automaticamente en cuanto empieza a teclear para retroalimentacion inmediata.
  String? _textError;

  // Borrador actualmente editado en pantalla.
  late CustomItemDraft _draft;

  // Indica si la pantalla está editando un item existente o creando uno nuevo.
  bool _isEditing = false;

  // Evita procesar los argumentos más de una vez por instancia.
  bool _isInitialized = false;

  @override
  void initState() {
    super.initState();
    _textController = TextEditingController();

    // Al teclear en el campo de texto, se limpia el error inline para que el
    // logopeda reciba retroalimentacion inmediata de que la correccion fue
    // registrada, sin esperar a pulsar el boton de guardar de nuevo.
    _textController.addListener(() {
      if (_textError != null) {
        setState(() => _textError = null);
      }
    });
    // Inicializa un borrador vacío como fallback hasta procesar los argumentos.
    _draft = CustomItemDraft(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      text: '',
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    if (!_isInitialized) {
      final args = ModalRoute.of(context)?.settings.arguments;

      if (args is CustomItemDraft) {
        _draft = args;
        _textController.text = args.text;
        _isEditing = true;
      }

      _isInitialized = true;
    }
  }

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  // Abre el selector adecuado para añadir o cambiar la imagen del item.
  // Si el archivo seleccionado excede el umbral de "pesado" para imagenes,
  // muestra un dialogo informativo con opcion a cambiarlo por otro antes de
  // dejarlo asociado al borrador.
  Future<void> _pickImage() async {
    final t = AppLocalizations.of(context)!;
    final cameraAvailable = ImageService.instance.isCameraAvailable;

    // Si la cámara no está disponible, abre la galería directamente.
    if (!cameraAvailable) {
      final bytes = await ImageService.instance.pickFromGallery();
      if (bytes == null) return;
      final accepted = await _confirmHeavyFileIfNeeded(
        kind: _MediaKind.image,
        sizeBytes: bytes.length,
      );
      if (!accepted) {
        // El usuario eligio cambiar de archivo: relanza el selector.
        unawaited(_pickImage());
        return;
      }
      setState(() {
        _draft = _draft.copyWith(
          imageBytes: bytes,
          imageFileName: _generateImageFileName(),
          imageUrl: null,
        );
      });
      return;
    }

    // En móvil ofrece elegir entre galería y cámara.
    final source = await showModalBottomSheet<String>(
      context: context,
      builder: (sheetContext) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.all(AppSpacing.md),
                child: Text(t.choosePhotoSource, style: AppTextStyles.title),
              ),
              ListTile(
                leading: const Icon(Icons.photo_library_outlined),
                title: Text(t.photoFromGallery),
                onTap: () => Navigator.pop(sheetContext, 'gallery'),
              ),
              ListTile(
                leading: const Icon(Icons.camera_alt_outlined),
                title: Text(t.photoFromCamera),
                onTap: () => Navigator.pop(sheetContext, 'camera'),
              ),
            ],
          ),
        );
      },
    );

    if (source == null) return;

    final bytes = source == 'gallery'
        ? await ImageService.instance.pickFromGallery()
        : await ImageService.instance.pickFromCamera();

    if (bytes == null) return;

    final accepted = await _confirmHeavyFileIfNeeded(
      kind: _MediaKind.image,
      sizeBytes: bytes.length,
    );
    if (!accepted) {
      unawaited(_pickImage());
      return;
    }

    setState(() {
      _draft = _draft.copyWith(
        imageBytes: bytes,
        imageFileName: _generateImageFileName(),
        imageUrl: null,
      );
    });
  }

  // Pide confirmación al logopeda y elimina la imagen del borrador.
  Future<void> _removeImage() async {
    final t = AppLocalizations.of(context)!;
    final confirmed = await _confirm(
      title: t.customItemConfirmRemoveImageTitle,
      message: t.customItemConfirmRemoveImageMessage,
    );
    if (!confirmed) return;
    setState(() {
      _draft = _draft.copyWith(clearImage: true);
    });
  }

  // Abre el selector de audios y guarda el archivo seleccionado en el borrador.
  // Si el archivo excede el umbral de "pesado" para audios, muestra un dialogo
  // informativo con opcion a cambiarlo por otro antes de asociarlo al borrador.
  // Captura la excepcion UnsupportedMediaFormatException que lanza el servicio
  // cuando el usuario fuerza un formato no listado (defensa en profundidad)
  // y la traduce a un SnackBar amable que invita a probar con otro archivo.
  Future<void> _pickAudio() async {
    final PickedMediaFile? picked;
    try {
      picked = await ImageService.instance.pickAudio();
    } on UnsupportedMediaFormatException catch (e) {
      _showUnsupportedFormatSnack(e);
      return;
    }
    if (picked == null) return;
    final accepted = await _confirmHeavyFileIfNeeded(
      kind: _MediaKind.audio,
      sizeBytes: picked.bytes.length,
    );
    if (!accepted) {
      unawaited(_pickAudio());
      return;
    }
    setState(() {
      _draft = _draft.copyWith(
        audioBytes: picked!.bytes,
        audioFileName: picked.fileName,
        audioContentType: picked.contentType,
        audioUrl: null,
      );
    });
  }

  // Pide confirmación al logopeda y elimina el audio del borrador.
  Future<void> _removeAudio() async {
    final t = AppLocalizations.of(context)!;
    final confirmed = await _confirm(
      title: t.customItemConfirmRemoveAudioTitle,
      message: t.customItemConfirmRemoveAudioMessage,
    );
    if (!confirmed) return;
    setState(() {
      _draft = _draft.copyWith(clearAudio: true);
    });
  }

  // Abre el selector de videos y guarda el archivo seleccionado en el borrador.
  // Si el archivo excede el umbral de "pesado" para videos, muestra un dialogo
  // informativo con opcion a cambiarlo por otro antes de asociarlo al borrador.
  // Captura la excepcion UnsupportedMediaFormatException que lanza el servicio
  // cuando el usuario fuerza un formato no listado y la traduce a un SnackBar.
  Future<void> _pickVideo() async {
    final PickedMediaFile? picked;
    try {
      picked = await ImageService.instance.pickVideo();
    } on UnsupportedMediaFormatException catch (e) {
      _showUnsupportedFormatSnack(e);
      return;
    }
    if (picked == null) return;
    final accepted = await _confirmHeavyFileIfNeeded(
      kind: _MediaKind.video,
      sizeBytes: picked.bytes.length,
    );
    if (!accepted) {
      unawaited(_pickVideo());
      return;
    }
    setState(() {
      _draft = _draft.copyWith(
        videoBytes: picked!.bytes,
        videoFileName: picked.fileName,
        videoContentType: picked.contentType,
        videoUrl: null,
      );
    });
  }

  // Pide confirmación al logopeda y elimina el vídeo del borrador.
  Future<void> _removeVideo() async {
    final t = AppLocalizations.of(context)!;
    final confirmed = await _confirm(
      title: t.customItemConfirmRemoveVideoTitle,
      message: t.customItemConfirmRemoveVideoMessage,
    );
    if (!confirmed) return;
    setState(() {
      _draft = _draft.copyWith(clearVideo: true);
    });
  }

  // Abre el visor de imagen a pantalla completa con la imagen actual del item.
  void _previewImage() {
    if (!_draft.hasImage) return;
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ImageViewerPage(
          imageBytes: _draft.imageBytes,
          imageUrl: _draft.imageUrl,
        ),
      ),
    );
  }

  // Abre el reproductor de audio a pantalla completa con el audio actual del item.
  void _previewAudio() {
    if (!_draft.hasAudio) return;
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => AudioPlayerPage(
          audioBytes: _draft.audioBytes,
          audioContentType: _draft.audioContentType,
          audioUrl: _draft.audioUrl,
        ),
      ),
    );
  }

  // Abre el reproductor de vídeo a pantalla completa con el vídeo actual del item.
  void _previewVideo() {
    if (!_draft.hasVideo) return;
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => VideoPlayerPage(
          videoBytes: _draft.videoBytes,
          videoUrl: _draft.videoUrl,
        ),
      ),
    );
  }

  // Muestra un diálogo de confirmación reutilizable.
  Future<bool> _confirm({
    required String title,
    required String message,
  }) async {
    final t = AppLocalizations.of(context)!;
    final result = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(title),
          content: Text(message),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: Text(t.cancelAction),
            ),
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, true),
              child: Text(
                t.confirmAction,
                style: const TextStyle(color: Colors.red),
              ),
            ),
          ],
        );
      },
    );
    return result == true;
  }

  // Genera un nombre sintetico para la imagen seleccionada desde la galeria
  // o la camara, porque image_picker no expone el nombre original del
  // archivo. El patron incluye la fecha y hora en formato compacto para que
  // dos imagenes seleccionadas sucesivamente no colisionen visualmente en
  // la preview del item.
  String _generateImageFileName() {
    final now = DateTime.now();
    final y = now.year.toString().padLeft(4, '0');
    final mo = now.month.toString().padLeft(2, '0');
    final d = now.day.toString().padLeft(2, '0');
    final h = now.hour.toString().padLeft(2, '0');
    final mi = now.minute.toString().padLeft(2, '0');
    final s = now.second.toString().padLeft(2, '0');
    return 'imagen_$y$mo${d}_$h$mi$s.jpg';
  }

  // Muestra un SnackBar amable cuando el usuario intenta adjuntar un archivo
  // cuya extension no esta en la lista blanca del servicio. Lista los
  // formatos aceptados y los puntos de guia para que el usuario sepa que
  // debe cambiar, sin tecnicismos ni tener que reabrir el editor.
  void _showUnsupportedFormatSnack(UnsupportedMediaFormatException e) {
    if (!mounted) return;
    final t = AppLocalizations.of(context)!;
    final String message;
    switch (e.kind) {
      case MediaKind.image:
        message = t.errorUnsupportedImageFormat(
          e.acceptedExtensions.join(', '),
        );
        break;
      case MediaKind.audio:
        message = t.errorUnsupportedAudioFormat(
          e.acceptedExtensions.join(', '),
        );
        break;
      case MediaKind.video:
        message = t.errorUnsupportedVideoFormat(
          e.acceptedExtensions.join(', '),
        );
        break;
    }
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  // Comprueba el tamano del archivo recien adjuntado contra el umbral
  // adaptativo del tipo correspondiente. Si lo supera, muestra el dialogo
  // informativo de "archivo pesado" (con enlaces a herramientas gratuitas de
  // compresion) y devuelve true si el usuario decide usar el archivo tal
  // cual, o false si prefiere cambiarlo por otro. Si no excede el umbral,
  // devuelve true directamente sin molestar al usuario.
  Future<bool> _confirmHeavyFileIfNeeded({
    required _MediaKind kind,
    required int sizeBytes,
  }) async {
    final threshold = switch (kind) {
      _MediaKind.image => _kHeavyImageBytes,
      _MediaKind.audio => _kHeavyAudioBytes,
      _MediaKind.video => _kHeavyVideoBytes,
    };
    if (sizeBytes <= threshold) return true;

    if (!mounted) return true;
    final decision = await showDialog<_HeavyFileDecision>(
      context: context,
      builder: (dialogContext) {
        return _HeavyFileDialog(kind: kind, sizeBytes: sizeBytes);
      },
    );
    return decision != _HeavyFileDecision.changeFile;
  }

  // Valida los campos y devuelve el borrador completo a la pantalla anterior.
  // El error del texto vacio se marca inline bajo el propio campo, en rojo, y
  // se complementa con un SnackBar generico que invita a revisar los campos
  // marcados en rojo, siguiendo el patron de validacion del resto del
  // formulario de la aplicacion.
  void _saveItem() {
    final t = AppLocalizations.of(context)!;
    final text = _textController.text.trim();

    if (text.isEmpty) {
      setState(() {
        _textError = t.customItemErrorEmptyText;
      });
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text(t.errorReviewHighlightedFields)));
      return;
    }

    final updated = _draft.copyWith(text: text);
    Navigator.pop(context, updated);
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          _isEditing ? t.customItemEditorTitleEdit : t.customItemEditorTitleNew,
        ),
        centerTitle: true,
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: AppSpacing.md),
            child: Center(child: LanguageSelector()),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: ListView(
          children: [
            const SizedBox(height: AppSpacing.sm),

            AppTextField(
              label: t.customItemTextLabel,
              hint: t.customItemTextHint,
              controller: _textController,
              maxLines: 3,
              maxLength: _kCustomItemTextMaxLength,
              errorText: _textError,
            ),

            const SizedBox(height: AppSpacing.xl),

            // SECCIÓN IMAGEN
            Text(t.customItemSectionImage, style: AppTextStyles.title),
            const SizedBox(height: AppSpacing.sm),
            _MediaPreviewSection(
              hasMedia: _draft.hasImage,
              previewBuilder: () {
                if (_draft.imageBytes != null) {
                  return Image.memory(
                    _draft.imageBytes!,
                    height: 160,
                    fit: BoxFit.cover,
                  );
                }
                if (_draft.imageUrl != null) {
                  return Image.network(
                    _draft.imageUrl!,
                    height: 160,
                    fit: BoxFit.cover,
                  );
                }
                return const SizedBox.shrink();
              },
              previewLabel: t.customItemImagePreview,
              addLabel: t.customItemAddImage,
              addSubLabel: t.customItemAddImageSubLabel,
              changeLabel: t.customItemChangeImage,
              removeLabel: t.customItemRemoveImage,
              onPick: _pickImage,
              onRemove: _removeImage,
              onPreview: _previewImage,
            ),

            const SizedBox(height: AppSpacing.xl),

            // SECCIÓN AUDIO
            Text(t.customItemSectionAudio, style: AppTextStyles.title),
            const SizedBox(height: AppSpacing.sm),
            _MediaPreviewSection(
              hasMedia: _draft.hasAudio,
              previewBuilder: () => _MediaFilePreview(
                icon: Icons.audiotrack,
                label: t.customItemAudioPreview,
              ),
              previewLabel: t.customItemAudioPreview,
              addLabel: t.customItemAddAudio,
              addSubLabel: t.customItemAddAudioSubLabel,
              changeLabel: t.customItemChangeAudio,
              removeLabel: t.customItemRemoveAudio,
              onPick: _pickAudio,
              onRemove: _removeAudio,
              onPreview: _previewAudio,
            ),

            const SizedBox(height: AppSpacing.xl),

            // SECCIÓN VÍDEO
            Text(t.customItemSectionVideo, style: AppTextStyles.title),
            const SizedBox(height: AppSpacing.sm),
            _MediaPreviewSection(
              hasMedia: _draft.hasVideo,
              previewBuilder: () => _MediaFilePreview(
                icon: Icons.videocam,
                label: t.customItemVideoPreview,
              ),
              previewLabel: t.customItemVideoPreview,
              addLabel: t.customItemAddVideo,
              addSubLabel: t.customItemAddVideoSubLabel,
              changeLabel: t.customItemChangeVideo,
              removeLabel: t.customItemRemoveVideo,
              onPick: _pickVideo,
              onRemove: _removeVideo,
              onPreview: _previewVideo,
            ),

            const SizedBox(height: AppSpacing.xl),

            AppButton(label: t.customItemSaveButton, onPressed: _saveItem),
          ],
        ),
      ),
    );
  }
}

// Sección reutilizable para gestionar uno de los tres archivos multimedia.
// Cuando el item ya tiene un archivo asignado se muestran tres acciones: la previsualización a pantalla completa, el reemplazo del archivo actual y la eliminación. Además, la propia previsualización integrada es tappable como atajo equivalente al botón de previsualización a pantalla completa.
class _MediaPreviewSection extends StatelessWidget {
  final bool hasMedia;
  final Widget Function() previewBuilder;
  final String previewLabel;
  final String addLabel;
  // Subtexto opcional que aparece solo en el boton de anadir, debajo del
  // label principal, para informar al usuario de los formatos aceptados y
  // del tamano maximo permitido antes incluso de que abra el selector.
  // Cuando es null el boton conserva su aspecto original de una sola linea.
  final String? addSubLabel;
  final String changeLabel;
  final String removeLabel;
  final VoidCallback onPick;
  final VoidCallback onRemove;
  final VoidCallback onPreview;

  const _MediaPreviewSection({
    required this.hasMedia,
    required this.previewBuilder,
    required this.previewLabel,
    required this.addLabel,
    this.addSubLabel,
    required this.changeLabel,
    required this.removeLabel,
    required this.onPick,
    required this.onRemove,
    required this.onPreview,
  });

  @override
  Widget build(BuildContext context) {
    if (!hasMedia) {
      return AppButton(
        label: addLabel,
        subLabel: addSubLabel,
        onPressed: onPick,
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Previsualizacion integrada que tambien abre el visor al pulsarla.
        InkWell(
          onTap: onPreview,
          borderRadius: BorderRadius.circular(8),
          child: AppCard(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Stack(
              alignment: Alignment.center,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: previewBuilder(),
                ),
                // Icono superpuesto que indica que la zona es interactiva.
                Positioned(
                  right: AppSpacing.sm,
                  bottom: AppSpacing.sm,
                  child: Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.55),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.open_in_full,
                      size: 18,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.sm),

        // Boton explicito de previsualizacion para mayor descubribilidad.
        AppButton(label: previewLabel, onPressed: onPreview),

        const SizedBox(height: AppSpacing.sm),

        // Acciones complementarias para reemplazar o eliminar el archivo.
        Row(
          children: [
            Expanded(
              child: AppButton(label: changeLabel, onPressed: onPick),
            ),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: AppButton(
                label: removeLabel,
                onPressed: onRemove,
                isDestructive: true,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

// Vista previa simple para archivos de audio o vídeo, que no pueden mostrarse inline durante el wizard sin reproductores especializados. Muestra un icono representativo junto al nombre genérico del tipo de archivo seleccionado.
class _MediaFilePreview extends StatelessWidget {
  final IconData icon;
  final String label;

  const _MediaFilePreview({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 80,
      alignment: Alignment.center,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 40),
          const SizedBox(width: AppSpacing.md),
          Text(label, style: AppTextStyles.body),
        ],
      ),
    );
  }
}

// Dialogo informativo que aparece cuando el logopeda adjunta un archivo que
// supera el umbral adaptativo de "pesado" para su tipo. Avisa del impacto
// que tendra en la subida y la descarga posterior del paciente, y propone
// herramientas gratuitas de compresion (con enlaces clicables) para que el
// usuario pueda reducir el tamano del archivo antes de volver a adjuntarlo.
// No es bloqueante: el logopeda puede optar por usar el archivo tal cual.
class _HeavyFileDialog extends StatelessWidget {
  final _MediaKind kind;
  final int sizeBytes;

  const _HeavyFileDialog({required this.kind, required this.sizeBytes});

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final sizeLabel = FileSizeFormatter.format(context, sizeBytes);

    final bodyText = switch (kind) {
      _MediaKind.image => t.heavyFileDialogBodyImage(sizeLabel),
      _MediaKind.audio => t.heavyFileDialogBodyAudio(sizeLabel),
      _MediaKind.video => t.heavyFileDialogBodyVideo(sizeLabel),
    };

    return AlertDialog(
      icon: Icon(
        Icons.info_outline,
        color: Theme.of(context).colorScheme.primary,
        size: 32,
      ),
      title: Text(t.heavyFileDialogTitle),
      content: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(bodyText, style: AppTextStyles.body),
            const SizedBox(height: AppSpacing.md),
            // Bloque de recomendacion de herramientas, encabezado por un
            // icono de bombilla Material (en lugar del emoji 💡 historico)
            // para garantizar que se renderice bien en todas las plataformas
            // y mantener la coherencia visual con el resto de iconos de la
            // aplicacion, que usan todos la familia Material Icons.
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 2, right: AppSpacing.xs),
                  child: Icon(
                    Icons.lightbulb_outline_rounded,
                    size: 20,
                    color: Colors.amber.shade700,
                  ),
                ),
                Expanded(
                  child: Text(
                    t.heavyFileDialogRecommendationIntro,
                    style: AppTextStyles.body,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.sm),
            _ToolsRecommendationLine(kind: kind),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () =>
              Navigator.pop(context, _HeavyFileDecision.changeFile),
          child: Text(t.heavyFileDialogChangeFile),
        ),
        TextButton(
          onPressed: () => Navigator.pop(context, _HeavyFileDecision.useAnyway),
          child: Text(t.heavyFileDialogUseAnyway),
        ),
      ],
    );
  }
}

// Linea dentro del dialogo de archivo pesado que muestra las dos herramientas
// recomendadas para el tipo de media correspondiente. Cada nombre de
// herramienta aparece como un enlace clicable (azul subrayado) que abre la
// web oficial en el navegador por defecto del usuario mediante url_launcher.
// Se usa RichText con TapGestureRecognizer no, sino un Wrap con Material
// InkWell para mantenerlo accesible y evitar manejar recognizers manualmente.
class _ToolsRecommendationLine extends StatelessWidget {
  final _MediaKind kind;

  const _ToolsRecommendationLine({required this.kind});

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;

    // Para cada tipo de media definimos los dos nombres a mostrar y sus URLs
    // asociadas, asi como el patron de texto localizado que los rodea con el
    // conector "o" propio del idioma activo.
    late final String tool1Name;
    late final String tool1Url;
    late final String tool2Name;
    late final String tool2Url;
    late final String pattern;
    switch (kind) {
      case _MediaKind.image:
        tool1Name = 'TinyPNG';
        tool1Url = _kToolTinyPngUrl;
        tool2Name = 'Squoosh';
        tool2Url = _kToolSquooshUrl;
        pattern = t.heavyFileDialogRecommendationImageTools(
          tool1Name,
          tool2Name,
        );
        break;
      case _MediaKind.audio:
        tool1Name = 'Audacity';
        tool1Url = _kToolAudacityUrl;
        tool2Name = 'Online Audio Converter';
        tool2Url = _kToolOnlineAudioConverterUrl;
        pattern = t.heavyFileDialogRecommendationAudioTools(
          tool1Name,
          tool2Name,
        );
        break;
      case _MediaKind.video:
        tool1Name = 'HandBrake';
        tool1Url = _kToolHandBrakeUrl;
        tool2Name = 'CloudConvert';
        tool2Url = _kToolCloudConvertUrl;
        pattern = t.heavyFileDialogRecommendationVideoTools(
          tool1Name,
          tool2Name,
        );
        break;
    }

    // Trocea la cadena localizada alrededor de los dos nombres de herramientas
    // para poder intercalar los InkWell clicables con el texto plano del
    // resto, manteniendo la frase coherente en ambos idiomas.
    final segments = _splitAroundTools(pattern, tool1Name, tool2Name);

    return Wrap(
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        for (final segment in segments)
          if (segment.isTool)
            _ToolLink(
              label: segment.text,
              url: segment.text == tool1Name ? tool1Url : tool2Url,
            )
          else
            Text(segment.text, style: AppTextStyles.body),
      ],
    );
  }

  // Divide la cadena patron en una secuencia de segmentos marcados como texto
  // o como nombre de herramienta, respetando el orden en que aparecen los dos
  // nombres. Esta aproximacion funciona para los patrones esperados porque
  // los nombres son unicos y nunca se solapan entre si.
  List<_TextSegment> _splitAroundTools(
    String pattern,
    String tool1,
    String tool2,
  ) {
    final segments = <_TextSegment>[];
    var remaining = pattern;
    while (remaining.isNotEmpty) {
      final idx1 = remaining.indexOf(tool1);
      final idx2 = remaining.indexOf(tool2);

      if (idx1 < 0 && idx2 < 0) {
        segments.add(_TextSegment(remaining, isTool: false));
        break;
      }

      final nextIdx = idx1 < 0
          ? idx2
          : (idx2 < 0 ? idx1 : (idx1 < idx2 ? idx1 : idx2));
      final nextName = nextIdx == idx1 ? tool1 : tool2;

      if (nextIdx > 0) {
        segments.add(
          _TextSegment(remaining.substring(0, nextIdx), isTool: false),
        );
      }
      segments.add(_TextSegment(nextName, isTool: true));
      remaining = remaining.substring(nextIdx + nextName.length);
    }
    return segments;
  }
}

// Fragmento de texto resultante de trocear la cadena de recomendacion, con
// marca de si representa el nombre de una herramienta clicable o texto plano.
class _TextSegment {
  final String text;
  final bool isTool;

  const _TextSegment(this.text, {required this.isTool});
}

// Enlace clicable que abre la URL asociada en el navegador externo del
// usuario cuando se toca. Pintado con el estilo tipico de link (color
// primario del tema y subrayado) para que resulte evidente que es tocable.
class _ToolLink extends StatelessWidget {
  final String label;
  final String url;

  const _ToolLink({required this.label, required this.url});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.primary;
    return InkWell(
      onTap: () => _openUrl(context, url),
      child: Text(
        label,
        style: AppTextStyles.body.copyWith(
          color: color,
          decoration: TextDecoration.underline,
          decorationColor: color,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  // Delega en url_launcher la apertura de la URL y, si por cualquier motivo
  // no se puede abrir (por ejemplo, un navegador no asociado o una URL mal
  // formada en el futuro), avisa al usuario con un SnackBar discreto en
  // lugar de fallar en silencio.
  Future<void> _openUrl(BuildContext context, String url) async {
    final uri = Uri.parse(url);
    final messenger = ScaffoldMessenger.of(context);
    final t = AppLocalizations.of(context)!;
    try {
      final opened = await launchUrl(uri, mode: LaunchMode.externalApplication);
      if (!opened) {
        messenger
          ..hideCurrentSnackBar()
          ..showSnackBar(SnackBar(content: Text(t.linkOpenFailed(url))));
      }
    } catch (_) {
      messenger
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text(t.linkOpenFailed(url))));
    }
  }
}
