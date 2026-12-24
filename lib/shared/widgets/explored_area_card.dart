import 'package:flutter/material.dart';

import '../../config/theme/app_spacing.dart';
import '../../config/theme/app_text_styles.dart';
import '../../features/assessments/domain/models/assessment_enums.dart';
import '../../features/assessments/domain/models/explored_area_enums.dart';
import '../../l10n/app_localizations.dart';

// Tarjeta visual de una de las 8 areas exploradas de la evaluacion, pensada para ir dentro de
// un grid responsive. Muestra icono del area, nombre, estado activo o no evaluado, y un chip
// con la severidad asignada cuando corresponde. Al pulsarla dispara onTap para que el padre
// decida si abre un detalle o un dialogo.
class ExploredAreaCard extends StatelessWidget {
  final ExploredAreaKind kind;
  final bool enabled;
  final AssessmentSeverity? severity;
  final VoidCallback onTap;

  const ExploredAreaCard({
    super.key,
    required this.kind,
    required this.enabled,
    required this.severity,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final colorScheme = Theme.of(context).colorScheme;

    final backgroundColor = enabled
        ? colorScheme.surface
        : colorScheme.surfaceContainerHighest;
    final borderColor = enabled
        ? colorScheme.primary.withValues(alpha: 0.45)
        : colorScheme.outlineVariant;
    final titleColor = enabled
        ? colorScheme.onSurface
        : colorScheme.onSurfaceVariant;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.md),
        decoration: BoxDecoration(
          color: backgroundColor,
          border: Border.all(color: borderColor, width: enabled ? 1.5 : 0.5),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Icon(
                  _areaIcon(kind),
                  color: enabled
                      ? colorScheme.primary
                      : colorScheme.onSurfaceVariant,
                  size: 24,
                ),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: Text(
                    _areaLabel(t, kind),
                    style: AppTextStyles.body.copyWith(
                      fontWeight: FontWeight.w600,
                      color: titleColor,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.sm),
            Row(
              children: [
                _StatusPill(
                  label: enabled
                      ? t.exploredAreaStatusActive
                      : t.exploredAreaStatusNotAssessed,
                  color: enabled ? Colors.blue.shade700 : Colors.grey.shade600,
                ),
                if (enabled && severity != null) ...[
                  const SizedBox(width: AppSpacing.xs),
                  _SeverityPill(severity: severity!),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }

  // Devuelve el icono Material representativo de cada area. Elegidos por reconocimiento
  // inmediato en el contexto clinico.
  IconData _areaIcon(ExploredAreaKind kind) {
    switch (kind) {
      case ExploredAreaKind.speech:
        return Icons.record_voice_over_rounded;
      case ExploredAreaKind.languageComprehension:
        return Icons.hearing_rounded;
      case ExploredAreaKind.languageExpression:
        return Icons.chat_bubble_outline_rounded;
      case ExploredAreaKind.readingWriting:
        return Icons.menu_book_rounded;
      case ExploredAreaKind.voice:
        return Icons.mic_rounded;
      case ExploredAreaKind.swallowing:
        return Icons.restaurant_rounded;
      case ExploredAreaKind.hearing:
        return Icons.headphones_rounded;
      case ExploredAreaKind.pragmatics:
        return Icons.forum_rounded;
    }
  }

  // Devuelve el literal traducido del nombre de cada area.
  String _areaLabel(AppLocalizations t, ExploredAreaKind kind) {
    switch (kind) {
      case ExploredAreaKind.speech:
        return t.exploredAreaSpeech;
      case ExploredAreaKind.languageComprehension:
        return t.exploredAreaLanguageComprehension;
      case ExploredAreaKind.languageExpression:
        return t.exploredAreaLanguageExpression;
      case ExploredAreaKind.readingWriting:
        return t.exploredAreaReadingWriting;
      case ExploredAreaKind.voice:
        return t.exploredAreaVoice;
      case ExploredAreaKind.swallowing:
        return t.exploredAreaSwallowing;
      case ExploredAreaKind.hearing:
        return t.exploredAreaHearing;
      case ExploredAreaKind.pragmatics:
        return t.exploredAreaPragmatics;
    }
  }
}

// Pildora compacta para mostrar el estado activo o no evaluado del area. Reutilizable fuera
// de la tarjeta si otro listado lo necesita.
class _StatusPill extends StatelessWidget {
  final String label;
  final Color color;

  const _StatusPill({required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w700,
          color: color,
          letterSpacing: 0.4,
        ),
      ),
    );
  }
}

// Pildora compacta con la severidad del area usando el mismo mapeo de colores semaforico del
// SeveritySelector, para mantener coherencia visual entre selector y tarjeta.
class _SeverityPill extends StatelessWidget {
  final AssessmentSeverity severity;

  const _SeverityPill({required this.severity});

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final color = _severityColor(severity);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        _severityLabel(t, severity),
        style: const TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w700,
          color: Colors.white,
          letterSpacing: 0.4,
        ),
      ),
    );
  }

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
