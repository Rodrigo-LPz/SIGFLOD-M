import 'package:flutter/material.dart';

import '../../config/theme/app_spacing.dart';
import '../../l10n/app_localizations.dart';

// Enumeracion de los estados posibles del indicador de guardado, usados por el servicio de
// auto-guardado del wizard de evaluaciones. El estado idle no muestra nada en pantalla.
enum SaveStatus { idle, saving, saved, error }

// Pildora compacta que muestra el estado actual del auto-guardado: "Guardando...", "Guardado"
// o "Error al guardar". No gestiona estado propio; el servicio de auto-guardado lo controla
// desde fuera. En el estado error, si se le pasa onRetry, muestra ademas un pequeno boton de
// reintento para que el usuario pueda forzar un nuevo intento sin esperar al debounce.
class SaveStatusIndicator extends StatelessWidget {
  final SaveStatus status;
  final VoidCallback? onRetry;

  const SaveStatusIndicator({super.key, required this.status, this.onRetry});

  @override
  Widget build(BuildContext context) {
    if (status == SaveStatus.idle) {
      return const SizedBox.shrink();
    }

    final t = AppLocalizations.of(context)!;
    final visual = _resolveVisual(context, t);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: visual.backgroundColor,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          visual.leading,
          const SizedBox(width: 6),
          Text(
            visual.label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: visual.foregroundColor,
            ),
          ),
          if (status == SaveStatus.error && onRetry != null) ...[
            const SizedBox(width: AppSpacing.xs),
            InkWell(
              onTap: onRetry,
              borderRadius: BorderRadius.circular(999),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                child: Text(
                  t.saveStatusRetry,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: visual.foregroundColor,
                    decoration: TextDecoration.underline,
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  // Resuelve la parte visual (icono, colores y literal) segun el estado actual, para que el
  // build principal quede limpio y centrado en el layout.
  _IndicatorVisual _resolveVisual(BuildContext context, AppLocalizations t) {
    switch (status) {
      case SaveStatus.saving:
        return _IndicatorVisual(
          label: t.saveStatusSaving,
          backgroundColor: Colors.blue.shade50,
          foregroundColor: Colors.blue.shade800,
          leading: SizedBox(
            width: 12,
            height: 12,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              color: Colors.blue.shade800,
            ),
          ),
        );
      case SaveStatus.saved:
        return _IndicatorVisual(
          label: t.saveStatusSaved,
          backgroundColor: Colors.green.shade50,
          foregroundColor: Colors.green.shade800,
          leading: Icon(
            Icons.check_circle_rounded,
            size: 14,
            color: Colors.green.shade800,
          ),
        );
      case SaveStatus.error:
        return _IndicatorVisual(
          label: t.saveStatusError,
          backgroundColor: Colors.red.shade50,
          foregroundColor: Colors.red.shade800,
          leading: Icon(
            Icons.error_rounded,
            size: 14,
            color: Colors.red.shade800,
          ),
        );
      case SaveStatus.idle:
        return _IndicatorVisual(
          label: '',
          backgroundColor: Colors.transparent,
          foregroundColor: Colors.transparent,
          leading: const SizedBox.shrink(),
        );
    }
  }
}

// Agrupacion de los parametros visuales de un estado del indicador, calculados una sola vez
// para que el build principal no mezcle logica de color con layout.
class _IndicatorVisual {
  final String label;
  final Color backgroundColor;
  final Color foregroundColor;
  final Widget leading;

  const _IndicatorVisual({
    required this.label,
    required this.backgroundColor,
    required this.foregroundColor,
    required this.leading,
  });
}
