import 'package:flutter/material.dart';

import '../../config/theme/app_spacing.dart';
import '../../features/assessments/domain/models/assessment_enums.dart';
import '../../l10n/app_localizations.dart';

// Selector horizontal de severidad clinica usado en las areas exploradas y en la severidad
// global de la evaluacion. Muestra todos los valores de AssessmentSeverity como chips
// coloreados segun un codigo semaforico, mas un chip inicial "Sin especificar" que devuelve
// null. El chip seleccionado se rellena con su color; los demas quedan con borde gris.
class SeveritySelector extends StatelessWidget {
  final AssessmentSeverity? value;
  final ValueChanged<AssessmentSeverity?> onChanged;

  const SeveritySelector({
    super.key,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;

    return Wrap(
      spacing: AppSpacing.sm,
      runSpacing: AppSpacing.xs,
      children: [
        _SeverityChip(
          label: t.severitySelectorUnspecified,
          color: Theme.of(context).colorScheme.outline,
          selected: value == null,
          onTap: () => onChanged(null),
        ),
        for (final severity in AssessmentSeverity.values)
          _SeverityChip(
            label: _severityLabel(t, severity),
            color: _severityColor(severity),
            selected: value == severity,
            onTap: () => onChanged(severity),
          ),
      ],
    );
  }

  // Devuelve el literal traducido de cada nivel de severidad.
  String _severityLabel(AppLocalizations t, AssessmentSeverity severity) {
    switch (severity) {
      case AssessmentSeverity.normal:
        return t.severityNormal;
      case AssessmentSeverity.mild:
        return t.severityMild;
      case AssessmentSeverity.moderate:
        return t.severityModerate;
      case AssessmentSeverity.severe:
        return t.severitySevere;
      case AssessmentSeverity.profound:
        return t.severityProfound;
    }
  }

  // Devuelve el color semaforico asociado a cada nivel. La misma escala debe usarse en
  // dashboards y tarjetas para reforzar la lectura visual.
  Color _severityColor(AssessmentSeverity severity) {
    switch (severity) {
      case AssessmentSeverity.normal:
        return Colors.green.shade600;
      case AssessmentSeverity.mild:
        return Colors.amber.shade700;
      case AssessmentSeverity.moderate:
        return Colors.orange.shade700;
      case AssessmentSeverity.severe:
        return Colors.red.shade600;
      case AssessmentSeverity.profound:
        return Colors.red.shade900;
    }
  }
}

// Chip individual del selector. Encapsula el estilo seleccionado/no seleccionado y el gesto
// para que el selector principal quede centrado en la logica de mapeo.
class _SeverityChip extends StatelessWidget {
  final String label;
  final Color color;
  final bool selected;
  final VoidCallback onTap;

  const _SeverityChip({
    required this.label,
    required this.color,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final onColor = selected ? Colors.white : color;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(999),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: selected ? color : Colors.transparent,
          border: Border.all(color: color, width: selected ? 0 : 1.5),
          borderRadius: BorderRadius.circular(999),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: onColor,
          ),
        ),
      ),
    );
  }
}
