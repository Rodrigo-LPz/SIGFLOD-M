import 'package:flutter/material.dart';

import '../../../../../l10n/app_localizations.dart';
import '../../../../patients/domain/models/patient_model.dart';
import '../../../domain/models/assessment_model.dart';
import 'block_placeholder.dart';

// Bloque 5 del wizard de evaluacion diagnostica: impresion clinica, orientacion diagnostica,
// objetivos de intervencion y derivaciones interdisciplinares. Placeholder hasta que se
// implemente en el Sprint 3.
class DiagnosticPlanBlockPage extends StatelessWidget {
  final PatientModel patient;
  final AssessmentModel assessment;

  const DiagnosticPlanBlockPage({
    super.key,
    required this.patient,
    required this.assessment,
  });

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    return BlockPlaceholder(blockName: t.assessmentBlockDiagnosticPlan);
  }
}
