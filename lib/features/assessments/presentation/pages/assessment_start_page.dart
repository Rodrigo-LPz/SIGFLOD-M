import 'package:flutter/material.dart';

import '../../../../config/theme/app_spacing.dart';
import '../../../../config/theme/app_text_styles.dart';
import '../../../../core/services/session_service.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../shared/widgets/app_button.dart';
import '../../../../shared/widgets/app_card.dart';
import '../../../patients/domain/models/patient_model.dart';
import '../../data/repositories/assessment_firestore_repository.dart';
import '../../domain/models/assessment_enums.dart';
import '../../domain/models/assessment_model.dart';
import 'assessment_wizard_page.dart';

// Pantalla que recoge la configuracion previa a la creacion de una nueva evaluacion
// diagnostica. Muestra dos tarjetas (primera evaluacion y reevaluacion) con un boton propio en
// cada una, y habilita solo el correspondiente segun el estado actual del paciente: si todavia
// no tiene evaluacion inicial se permite crear la primera, y si ya la tiene se permite crear
// una reevaluacion heredando sus datos.
class AssessmentStartPage extends StatefulWidget {
  final PatientModel patient;

  const AssessmentStartPage({super.key, required this.patient});

  @override
  State<AssessmentStartPage> createState() => _AssessmentStartPageState();
}

class _AssessmentStartPageState extends State<AssessmentStartPage> {
  // Ancho fijo compartido por los dos botones de accion de las tarjetas. Garantiza simetria
  // visual entre "Crear Evaluación" y "Reevaluar" independientemente de la longitud real de
  // cada etiqueta; ambos ocupan el mismo espacio y el texto queda centrado en su interior.
  static const double _actionButtonWidth = 180;

  // Estado de carga del conteo inicial de evaluaciones del paciente. Es null mientras la
  // consulta esta en curso, y se rellena con los contadores en cuanto Firestore responde.
  AssessmentCounts? _counts;

  // Estado de creacion en curso. Mientras es true los botones quedan deshabilitados para
  // evitar doble-click accidentales durante la llamada a Firestore.
  bool _creating = false;

  // Error de la consulta inicial de conteo, para permitir reintentar sin obligar al usuario a
  // salir y volver a entrar a la pantalla.
  String? _loadError;

  @override
  void initState() {
    super.initState();
    _loadCounts();
  }

  // Lanza (o relanza) la consulta del conteo de evaluaciones del paciente desde Firestore.
  Future<void> _loadCounts() async {
    setState(() {
      _counts = null;
      _loadError = null;
    });
    try {
      final result = await AssessmentFirestoreRepository.instance
          .countByPatient(widget.patient.id);
      if (!mounted) return;
      setState(() => _counts = result);
    } catch (_) {
      if (!mounted) return;
      setState(
        () =>
            _loadError = AppLocalizations.of(context)!.assessmentStartLoadError,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(title: Text(t.assessmentStartTitle)),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: _buildBody(t),
        ),
      ),
    );
  }

  // Resuelve el cuerpo de la pantalla segun el estado actual: cargando, error, o ya con el
  // conteo obtenido y las tarjetas listas para pintarse.
  Widget _buildBody(AppLocalizations t) {
    if (_loadError != null) {
      return Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            _loadError!,
            style: AppTextStyles.body,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: AppSpacing.md),
          AppButton(
            label: t.assessmentStartRetry,
            onPressed: _loadCounts,
            isExpanded: false,
          ),
        ],
      );
    }

    final counts = _counts;
    if (counts == null) {
      return const Center(child: CircularProgressIndicator());
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          '${widget.patient.name} ${widget.patient.surname}',
          style: AppTextStyles.title,
        ),
        const SizedBox(height: AppSpacing.sm),
        Text(
          _buildCountsSummary(t, counts),
          style: AppTextStyles.bodySecondary,
        ),
        const SizedBox(height: AppSpacing.md),
        _buildFirstEvaluationCard(t, counts),
        const SizedBox(height: AppSpacing.sm),
        _buildReassessmentCard(t, counts),
      ],
    );
  }

  // Devuelve la frase resumen con el estado actual de evaluaciones del paciente, para ayudar
  // al logopeda a saber que accion esta disponible antes de pulsar el boton.
  String _buildCountsSummary(AppLocalizations t, AssessmentCounts counts) {
    if (counts.isEmpty) {
      return t.assessmentStartSummaryNone;
    }
    if (!counts.hasInitial) {
      return t.assessmentStartSummaryNone;
    }
    if (counts.reassessmentCount == 0) {
      return t.assessmentStartSummaryInitialOnly;
    }
    return t.assessmentStartSummaryInitialAndReassessments(
      counts.reassessmentCount,
    );
  }

  // Construye la tarjeta de la evaluacion inicial. Esta habilitada solo si el paciente todavia
  // no tiene ninguna evaluacion inicial creada; en caso contrario se muestra en gris con un
  // tooltip explicativo que avisa de que ya existe y hay que reevaluar en su lugar.
  Widget _buildFirstEvaluationCard(
    AppLocalizations t,
    AssessmentCounts counts,
  ) {
    final enabled = !counts.hasInitial && !_creating;

    return AppCard(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(t.assessmentStartFirstTitle, style: AppTextStyles.title),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    t.assessmentStartFirstDescription,
                    style: AppTextStyles.body,
                  ),
                ],
              ),
            ),
            const SizedBox(width: AppSpacing.md),
            Tooltip(
              message: enabled ? '' : t.assessmentStartFirstDisabledTooltip,
              child: SizedBox(
                width: _actionButtonWidth,
                child: AppButton(
                  label: t.assessmentStartFirstButton,
                  onPressed: enabled ? _createInitial : null,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Construye la tarjeta de reevaluacion. Esta habilitada solo si el paciente ya tiene su
  // evaluacion inicial creada; en caso contrario se muestra en gris con un tooltip que avisa
  // de que primero hay que crear la inicial.
  Widget _buildReassessmentCard(AppLocalizations t, AssessmentCounts counts) {
    final enabled = counts.hasInitial && !_creating;

    return AppCard(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    t.assessmentStartReassessmentTitle,
                    style: AppTextStyles.title,
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    t.assessmentStartReassessmentDescription,
                    style: AppTextStyles.body,
                  ),
                ],
              ),
            ),
            const SizedBox(width: AppSpacing.md),
            Tooltip(
              message: enabled
                  ? ''
                  : t.assessmentStartReassessmentDisabledTooltip,
              child: SizedBox(
                width: _actionButtonWidth,
                child: AppButton(
                  label: t.assessmentStartReassessmentButton,
                  onPressed: enabled ? _createReassessment : null,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Crea la evaluacion inicial del paciente y abre su wizard. El tipo se fija como initial y
  // no se pasa numero de reevaluacion, ya que no procede para la primera.
  Future<void> _createInitial() async {
    await _runCreation(
      type: AssessmentType.initial,
      reassessmentNumber: null,
      previousAssessmentId: null,
    );
  }

  // Crea una reevaluacion nueva del paciente y abre su wizard. El numero de reevaluacion se
  // calcula a partir del conteo actual: si ya hay N reevaluaciones, la nueva sera la N+1. En
  // el Sprint 2 este metodo tambien copiara la anamnesis de la evaluacion anterior; por ahora
  // solo deja el documento preparado con los metadatos correctos.
  Future<void> _createReassessment() async {
    final counts = _counts;
    if (counts == null) return;
    await _runCreation(
      type: AssessmentType.reassessment,
      reassessmentNumber: counts.reassessmentCount + 1,
      previousAssessmentId: null,
    );
  }

  // Ejecuta la creacion de una evaluacion de cualquier tipo y abre inmediatamente su wizard.
  // Al terminar reemplaza esta pantalla por la del wizard (pushReplacement) para que al pulsar
  // atras el usuario vuelva directamente a la lista de evaluaciones y no a esta pagina de
  // arranque, que ya no tiene sentido una vez creada la evaluacion.
  Future<void> _runCreation({
    required AssessmentType type,
    required int? reassessmentNumber,
    required String? previousAssessmentId,
  }) async {
    final t = AppLocalizations.of(context)!;
    final logopedaId = SessionService.instance.currentUser.value?.uid;

    if (logopedaId == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(t.assessmentStartSessionError)));
      return;
    }

    setState(() => _creating = true);
    try {
      final AssessmentModel created = await AssessmentFirestoreRepository
          .instance
          .createDraft(
            patientId: widget.patient.id,
            logopedaId: logopedaId,
            type: type,
            reassessmentNumber: reassessmentNumber,
            previousAssessmentId: previousAssessmentId,
          );

      if (!mounted) return;
      await Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => AssessmentWizardPage(
            patient: widget.patient,
            assessment: created,
          ),
        ),
      );
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(t.assessmentStartCreateError)));
    } finally {
      if (mounted) setState(() => _creating = false);
    }
  }
}
