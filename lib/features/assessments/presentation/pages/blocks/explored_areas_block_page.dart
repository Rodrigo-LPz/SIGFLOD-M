import 'package:flutter/material.dart';

import '../../../../../l10n/app_localizations.dart';
import '../../../../patients/domain/models/patient_model.dart';
import '../../../domain/models/assessment_model.dart';
import 'block_placeholder.dart';

// Bloque 3 del wizard de evaluacion diagnostica: 8 areas exploradas activables (habla, lenguaje
// comprensivo, lenguaje expresivo, lectoescritura, voz, deglucion, audicion, pragmatica).
// Placeholder hasta que se implemente en el Sprint 2.
class ExploredAreasBlockPage extends StatelessWidget {
  final PatientModel patient;
  final AssessmentModel assessment;

  const ExploredAreasBlockPage({
    super.key,
    required this.patient,
    required this.assessment,
  });

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    return BlockPlaceholder(blockName: t.assessmentBlockExploredAreas);
  }
}
