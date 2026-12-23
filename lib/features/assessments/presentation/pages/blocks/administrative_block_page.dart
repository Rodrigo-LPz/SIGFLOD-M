import 'package:flutter/material.dart';

import '../../../../../l10n/app_localizations.dart';
import '../../../../patients/domain/models/patient_model.dart';
import '../../../domain/models/assessment_model.dart';
import 'block_placeholder.dart';

// Bloque 1 del wizard de evaluacion diagnostica: datos administrativos (motivo de consulta,
// profesional derivante, entorno, etc.). Placeholder hasta que se implemente en el Sprint 2.
class AdministrativeBlockPage extends StatelessWidget {
  final PatientModel patient;
  final AssessmentModel assessment;

  const AdministrativeBlockPage({
    super.key,
    required this.patient,
    required this.assessment,
  });

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    return BlockPlaceholder(blockName: t.assessmentBlockAdministrative);
  }
}
