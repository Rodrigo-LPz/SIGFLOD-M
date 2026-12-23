import 'package:flutter/material.dart';

import '../../../../config/theme/app_spacing.dart';
import '../../../../config/theme/app_text_styles.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../shared/widgets/app_button.dart';
import '../../../patients/domain/models/patient_model.dart';
import '../../domain/models/assessment_enums.dart';
import '../../domain/models/assessment_model.dart';
import 'blocks/administrative_block_page.dart';
import 'blocks/anamnesis_block_page.dart';
import 'blocks/applied_tests_block_page.dart';
import 'blocks/diagnostic_plan_block_page.dart';
import 'blocks/explored_areas_block_page.dart';

// Enumeracion de los 5 bloques que componen el wizard de evaluacion diagnostica. El orden
// de la enumeracion es el orden canonico de navegacion y de aparicion en el stepper.
enum AssessmentBlock {
  administrative,
  anamnesis,
  exploredAreas,
  appliedTests,
  diagnosticPlan,
}

// Shell del wizard de evaluacion diagnostica. Agrupa los 5 bloques en un PageView controlado
// por un stepper horizontal clickable y unos botones Anterior/Siguiente/Cerrar en la parte
// inferior. No persiste cambios por si mismo: cada bloque sera responsable de su propia
// logica y de delegar el auto-guardado en el Sprint 2.
class AssessmentWizardPage extends StatefulWidget {
  final PatientModel patient;
  final AssessmentModel assessment;

  const AssessmentWizardPage({
    super.key,
    required this.patient,
    required this.assessment,
  });

  @override
  State<AssessmentWizardPage> createState() => _AssessmentWizardPageState();
}

class _AssessmentWizardPageState extends State<AssessmentWizardPage> {
  final PageController _pageController = PageController();
  int _currentIndex = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final blocks = AssessmentBlock.values;

    return Scaffold(
      appBar: AppBar(title: Text(_wizardTitle(t))),
      body: SafeArea(
        child: Column(
          children: [
            _WizardStepper(
              blocks: blocks,
              currentIndex: _currentIndex,
              onStepTap: _goToIndex,
            ),
            const Divider(height: 1),
            Expanded(
              child: PageView(
                controller: _pageController,
                onPageChanged: (index) => setState(() => _currentIndex = index),
                children: [for (final block in blocks) _buildBlockPage(block)],
              ),
            ),
            const Divider(height: 1),
            _WizardFooter(
              currentIndex: _currentIndex,
              totalCount: blocks.length,
              onPrevious: _currentIndex > 0 ? _goToPrevious : null,
              onNext: _currentIndex < blocks.length - 1 ? _goToNext : null,
              onClose: _closeWizard,
            ),
          ],
        ),
      ),
    );
  }

  // Construye el titulo del AppBar segun el tipo de evaluacion (inicial o reevaluacion).
  String _wizardTitle(AppLocalizations t) {
    if (widget.assessment.type == AssessmentType.reassessment) {
      final n = widget.assessment.reassessmentNumber ?? 0;
      return t.assessmentTypeReassessmentWithNumber(n);
    }
    return t.assessmentTypeInitial;
  }

  // Devuelve la pagina correspondiente al bloque. Cada bloque es independiente y se desarrollara
  // en los Sprints 2 y 3; por ahora todas son placeholders.
  Widget _buildBlockPage(AssessmentBlock block) {
    switch (block) {
      case AssessmentBlock.administrative:
        return AdministrativeBlockPage(
          patient: widget.patient,
          assessment: widget.assessment,
        );
      case AssessmentBlock.anamnesis:
        return AnamnesisBlockPage(
          patient: widget.patient,
          assessment: widget.assessment,
        );
      case AssessmentBlock.exploredAreas:
        return ExploredAreasBlockPage(
          patient: widget.patient,
          assessment: widget.assessment,
        );
      case AssessmentBlock.appliedTests:
        return AppliedTestsBlockPage(
          patient: widget.patient,
          assessment: widget.assessment,
        );
      case AssessmentBlock.diagnosticPlan:
        return DiagnosticPlanBlockPage(
          patient: widget.patient,
          assessment: widget.assessment,
        );
    }
  }

  // Salta directamente a un bloque del stepper sin pasar por los intermedios.
  void _goToIndex(int index) {
    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 280),
      curve: Curves.easeInOut,
    );
  }

  // Avanza al siguiente bloque con animacion.
  void _goToNext() => _goToIndex(_currentIndex + 1);

  // Retrocede al bloque anterior con animacion.
  void _goToPrevious() => _goToIndex(_currentIndex - 1);

  // Cierra el wizard. En el Sprint 2 se comprobara si hay cambios sin guardar antes de cerrar.
  void _closeWizard() => Navigator.pop(context);
}

// Stepper horizontal que muestra los 5 bloques como circulos numerados con su etiqueta
// debajo. Permite saltar a cualquier bloque sin orden impuesto, para que el logopeda trabaje
// en el orden que prefiera segun el caso clinico.
class _WizardStepper extends StatelessWidget {
  final List<AssessmentBlock> blocks;
  final int currentIndex;
  final ValueChanged<int> onStepTap;

  const _WizardStepper({
    required this.blocks,
    required this.currentIndex,
    required this.onStepTap,
  });

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.sm,
      ),
      child: Row(
        children: [
          for (int i = 0; i < blocks.length; i++) ...[
            Expanded(
              child: _StepperItem(
                index: i,
                label: _blockLabel(t, blocks[i]),
                isActive: i == currentIndex,
                isPast: i < currentIndex,
                onTap: () => onStepTap(i),
              ),
            ),
            if (i < blocks.length - 1)
              Container(
                width: 16,
                height: 2,
                color: Theme.of(context).colorScheme.outlineVariant,
              ),
          ],
        ],
      ),
    );
  }

  // Devuelve el literal traducido corto de cada bloque, usado como etiqueta del stepper.
  String _blockLabel(AppLocalizations t, AssessmentBlock block) {
    switch (block) {
      case AssessmentBlock.administrative:
        return t.assessmentBlockAdministrative;
      case AssessmentBlock.anamnesis:
        return t.assessmentBlockAnamnesis;
      case AssessmentBlock.exploredAreas:
        return t.assessmentBlockExploredAreas;
      case AssessmentBlock.appliedTests:
        return t.assessmentBlockAppliedTests;
      case AssessmentBlock.diagnosticPlan:
        return t.assessmentBlockDiagnosticPlan;
    }
  }
}

// Elemento individual del stepper: un circulo con el numero del bloque y su etiqueta
// debajo. El color y relleno del circulo cambian segun si es el bloque activo, uno ya
// visitado o uno pendiente.
class _StepperItem extends StatelessWidget {
  final int index;
  final String label;
  final bool isActive;
  final bool isPast;
  final VoidCallback onTap;

  const _StepperItem({
    required this.index,
    required this.label,
    required this.isActive,
    required this.isPast,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final circleColor = isActive
        ? colorScheme.primary
        : (isPast
              ? colorScheme.primary.withValues(alpha: 0.6)
              : colorScheme.surface);
    final borderColor = isActive || isPast
        ? colorScheme.primary
        : colorScheme.outlineVariant;
    final numberColor = isActive || isPast
        ? Colors.white
        : colorScheme.onSurfaceVariant;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: circleColor,
                shape: BoxShape.circle,
                border: Border.all(color: borderColor, width: 2),
              ),
              alignment: Alignment.center,
              child: Text(
                '${index + 1}',
                style: TextStyle(
                  color: numberColor,
                  fontWeight: FontWeight.w700,
                  fontSize: 14,
                ),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: AppTextStyles.label.copyWith(
                fontWeight: isActive ? FontWeight.w700 : FontWeight.w400,
              ),
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}

// Barra inferior del wizard con los botones Anterior, Siguiente y Cerrar. Los dos primeros
// se deshabilitan automaticamente en los extremos del wizard. Cerrar siempre esta disponible.
class _WizardFooter extends StatelessWidget {
  final int currentIndex;
  final int totalCount;
  final VoidCallback? onPrevious;
  final VoidCallback? onNext;
  final VoidCallback onClose;

  const _WizardFooter({
    required this.currentIndex,
    required this.totalCount,
    required this.onPrevious,
    required this.onNext,
    required this.onClose,
  });

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;

    return Padding(
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Row(
        children: [
          AppButton(
            label: t.assessmentWizardClose,
            onPressed: onClose,
            isExpanded: false,
          ),
          const Spacer(),
          Text(
            t.assessmentWizardStepProgress(currentIndex + 1, totalCount),
            style: AppTextStyles.label,
          ),
          const SizedBox(width: AppSpacing.md),
          AppButton(
            label: t.assessmentWizardPrevious,
            onPressed: onPrevious,
            isExpanded: false,
          ),
          const SizedBox(width: AppSpacing.sm),
          AppButton(
            label: t.assessmentWizardNext,
            onPressed: onNext,
            isExpanded: false,
          ),
        ],
      ),
    );
  }
}
