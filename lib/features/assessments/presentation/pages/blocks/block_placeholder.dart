import 'package:flutter/material.dart';

import '../../../../../config/theme/app_spacing.dart';
import '../../../../../config/theme/app_text_styles.dart';
import '../../../../../l10n/app_localizations.dart';

// Widget compartido por los 5 bloques del wizard mientras siguen sin contenido real. Centra
// un icono grande, el nombre del bloque y el aviso de pendiente. Al desarrollarse cada bloque
// en los Sprints 2 y 3, cada pagina reemplazara el uso de este placeholder por su UI real.
class BlockPlaceholder extends StatelessWidget {
  final String blockName;

  const BlockPlaceholder({super.key, required this.blockName});

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final colorScheme = Theme.of(context).colorScheme;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.construction_rounded,
              size: 72,
              color: colorScheme.onSurfaceVariant,
            ),
            const SizedBox(height: AppSpacing.md),
            Text(
              blockName,
              style: AppTextStyles.headline,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(
              t.assessmentWizardBlockPlaceholder,
              style: AppTextStyles.bodySecondary,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
