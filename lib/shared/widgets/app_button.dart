import 'package:flutter/material.dart';
import '../../config/theme/app_text_styles.dart';

// Tamanos visuales disponibles para el AppButton. La variante large aporta
// mas padding vertical, texto mayor y mas peso para resaltar los botones
// clave de pantallas con pocas acciones principales (por ejemplo, la ficha
// del paciente), sin alterar el aspecto habitual del resto de la aplicacion.
enum AppButtonSize { regular, large }

// Botón reutilizable y configurable de la aplicación.
class AppButton extends StatelessWidget {
  // Texto que se muestra dentro del botón.
  final String label;

  // Callback que se ejecuta al pulsar el botón.
  final VoidCallback? onPressed;

  // Indica si el botón debe mostrar un spinner de carga en lugar del texto.
  final bool isLoading;

  // Indica si el botón ocupa todo el ancho disponible o solo el contenido.
  final bool isExpanded;

  // Indica si el botón representa una acción destructiva e irreversible.
  final bool isDestructive;

  // Tamano visual del boton. regular es el aspecto estandar historico de la
  // aplicacion; large aumenta padding, tipografia y peso para pantallas con
  // pocos botones principales donde conviene resaltar las acciones.
  final AppButtonSize size;

  const AppButton({
    super.key,
    required this.label,
    this.onPressed,
    this.isLoading = false,
    this.isExpanded = true,
    this.isDestructive = false,
    this.size = AppButtonSize.regular,
  });

  @override
  Widget build(BuildContext context) {
    final isLarge = size == AppButtonSize.large;

    // Determina el estilo del botón según su naturaleza y tamano. El padding
    // adicional y el tamano minimo solo se aplican a la variante large; en
    // regular el boton conserva su aspecto habitual para no alterar el resto
    // de pantallas que ya lo usan.
    final style = ElevatedButton.styleFrom(
      backgroundColor: isDestructive ? Colors.red : null,
      foregroundColor: isDestructive ? Colors.white : null,
      padding: isLarge
          ? const EdgeInsets.symmetric(vertical: 20, horizontal: 24)
          : null,
      minimumSize: isLarge ? const Size.fromHeight(56) : null,
    );

    final textStyle = isLarge
        ? AppTextStyles.body.copyWith(fontSize: 17, fontWeight: FontWeight.w600)
        : AppTextStyles.body;

    final button = ElevatedButton(
      onPressed: isLoading ? null : onPressed,
      style: style,
      child: isLoading
          ? const SizedBox(
              height: 20,
              width: 20,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: Colors.white,
              ),
            )
          : Text(label, style: textStyle, textAlign: TextAlign.center),
    );

    // Devuelve el botón expandido a todo el ancho o con tamaño natural.
    if (isExpanded) {
      return SizedBox(width: double.infinity, child: button);
    }

    return button;
  }
}
