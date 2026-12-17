import 'package:flutter/material.dart';

import '../../../../../../config/theme/app_spacing.dart';
import '../../../../../../config/theme/app_text_styles.dart';
import '../../../../../../core/routes/app_routes.dart';
import '../../../../../../core/utils/input_formatters.dart';
import '../../../../../../l10n/app_localizations.dart';
import '../../../../../../shared/widgets/app_button.dart';
import '../../../../../../shared/widgets/app_text_field.dart';
import '../../../../../../shared/widgets/language_selector.dart';
import '../../../../domain/models/template_enums.dart';

// Limites de longitud aplicados a los campos de texto del wizard, siguiendo
// el mismo patron que el formulario de alta de pacientes.
const int _kTemplateNameMaxLength = 60;
const int _kTemplateObjectiveMaxLength = 200;
const int _kRecommendedAgeMaxLength = 5;
const int _kTemplateObservationsMaxLength = 500;

// Pantalla común del wizard donde el logopeda introduce los datos generales de la plantilla, independientemente de su tipo.
// Recibe como argumento el código del TemplateType seleccionado en la pantalla anterior y, al pulsar Continuar, navega a la pantalla específica del tipo pasando una estructura con todos los datos recogidos hasta ese momento.
class WizardGeneralConfigPage extends StatefulWidget {
  const WizardGeneralConfigPage({super.key});

  @override
  State<WizardGeneralConfigPage> createState() =>
      _WizardGeneralConfigPageState();
}

class _WizardGeneralConfigPageState extends State<WizardGeneralConfigPage> {
  // Controladores de los campos editables de la pantalla.
  late final TextEditingController _nameController;
  late final TextEditingController _objectiveController;
  late final TextEditingController _recommendedAgeController;
  late final TextEditingController _observationsController;

  // Almacena el nivel actualmente seleccionado por el logopeda.
  TemplateLevel _selectedLevel = TemplateLevel.initial;

  // Almacena el tipo de plantilla recibido desde la pantalla anterior.
  TemplateType _selectedType = TemplateType.custom;

  // Evita procesar los argumentos más de una vez por instancia.
  bool _isInitialized = false;

  // Errores inline por campo, mostrados bajo cada AppTextField cuando el
  // logopeda intenta avanzar sin haber rellenado correctamente los datos
  // obligatorios o con un formato invalido. Se limpian automaticamente al
  // teclear en el campo correspondiente para dar retroalimentacion inmediata.
  String? _nameError;
  String? _objectiveError;
  String? _recommendedAgeError;

  // Claves globales de cada bloque del formulario para el scroll automatico
  // hasta el primer campo con error al pulsar el boton de continuar.
  final ScrollController _scrollController = ScrollController();
  final GlobalKey _nameFieldKey = GlobalKey();
  final GlobalKey _objectiveFieldKey = GlobalKey();
  final GlobalKey _recommendedAgeFieldKey = GlobalKey();

  // Formato aceptado para la edad recomendada: una unica cifra o rango de
  // cifras, con una o dos cifras a cada lado del guion. Admite "5", "15",
  // "5-8" o "10-18"; rechaza "55555", "5-", "a", "5-a", "-5", etc.
  static final RegExp _kRecommendedAgePattern = RegExp(r'^\d{1,2}(-\d{1,2})?$');

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController();
    _objectiveController = TextEditingController();
    _recommendedAgeController = TextEditingController();
    _observationsController = TextEditingController();

    // Al teclear en un campo, se limpia su error inline para que el logopeda
    // reciba retroalimentacion inmediata de que la correccion fue registrada,
    // sin necesidad de volver a pulsar el boton de continuar.
    _nameController.addListener(() {
      if (_nameError != null) setState(() => _nameError = null);
    });
    _objectiveController.addListener(() {
      if (_objectiveError != null) setState(() => _objectiveError = null);
    });
    _recommendedAgeController.addListener(() {
      if (_recommendedAgeError != null) {
        setState(() => _recommendedAgeError = null);
      }
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    if (!_isInitialized) {
      final args = ModalRoute.of(context)?.settings.arguments;

      // La pantalla anterior pasa el código del tipo seleccionado.
      if (args is String && args.trim().isNotEmpty) {
        _selectedType = TemplateTypeMapper.fromCode(args);
      }

      _isInitialized = true;
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _objectiveController.dispose();
    _recommendedAgeController.dispose();
    _observationsController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  // Hace scroll automatico hasta el primer GlobalKey con un error activo,
  // para que el logopeda vea sin pensar donde esta la primera cosa a
  // corregir al pulsar el boton de continuar.
  void _scrollToFirstError(List<GlobalKey> errorAnchors) {
    for (final key in errorAnchors) {
      final ctx = key.currentContext;
      if (ctx != null) {
        Scrollable.ensureVisible(
          ctx,
          duration: const Duration(milliseconds: 350),
          curve: Curves.easeInOut,
          alignment: 0.1,
        );
        return;
      }
    }
  }

  // Valida los campos y avanza a la siguiente pantalla del wizard. Cada campo
  // obligatorio que este vacio o con un formato invalido se marca en rojo con
  // su mensaje inline correspondiente, siguiendo el patron de validacion del
  // resto de pantallas de la aplicacion (formulario de paciente, registro,
  // etc). Ademas de los errores por campo se muestra un SnackBar generico
  // que invita al logopeda a revisar los campos marcados en rojo, y se hace
  // scroll automatico al primer campo con error.
  void _continueToNextStep() {
    final t = AppLocalizations.of(context)!;

    final name = _nameController.text.trim();
    final objective = _objectiveController.text.trim();
    final recommendedAge = _recommendedAgeController.text.trim();
    final observations = _observationsController.text.trim();

    String? nameError;
    String? objectiveError;
    String? recommendedAgeError;

    if (name.isEmpty) {
      nameError = t.errorGenericFieldRequired;
    }

    if (objective.isEmpty) {
      objectiveError = t.errorGenericFieldRequired;
    }

    if (recommendedAge.isEmpty) {
      recommendedAgeError = t.errorGenericFieldRequired;
    } else if (!_kRecommendedAgePattern.hasMatch(recommendedAge)) {
      // Formato correcto pero valor no valido: no es ni una cifra ni un
      // rango con el formato esperado "X" o "X-Y".
      recommendedAgeError = t.errorInvalidAgeFormat;
    } else {
      // Si es un rango, comprobar ademas que la primera edad es menor o igual
      // que la segunda, para no permitir "8-5" u otros rangos incoherentes.
      final parts = recommendedAge.split('-');
      if (parts.length == 2) {
        final start = int.tryParse(parts[0]);
        final end = int.tryParse(parts[1]);
        if (start != null && end != null && start > end) {
          recommendedAgeError = t.errorInvalidAgeFormat;
        }
      }
    }

    final hasAnyError =
        nameError != null ||
        objectiveError != null ||
        recommendedAgeError != null;

    if (hasAnyError) {
      setState(() {
        _nameError = nameError;
        _objectiveError = objectiveError;
        _recommendedAgeError = recommendedAgeError;
      });

      // Orden de los anchors segun el orden visual de los campos en pantalla,
      // para que el scroll aterrice siempre en el primer campo a corregir.
      final anchors = <GlobalKey>[];
      if (nameError != null) anchors.add(_nameFieldKey);
      if (objectiveError != null) anchors.add(_objectiveFieldKey);
      if (recommendedAgeError != null) anchors.add(_recommendedAgeFieldKey);

      _scrollToFirstError(anchors);
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text(t.errorReviewHighlightedFields)));
      return;
    }

    // Construye un mapa con los datos generales acumulados hasta ahora.
    // El wizard utiliza un mapa como contenedor de transferencia entre pantallas porque los datos van enriqueciéndose paso a paso y los distintos subtipos requieren campos diferentes según se avanza.
    final wizardData = <String, dynamic>{
      'type': _selectedType.code,
      'name': name,
      'objective': objective,
      'recommendedAge': recommendedAge,
      'level': _selectedLevel.code,
      'observations': observations,
    };

    // Determina la ruta del siguiente paso según el tipo elegido.
    final nextRoute = _resolveNextRouteForType(_selectedType);

    Navigator.pushNamed(context, nextRoute, arguments: wizardData);
  }

  // Devuelve la ruta del siguiente paso del wizard según el tipo recibido.
  // Custom no tiene pantalla específica de tipo y salta directamente al paso de contenido. El resto de tipos tendrán su propia pantalla de configuración específica antes del paso de contenido.
  String _resolveNextRouteForType(TemplateType type) {
    switch (type) {
      case TemplateType.custom:
        return AppRoutes.wizardCustomContent;
      case TemplateType.phonemes:
      case TemplateType.motor:
      case TemplateType.comprehension:
      case TemplateType.vocabulary:
      case TemplateType.sequences:
      case TemplateType.unknown:
        // TODO: MIGRACION_PLANTILLAS — Devolver la ruta de la pantalla específica de cada tipo cuando estén implementadas.
        return AppRoutes.wizardCustomContent;
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text(t.templateConfigTitle(_selectedType.localized(context))),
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
          controller: _scrollController,
          children: [
            const SizedBox(height: AppSpacing.sm),

            Text(t.basicConfigSection, style: AppTextStyles.title),
            const SizedBox(height: AppSpacing.md),

            Container(
              key: _nameFieldKey,
              child: AppTextField(
                label: t.templateNameLabel,
                controller: _nameController,
                maxLength: _kTemplateNameMaxLength,
                errorText: _nameError,
                inputFormatters: [
                  AppInputFormatters.templateNameFormatter(
                    context: context,
                    errorMessage: t.errorInvalidTemplateNameChar,
                  ),
                ],
              ),
            ),

            const SizedBox(height: AppSpacing.md),

            Container(
              key: _objectiveFieldKey,
              child: AppTextField(
                label: t.objectiveLabel,
                controller: _objectiveController,
                maxLength: _kTemplateObjectiveMaxLength,
                errorText: _objectiveError,
              ),
            ),

            const SizedBox(height: AppSpacing.md),

            Container(
              key: _recommendedAgeFieldKey,
              child: AppTextField(
                label: t.recommendedAgeLabel,
                hint: t.recommendedAgeHint,
                controller: _recommendedAgeController,
                keyboardType: TextInputType.text,
                maxLength: _kRecommendedAgeMaxLength,
                errorText: _recommendedAgeError,
                inputFormatters: [
                  AppInputFormatters.ageRangeFormatter(
                    context: context,
                    errorMessage: t.errorInvalidAgeChar,
                  ),
                ],
              ),
            ),

            const SizedBox(height: AppSpacing.lg),

            Text(t.levelLabel, style: AppTextStyles.body),

            const SizedBox(height: AppSpacing.sm),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _LevelChip(
                  label: TemplateLevel.initial.localized(context),
                  selected: _selectedLevel == TemplateLevel.initial,
                  onTap: () =>
                      setState(() => _selectedLevel = TemplateLevel.initial),
                ),
                _LevelChip(
                  label: TemplateLevel.medium.localized(context),
                  selected: _selectedLevel == TemplateLevel.medium,
                  onTap: () =>
                      setState(() => _selectedLevel = TemplateLevel.medium),
                ),
                _LevelChip(
                  label: TemplateLevel.advanced.localized(context),
                  selected: _selectedLevel == TemplateLevel.advanced,
                  onTap: () =>
                      setState(() => _selectedLevel = TemplateLevel.advanced),
                ),
              ],
            ),

            const SizedBox(height: AppSpacing.lg),

            AppTextField(
              label: t.templateObservationsLabel,
              controller: _observationsController,
              maxLines: 3,
              maxLength: _kTemplateObservationsMaxLength,
            ),

            const SizedBox(height: AppSpacing.xl),

            AppButton(label: t.continueButton, onPressed: _continueToNextStep),
          ],
        ),
      ),
    );
  }
}

// Chip reutilizable para seleccionar el nivel de la plantilla.
class _LevelChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _LevelChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ChoiceChip(
      label: Text(label, style: AppTextStyles.bodySecondary),
      selected: selected,
      onSelected: (_) => onTap(),
    );
  }
}
