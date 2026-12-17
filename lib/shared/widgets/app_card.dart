import 'package:flutter/material.dart';
import '../../config/theme/app_colors.dart';

// 🧱 Card reutilizable de la app
class AppCard extends StatelessWidget {
  final Widget child;
  final EdgeInsets padding;
  final EdgeInsets margin;

  // Color del borde opcional de la tarjeta. Pensado para marcar visualmente la
  // tarjeta como invalida al mostrar errores inline (por ejemplo, seleccion de
  // fecha o de paciente sin informar al pulsar Guardar). Cuando es null la
  // tarjeta se pinta sin borde, con su aspecto habitual.
  final Color? borderColor;

  const AppCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(16),
    this.margin = const EdgeInsets.symmetric(vertical: 8),
    this.borderColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: margin,
      padding: padding,

      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(14),

        // Borde opcional de error, con grosor suficiente para ser legible sin
        // dominar la tarjeta. Solo se dibuja cuando el llamador aporta un color.
        border: borderColor != null
            ? Border.all(color: borderColor!, width: 2)
            : null,

        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),

      child: child,
    );
  }
}
