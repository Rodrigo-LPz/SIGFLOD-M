import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../config/theme/app_text_styles.dart';

// Campo de texto reutilizable y configurable de la aplicacion.
class AppTextField extends StatefulWidget {
  // Texto descriptivo que aparece como nombre del campo.
  final String label;

  // Texto de ayuda mostrado en gris dentro del input cuando esta vacio.
  final String? hint;

  // Controlador opcional para gestionar el contenido del campo externamente.
  final TextEditingController? controller;

  // Oculta los caracteres tecleados, util para contrasenas.
  final bool obscureText;

  // Tipo de teclado virtual que se mostrara en dispositivos moviles.
  final TextInputType keyboardType;

  // Numero maximo de lineas que ocupa el campo en pantalla. Si es null, el
  // campo crece indefinidamente segun el usuario escribe.
  final int? maxLines;

  // Numero minimo de lineas que ocupa el campo en pantalla desde el principio,
  // antes de empezar a crecer. Solo se aplica junto a un maxLines distinto de 1.
  final int? minLines;

  // Callback que se ejecuta cada vez que el usuario modifica el texto.
  final ValueChanged<String>? onChanged;

  // Lista de formateadores que restringen la entrada del usuario.
  final List<TextInputFormatter>? inputFormatters;

  // Mensaje de error mostrado en rojo debajo del campo.
  final String? errorText;

  // Numero maximo de caracteres aceptados por el campo.
  final int? maxLength;

  // Widget opcional que se muestra incrustado a la izquierda del texto.
  final Widget? prefixIcon;

  // Texto opcional mostrado dentro del campo como prefijo plano.
  final String? prefixText;

  // Widget opcional que se muestra incrustado a la derecha del texto.
  final Widget? suffixIcon;

  const AppTextField({
    super.key,
    required this.label,
    this.hint,
    this.controller,
    this.obscureText = false,
    this.keyboardType = TextInputType.text,
    this.maxLines = 1,
    this.minLines,
    this.onChanged,
    this.inputFormatters,
    this.errorText,
    this.maxLength,
    this.prefixIcon,
    this.prefixText,
    this.suffixIcon,
  });

  @override
  State<AppTextField> createState() => _AppTextFieldState();
}

class _AppTextFieldState extends State<AppTextField> {
  // Controlador de deshacer/rehacer propio del campo, para que atajos como
  // Ctrl+Z y Ctrl+Y funcionen incluso en los campos multilinea, donde la
  // integracion por defecto con el menu de contexto no siempre se activa.
  late final UndoHistoryController _undoController;

  @override
  void initState() {
    super.initState();
    _undoController = UndoHistoryController();
  }

  @override
  void dispose() {
    _undoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final hasError = widget.errorText != null;

    // Un campo es "multilinea" cuando maxLines es null (crece sin tope) o
    // cuando es un entero mayor que 1. En ese caso se habilita el teclado
    // multilinea y la accion Enter pasa a insertar salto de linea.
    final isMultiline = widget.maxLines == null || widget.maxLines! > 1;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.label,
          style: hasError
              ? AppTextStyles.label.copyWith(
                  color: Theme.of(context).colorScheme.error,
                )
              : AppTextStyles.label,
        ),

        const SizedBox(height: 6),

        TextField(
          controller: widget.controller,
          maxLines: widget.maxLines,
          minLines: widget.minLines,
          obscureText: widget.obscureText,
          keyboardType: isMultiline
              ? TextInputType.multiline
              : widget.keyboardType,
          textInputAction: isMultiline ? TextInputAction.newline : null,
          onChanged: widget.onChanged,
          inputFormatters: widget.inputFormatters,
          maxLength: widget.maxLength,
          undoController: _undoController,
          decoration: InputDecoration(
            hintText: widget.hint,
            errorText: widget.errorText,
            prefixIcon: widget.prefixIcon,
            // Permite que el widget del prefixIcon ocupe solo el ancho y alto
            // que necesita realmente, en vez de forzar el tamano minimo por
            // defecto de 48x48 que aplica Material. Asi el prefijo queda
            // centrado verticalmente respecto a la linea de texto del campo
            // y no respecto a un slot mayor que lo desplazaria hacia arriba.
            prefixIconConstraints: widget.prefixIcon != null
                ? const BoxConstraints(minWidth: 0, minHeight: 0)
                : null,
            prefixText: widget.prefixText,
            suffixIcon: widget.suffixIcon,
            // Alinea el label y el contador en la parte superior en los campos
            // multilinea para que el campo pueda crecer hacia abajo sin que el
            // contador se mueva de posicion con cada linea nueva.
            alignLabelWithHint: isMultiline,
            // Para los campos de una sola linea se deja el contentPadding por
            // defecto de Flutter, que produce un buen ritmo visual entre el
            // label, el texto tecleado y la linea inferior. Para los campos
            // multilinea (Diagnostico inicial, Observaciones), ese mismo
            // default deja el texto demasiado pegado al subrayado inferior,
            // asi que se aplica un pequeno padding inferior adicional para
            // que la distancia entre el texto y la linea coincida visualmente
            // con la que tienen los campos de una sola linea.
            contentPadding: isMultiline
                ? const EdgeInsets.only(bottom: 16)
                : null,
          ),
        ),
      ],
    );
  }
}
