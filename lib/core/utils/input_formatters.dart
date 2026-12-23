import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

// Centraliza los formateadores reutilizables que restringen la entrada del usuario.
class AppInputFormatters {
  AppInputFormatters._();

  static const String _latinLetters =
      r"a-zA-ZáéíóúÁÉÍÓÚàèìòùÀÈÌÒÙäëïöüÄËÏÖÜâêîôûÂÊÎÔÛãõÃÕñÑçÇßåÅøØæÆ"
      r"łŁąĄęĘćĆńŃśŚźŹżŻ"
      r"șȘțȚăĂîÎâÂ"
      r"čČďĎěĚšŠťŤžŽůŮőŐűŰ"
      r"ğĞşŞıİ";

  static final RegExp _letterOrDigitStart = RegExp("^[$_latinLetters 0-9]");

  static NotifyingFormatter nameFormatter({
    required BuildContext context,
    required String errorMessage,
    int? maxLength,
    String? maxLengthMessage,
    String? invalidStartMessage,
  }) {
    return NotifyingFormatter(
      pattern: RegExp("[$_latinLetters \\-']"),
      context: context,
      errorMessage: errorMessage,
      maxLength: maxLength,
      maxLengthMessage: maxLengthMessage,
      requireLetterOrDigitStart: true,
      invalidStartMessage: invalidStartMessage,
    );
  }

  static NotifyingFormatter templateNameFormatter({
    required BuildContext context,
    required String errorMessage,
    int? maxLength,
    String? maxLengthMessage,
    String? invalidStartMessage,
  }) {
    return NotifyingFormatter(
      pattern: RegExp("[$_latinLetters 0-9\\-_]"),
      context: context,
      errorMessage: errorMessage,
      maxLength: maxLength,
      maxLengthMessage: maxLengthMessage,
      requireLetterOrDigitStart: true,
      invalidStartMessage: invalidStartMessage,
    );
  }

  static NotifyingFormatter ageRangeFormatter({
    required BuildContext context,
    required String errorMessage,
    int? maxLength,
    String? maxLengthMessage,
  }) {
    return NotifyingFormatter(
      pattern: RegExp(r'[0-9 \-]'),
      context: context,
      errorMessage: errorMessage,
      maxLength: maxLength,
      maxLengthMessage: maxLengthMessage,
    );
  }

  static SpanishMobilePhoneFormatter phoneSpanishNumberFormatter({
    required BuildContext context,
    required String invalidCharMessage,
    required String invalidPrefixMessage,
    required String maxLengthMessage,
  }) {
    return SpanishMobilePhoneFormatter(
      context: context,
      invalidCharMessage: invalidCharMessage,
      invalidPrefixMessage: invalidPrefixMessage,
      maxLengthMessage: maxLengthMessage,
    );
  }

  static NotifyingFormatter freeTextFormatter({
    required BuildContext context,
    required String errorMessage,
    int? maxLength,
    String? maxLengthMessage,
    String? invalidStartMessage,
  }) {
    return NotifyingFormatter(
      pattern: RegExp("[$_latinLetters 0-9\\-\\.,']"),
      context: context,
      errorMessage: errorMessage,
      maxLength: maxLength,
      maxLengthMessage: maxLengthMessage,
      requireLetterOrDigitStart: true,
      invalidStartMessage: invalidStartMessage,
    );
  }

  static NotifyingFormatter clinicalTextFormatter({
    required BuildContext context,
    required String errorMessage,
    int? maxLength,
    String? maxLengthMessage,
    String? invalidStartMessage,
  }) {
    return NotifyingFormatter(
      pattern: RegExp("[$_latinLetters 0-9\\-\\.,:;()/\\n\"'¿?¡!]"),
      context: context,
      errorMessage: errorMessage,
      maxLength: maxLength,
      maxLengthMessage: maxLengthMessage,
      requireLetterOrDigitStart: true,
      invalidStartMessage: invalidStartMessage,
    );
  }

  static bool startsWithLetterOrDigit(String text) {
    if (text.isEmpty) return true;
    return _letterOrDigitStart.hasMatch(text);
  }
}

// Formatter que filtra caracteres no permitidos y avisa con un SnackBar al usuario.
//
// Gestiona tres tipos de recorte en orden de prioridad:
// 1. Caracter invalido por patron: se filtra y se avisa con errorMessage.
// 2. Primer caracter invalido (si se exige letra o numero inicial): se eliminan
//    todos los caracteres iniciales no validos y se avisa con invalidStartMessage.
// 3. Longitud maxima superada: se RECHAZA la edicion completa (no se trunca el
//    final silenciosamente, para no comerse caracteres del medio o del final
//    cuando el usuario esta insertando en el medio del texto) y se avisa con
//    maxLengthMessage.
class NotifyingFormatter extends TextInputFormatter {
  final RegExp pattern;
  final BuildContext context;
  final String errorMessage;

  final int? maxLength;
  final String? maxLengthMessage;

  final bool requireLetterOrDigitStart;
  final String? invalidStartMessage;

  static DateTime _lastShown = DateTime.fromMillisecondsSinceEpoch(0);

  NotifyingFormatter({
    required this.pattern,
    required this.context,
    required this.errorMessage,
    this.maxLength,
    this.maxLengthMessage,
    this.requireLetterOrDigitStart = false,
    this.invalidStartMessage,
  });

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    // Si el texto no cambia, se devuelve el valor nuevo tal cual sin pasar por
    // los filtros ni avisar al usuario. Esto cubre los casos en los que Flutter
    // llama a formatEditUpdate solo por cambios de seleccion o composicion; al
    // no haber edicion real, tampoco debemos registrar una entrada en el
    // historial de deshacer, porque de lo contrario Ctrl+Z tendria que
    // "deshacer" muchas acciones vacias antes de llegar a los cambios reales.
    if (newValue.text == oldValue.text) {
      return newValue;
    }

    // Si el usuario simplemente borro texto, se acepta tal cual tras los filtros.
    if (newValue.text.length <= oldValue.text.length) {
      return _applyPatternAndStartFilter(oldValue, newValue);
    }

    // Comprobacion de longitud maxima: diferencia entre dos casos para que la
    // experiencia sea la natural en cada situacion.
    //
    // 1. El usuario esta tecleando (anade 1 caracter a mano) y el campo esta
    //    lleno. En este caso se rechaza la edicion entera y se avisa con el
    //    SnackBar, para que no se le coman caracteres del medio o del final
    //    al escribir con el cursor dentro de un texto ya saturado.
    //
    // 2. El usuario esta pegando (anade varios caracteres a la vez) y el
    //    resultado se pasaria del limite. En este caso se admite solo los
    //    caracteres del pegado que quepan hasta llegar al maximo, respetando
    //    el texto que ya habia a izquierda y derecha del cursor. Asi no se
    //    comen caracteres del final del texto original cuando el usuario
    //    pega en medio de un contenido ya largo.
    if (maxLength != null && newValue.text.length > maxLength!) {
      final addedChars = newValue.text.length - oldValue.text.length;
      final isTyping = addedChars == 1;

      if (isTyping) {
        _notifyOnce(maxLengthMessage ?? errorMessage);
        return oldValue;
      }

      // Caso del pegado: se calcula cuanto espacio queda libre en el campo y
      // se trunca el fragmento pegado a ese tamano, preservando intacto el
      // texto que ya habia antes y despues del cursor en el valor anterior.
      final spaceLeft = maxLength! - oldValue.text.length;

      if (spaceLeft <= 0) {
        // El campo ya estaba lleno: no se puede insertar nada del pegado.
        _notifyOnce(maxLengthMessage ?? errorMessage);
        return oldValue;
      }

      // Reconstruye el pegado: lo que entra en el newValue por encima del
      // oldValue es la diferencia entre ambos. Se recupera cortando el
      // oldValue en la posicion donde empezaba la seleccion/cursor original
      // y comparando con la parte equivalente del nuevo texto.
      final selectionStart = oldValue.selection.start >= 0
          ? oldValue.selection.start
          : oldValue.text.length;
      final selectionEnd = oldValue.selection.end >= 0
          ? oldValue.selection.end
          : oldValue.text.length;
      final before = oldValue.text.substring(0, selectionStart);
      final after = oldValue.text.substring(selectionEnd);

      // El pegado real son los caracteres entre "before" y "after" dentro
      // del newValue; se calcula su longitud y se trunca a lo que cabe.
      final pastedLength = newValue.text.length - before.length - after.length;
      final actualPaste = pastedLength > 0
          ? newValue.text.substring(before.length, before.length + pastedLength)
          : '';
      final truncatedPaste = actualPaste.length > spaceLeft
          ? actualPaste.substring(0, spaceLeft)
          : actualPaste;

      final rebuilt = before + truncatedPaste + after;
      final newCursorOffset = before.length + truncatedPaste.length;

      _notifyOnce(maxLengthMessage ?? errorMessage);
      return _applyPatternAndStartFilter(
        oldValue,
        TextEditingValue(
          text: rebuilt,
          selection: TextSelection.collapsed(offset: newCursorOffset),
        ),
      );
    }

    return _applyPatternAndStartFilter(oldValue, newValue);
  }

  // Aplica las reglas de patron y de primer caracter valido al texto, y avisa
  // al usuario solo si hubo que recortar algo por esos dos motivos.
  TextEditingValue _applyPatternAndStartFilter(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final filtered = newValue.text
        .split('')
        .where((c) => pattern.hasMatch(c))
        .join();

    final removedByPattern = filtered.length < newValue.text.length;

    var finalText = filtered;
    var removedByStart = false;

    if (requireLetterOrDigitStart && finalText.isNotEmpty) {
      // Los saltos de linea y los espacios iniciales se omiten; solo se exige
      // que el primer caracter "significativo" sea una letra o un numero.
      var leadingWhitespace = 0;
      while (leadingWhitespace < finalText.length &&
          RegExp(r'\s').hasMatch(finalText[leadingWhitespace])) {
        leadingWhitespace++;
      }
      if (leadingWhitespace < finalText.length &&
          !AppInputFormatters._letterOrDigitStart.hasMatch(
            finalText[leadingWhitespace],
          )) {
        var trimmed = finalText.substring(leadingWhitespace);
        while (trimmed.isNotEmpty &&
            !AppInputFormatters._letterOrDigitStart.hasMatch(trimmed[0])) {
          trimmed = trimmed.substring(1);
          removedByStart = true;
        }
        finalText = finalText.substring(0, leadingWhitespace) + trimmed;
      }
    }

    if (removedByPattern || removedByStart) {
      // Prioriza el mensaje de inicio invalido sobre el de caracter invalido
      // cuando ambos aplicarian, porque es la causa mas especifica y util.
      String message;
      if (removedByStart && !removedByPattern) {
        message = invalidStartMessage ?? errorMessage;
      } else {
        message = errorMessage;
      }
      _notifyOnce(message);
      return TextEditingValue(
        text: finalText,
        selection: TextSelection.collapsed(offset: finalText.length),
      );
    }

    return newValue;
  }

  void _notifyOnce(String message) {
    final now = DateTime.now();
    if (now.difference(_lastShown).inSeconds < 2) return;
    _lastShown = now;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), duration: const Duration(seconds: 2)),
    );
  }
}

// Formatter especifico del campo de telefono movil espanol. Mantiene internamente el valor
// sin espacios (p. ej. "600123456") para que las busquedas y la deduplicacion sean fiables,
// pero en el campo el usuario ve el patron tipografico "XXX XX XX XX" (p. ej. "600 12 34 56").
// La conversion es bidireccional: al teclear se insertan los espacios automaticamente, y al
// leer el valor para persistirlo se quitan de nuevo mediante stripSpaces.
class SpanishMobilePhoneFormatter extends TextInputFormatter {
  final BuildContext context;
  final String invalidCharMessage;
  final String invalidPrefixMessage;
  final String maxLengthMessage;

  static const int _maxLength = 9;
  static const Set<String> _validPrefixes = {'6', '7'};

  static DateTime _lastShown = DateTime.fromMillisecondsSinceEpoch(0);

  SpanishMobilePhoneFormatter({
    required this.context,
    required this.invalidCharMessage,
    required this.invalidPrefixMessage,
    required this.maxLengthMessage,
  });

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final rawText = newValue.text;

    final onlyDigits = rawText.replaceAll(RegExp(r'[^0-9]'), '');
    final rawDigitsAndSpaces = rawText
        .replaceAll(RegExp(r'[^0-9 ]'), '')
        .length;
    final hadInvalidChar = rawDigitsAndSpaces < rawText.length;

    var sanitized = onlyDigits;
    var hadInvalidPrefix = false;
    while (sanitized.isNotEmpty && !_validPrefixes.contains(sanitized[0])) {
      sanitized = sanitized.substring(1);
      hadInvalidPrefix = true;
    }

    var truncated = false;
    if (sanitized.length > _maxLength) {
      sanitized = sanitized.substring(0, _maxLength);
      truncated = true;
    }

    final formatted = formatWithSpaces(sanitized);

    if (formatted == rawText) {
      return newValue;
    }

    if (hadInvalidChar || hadInvalidPrefix || truncated) {
      String message;
      if (hadInvalidPrefix) {
        message = invalidPrefixMessage;
      } else if (truncated && !hadInvalidChar) {
        message = maxLengthMessage;
      } else {
        message = invalidCharMessage;
      }
      _notifyOnce(message);
    }

    return TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: formatted.length),
    );
  }

  // Convierte una cadena de hasta 9 digitos en el patron tipografico "XXX XX XX XX", anadiendo
  // los espacios solo cuando el usuario ya ha tecleado suficientes digitos como para que el
  // siguiente grupo empiece a mostrarse.
  static String formatWithSpaces(String digits) {
    if (digits.isEmpty) return '';
    final buffer = StringBuffer();
    for (int i = 0; i < digits.length; i++) {
      if (i == 3 || i == 5 || i == 7) {
        buffer.write(' ');
      }
      buffer.write(digits[i]);
    }
    return buffer.toString();
  }

  // Formatea un numero que ya viene guardado sin espacios (p. ej. leido de Firestore) para
  // mostrarlo con el patron tipografico "XXX XX XX XX" en el campo. Reutiliza formatWithSpaces
  // tras limpiar cualquier espacio o caracter no numerico de seguridad.
  static String formatInitialNumber(String stored) {
    final digits = stored.replaceAll(RegExp(r'[^0-9]'), '');
    return formatWithSpaces(digits);
  }

  // Devuelve el numero sin espacios, listo para persistir o para comparar. Cualquier parte del
  // codigo que necesite leer el valor "limpio" del campo (p. ej. al guardar en Firestore o al
  // validar duplicados) debe usar este helper en lugar del texto bruto del controller.
  static String stripSpaces(String formatted) {
    return formatted.replaceAll(' ', '');
  }

  void _notifyOnce(String message) {
    final now = DateTime.now();
    if (now.difference(_lastShown).inSeconds < 2) return;
    _lastShown = now;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), duration: const Duration(seconds: 2)),
    );
  }
}
