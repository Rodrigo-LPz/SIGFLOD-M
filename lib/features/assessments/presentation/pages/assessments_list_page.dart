import 'package:flutter/material.dart';

import '../../../../config/theme/app_spacing.dart';
import '../../../../config/theme/app_text_styles.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../shared/widgets/app_button.dart';
import '../../../patients/domain/models/patient_model.dart';
import '../../data/repositories/assessment_firestore_repository.dart';
import '../../domain/models/assessment_enums.dart';
import '../../domain/models/assessment_model.dart';
import 'assessment_start_page.dart';
import 'assessment_wizard_page.dart';

// Pantalla con el historial de evaluaciones diagnosticas de un paciente concreto. Presenta
// el arbol de evaluaciones del paciente: la evaluacion inicial como raiz y las reevaluaciones
// como hijas indentadas, con una linea vertical conectora para que el vinculo padre-hijo se
// entienda a simple vista.
class AssessmentsListPage extends StatefulWidget {
  final PatientModel patient;

  const AssessmentsListPage({super.key, required this.patient});

  @override
  State<AssessmentsListPage> createState() => _AssessmentsListPageState();
}

class _AssessmentsListPageState extends State<AssessmentsListPage> {
  // Controla la direccion de ordenacion de las reevaluaciones dentro del arbol. Ascendente
  // por defecto (nº 1, nº 2, nº 3...) para presentar la cronologia natural de la terapia.
  bool _ascending = true;

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text(t.assessmentsListTitle),
        actions: [
          IconButton(
            icon: Icon(_ascending ? Icons.arrow_downward : Icons.arrow_upward),
            tooltip: _ascending
                ? t.assessmentsListSortDescendingTooltip
                : t.assessmentsListSortAscendingTooltip,
            onPressed: () => setState(() => _ascending = !_ascending),
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                '${widget.patient.name} ${widget.patient.surname}',
                style: AppTextStyles.title,
              ),
              const SizedBox(height: AppSpacing.md),
              Expanded(
                child: _AssessmentsTreeStream(
                  patient: widget.patient,
                  ascending: _ascending,
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              AppButton(
                label: t.assessmentsListNewButton,
                onPressed: () => _handleNewAssessment(context),
                size: AppButtonSize.large,
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Lanza el flujo de creacion de una nueva evaluacion delegando en la pantalla de arranque.
  Future<void> _handleNewAssessment(BuildContext context) async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => AssessmentStartPage(patient: widget.patient),
      ),
    );
  }
}

// Widget interno que suscribe el stream del arbol de evaluaciones del paciente y lo pinta
// con la evaluacion inicial como raiz y las reevaluaciones indentadas debajo, unidas por
// una linea vertical. Aislado para reducir rebuilds del Scaffold principal. Conserva la
// ultima data valida entre cambios de orden para evitar el parpadeo en blanco que produce
// la resuscripcion al stream, y aplica una transicion suave con AnimatedSwitcher.
class _AssessmentsTreeStream extends StatefulWidget {
  final PatientModel patient;
  final bool ascending;

  const _AssessmentsTreeStream({
    required this.patient,
    required this.ascending,
  });

  @override
  State<_AssessmentsTreeStream> createState() => _AssessmentsTreeStreamState();
}

class _AssessmentsTreeStreamState extends State<_AssessmentsTreeStream> {
  // Guarda la ultima version del arbol recibida para seguir mostrandola mientras llega la
  // siguiente, de modo que el cambio de orden no produzca un frame en blanco intermedio.
  AssessmentTree? _lastTree;

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;

    return StreamBuilder<AssessmentTree?>(
      stream: AssessmentFirestoreRepository.instance.watchTreeByPatient(
        widget.patient.id,
        ascending: widget.ascending,
      ),
      builder: (context, snapshot) {
        if (snapshot.hasData) {
          _lastTree = snapshot.data;
        }

        // Mientras se espera la primera emision del nuevo stream, conservar el arbol previo
        // en pantalla. Solo se muestra el spinner si no hay ningun arbol cacheado todavia.
        if (snapshot.connectionState == ConnectionState.waiting &&
            _lastTree == null) {
          return const Center(child: CircularProgressIndicator());
        }

        if (snapshot.hasError && _lastTree == null) {
          return Center(
            child: Text(
              t.assessmentsListLoadError,
              style: AppTextStyles.body,
              textAlign: TextAlign.center,
            ),
          );
        }

        final tree = _lastTree;
        if (tree == null) {
          return Center(
            child: Text(
              t.assessmentsListEmpty,
              style: AppTextStyles.body,
              textAlign: TextAlign.center,
            ),
          );
        }

        return AnimatedSwitcher(
          duration: const Duration(milliseconds: 220),
          switchInCurve: Curves.easeOut,
          switchOutCurve: Curves.easeIn,
          layoutBuilder: (currentChild, previousChildren) {
            return Stack(
              alignment: Alignment.topCenter,
              children: [...previousChildren, ?currentChild],
            );
          },
          child: SingleChildScrollView(
            // La key cambia con la direccion de orden para que AnimatedSwitcher detecte el
            // cambio y aplique el fundido entre el arbol anterior y el nuevo.
            key: ValueKey<bool>(widget.ascending),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _AssessmentCard(
                  assessment: tree.initial,
                  patient: widget.patient,
                ),
                if (tree.reassessments.isNotEmpty)
                  _ReassessmentsBranch(
                    patient: widget.patient,
                    reassessments: tree.reassessments,
                  ),
              ],
            ),
          ),
        );
      },
    );
  }
}

// Rama visual que agrupa las reevaluaciones de una evaluacion inicial. Dibuja una linea
// vertical a la izquierda y una linea horizontal corta por cada reevaluacion para conectar
// la rama con su tarjeta, de forma que el vinculo padre-hijo quede claro a simple vista.
class _ReassessmentsBranch extends StatelessWidget {
  final PatientModel patient;
  final List<AssessmentModel> reassessments;

  const _ReassessmentsBranch({
    required this.patient,
    required this.reassessments,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: AppSpacing.lg),
      child: Stack(
        children: [
          // Linea vertical de la rama. Se dibuja detras de las tarjetas con un pequeno
          // margen inferior para no sobresalir por debajo de la ultima reevaluacion.
          Positioned(
            left: 0,
            top: 0,
            bottom: AppSpacing.lg,
            width: 2,
            child: ColoredBox(
              color: Theme.of(context).colorScheme.outlineVariant,
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (final reassessment in reassessments)
                Padding(
                  padding: const EdgeInsets.only(top: AppSpacing.sm),
                  child: _ReassessmentBranchEntry(
                    patient: patient,
                    assessment: reassessment,
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

// Fila individual de una reevaluacion dentro de la rama. Dibuja la linea horizontal corta
// que conecta la linea vertical de la rama con la tarjeta de la reevaluacion.
class _ReassessmentBranchEntry extends StatelessWidget {
  final PatientModel patient;
  final AssessmentModel assessment;

  const _ReassessmentBranchEntry({
    required this.patient,
    required this.assessment,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned(
          left: 0,
          top: 36,
          width: AppSpacing.lg,
          height: 2,
          child: ColoredBox(
            color: Theme.of(context).colorScheme.outlineVariant,
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(left: AppSpacing.lg),
          child: _AssessmentCard(assessment: assessment, patient: patient),
        ),
      ],
    );
  }
}

// Tarjeta visual de una evaluacion individual dentro del arbol. Se adapta segun el estado:
// las evaluaciones en borrador se resaltan con un badge "BORRADOR" a la izquierda del titulo,
// un borde amarillo intenso y un fondo tenue para que el logopeda las distinga al instante
// sin confundirlas con las que ya estan cerradas.
class _AssessmentCard extends StatelessWidget {
  final AssessmentModel assessment;
  final PatientModel patient;

  const _AssessmentCard({required this.assessment, required this.patient});

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final isDraft = assessment.status == AssessmentStatus.draft;

    final cardDecoration = isDraft
        ? BoxDecoration(
            color: Colors.amber.withValues(alpha: 0.12),
            border: Border.all(color: Colors.amber.shade700, width: 2),
            borderRadius: BorderRadius.circular(12),
          )
        : BoxDecoration(
            color: Theme.of(context).colorScheme.surface,
            border: Border.all(
              color: Theme.of(context).colorScheme.outlineVariant,
              width: 0.5,
            ),
            borderRadius: BorderRadius.circular(12),
          );

    return Container(
      decoration: cardDecoration,
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(t, isDraft),
          const SizedBox(height: AppSpacing.xs),
          Text(
            _statusLabel(t),
            style: AppTextStyles.body.copyWith(fontSize: 14),
          ),
          const SizedBox(height: AppSpacing.sm),
          _buildActions(context, t),
        ],
      ),
    );
  }

  // Construye la cabecera de la tarjeta con el badge opcional "BORRADOR" a la izquierda del
  // titulo (solo si la evaluacion sigue en borrador) y la fecha en la esquina superior derecha
  // para mantener la coherencia visual entre tarjetas en borrador y tarjetas cerradas.
  Widget _buildHeader(AppLocalizations t, bool isDraft) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        if (isDraft) ...[
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
            decoration: BoxDecoration(
              color: Colors.amber.shade200,
              borderRadius: BorderRadius.circular(4),
            ),
            child: Text(
              t.assessmentCardDraftBadge,
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: Colors.amber.shade900,
                letterSpacing: 0.8,
              ),
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
        ],
        Expanded(child: Text(_typeLabel(t), style: AppTextStyles.title)),
        const SizedBox(width: AppSpacing.sm),
        Text(_formatDate(assessment.createdAt), style: AppTextStyles.label),
      ],
    );
  }

  // Construye las acciones disponibles segun el estado actual de la evaluacion.
  Widget _buildActions(BuildContext context, AppLocalizations t) {
    if (assessment.isEditable) {
      return Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          AppButton(
            label: t.assessmentCardContinue,
            onPressed: () => _openWizard(context),
            isExpanded: false,
          ),
          const SizedBox(width: AppSpacing.sm),
          AppButton(
            label: t.assessmentCardDiscard,
            onPressed: () => _confirmDiscard(context, t),
            isDestructive: true,
            isExpanded: false,
          ),
        ],
      );
    }

    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        AppButton(
          label: t.assessmentCardOpen,
          onPressed: () => _openWizard(context),
          isExpanded: false,
        ),
      ],
    );
  }

  // Devuelve el literal del tipo de evaluacion traducido.
  String _typeLabel(AppLocalizations t) {
    if (assessment.type == AssessmentType.reassessment) {
      final n = assessment.reassessmentNumber ?? 0;
      return t.assessmentTypeReassessmentWithNumber(n);
    }
    return t.assessmentTypeInitial;
  }

  // Devuelve el literal del estado de la evaluacion traducido.
  String _statusLabel(AppLocalizations t) {
    switch (assessment.status) {
      case AssessmentStatus.draft:
        return t.assessmentStatusDraft;
      case AssessmentStatus.inProgress:
        return t.assessmentStatusInProgress;
      case AssessmentStatus.closed:
        return t.assessmentStatusClosed;
      case AssessmentStatus.archived:
        return t.assessmentStatusArchived;
    }
  }

  // Formatea la hora y la fecha en formato HH:mm:ss · dd/MM/yyyy para la esquina superior
  // derecha de la tarjeta. La hora va primero porque es el dato que mas suele distinguir dos
  // evaluaciones creadas en la misma jornada; el punto medio separa visualmente ambas piezas
  // sin añadir peso. Incluir hora exacta refuerza la trazabilidad clinica del registro.
  String _formatDate(DateTime date) {
    final d = date.day.toString().padLeft(2, '0');
    final m = date.month.toString().padLeft(2, '0');
    final y = date.year.toString();
    final hh = date.hour.toString().padLeft(2, '0');
    final mm = date.minute.toString().padLeft(2, '0');
    final ss = date.second.toString().padLeft(2, '0');
    return '$hh:$mm:$ss · $d/$m/$y';
  }

  // Abre el wizard de edicion de la evaluacion seleccionada.
  void _openWizard(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) =>
            AssessmentWizardPage(patient: patient, assessment: assessment),
      ),
    );
  }

  // Pide confirmacion antes de borrar un borrador y elimina la evaluacion si el usuario
  // confirma. El repositorio garantiza que solo puede borrarse si sigue en estado draft.
  Future<void> _confirmDiscard(BuildContext context, AppLocalizations t) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(t.assessmentDiscardConfirmTitle),
          content: Text(t.assessmentDiscardConfirmMessage),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: Text(t.assessmentDiscardConfirmCancel),
            ),
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, true),
              child: Text(t.assessmentDiscardConfirmAccept),
            ),
          ],
        );
      },
    );

    if (confirmed != true) return;

    try {
      await AssessmentFirestoreRepository.instance.deleteDraft(
        patientId: patient.id,
        assessmentId: assessment.id,
      );
    } catch (_) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(t.assessmentDiscardError)));
    }
  }
}
