import 'package:flutter/widgets.dart';

import '../../l10n/app_localizations.dart';

// Utilidad de formateo de tamanos de archivo a cadenas humanas localizadas,
// como "12 MB" o "1,5 GB". Centraliza la logica para que todas las pantallas
// que muestran pesos de archivos (previa de guardado, dialogo de archivo
// pesado, etc.) usen exactamente el mismo formato y respeten el idioma
// activo del usuario.
class FileSizeFormatter {
  FileSizeFormatter._();

  // Umbrales de corte entre unidades, expresados en bytes.
  static const int _kKb = 1024;
  static const int _kMb = 1024 * 1024;
  static const int _kGb = 1024 * 1024 * 1024;

  // Devuelve el tamano formateado en la unidad mas conveniente segun el
  // tamano real del archivo. Elige bytes, KB o MB como entero y GB con un
  // decimal, porque GB es la unica unidad en la que tiene sentido perceptivo
  // ver precision fraccionaria (la diferencia entre 1,5 GB y 2 GB importa
  // mucho al usuario; la diferencia entre 15,3 MB y 16 MB, no tanto).
  static String format(BuildContext context, int bytes) {
    final t = AppLocalizations.of(context)!;

    if (bytes < _kKb) {
      return t.fileSizeBytes(bytes);
    }

    if (bytes < _kMb) {
      final kb = (bytes / _kKb).round();
      return t.fileSizeKilobytes(kb);
    }

    if (bytes < _kGb) {
      final mb = (bytes / _kMb).round();
      return t.fileSizeMegabytes(mb);
    }

    // Para GB formateamos con un decimal usando coma o punto segun el idioma
    // activo del contexto, para respetar la convencion numerica del usuario
    // (en espanol se escribe "1,5 GB" y en ingles "1.5 GB").
    final gbValue = bytes / _kGb;
    final locale = Localizations.localeOf(context).languageCode;
    final separator = locale == 'es' ? ',' : '.';
    final gbLabel = gbValue.toStringAsFixed(1).replaceAll('.', separator);
    return t.fileSizeGigabytes(gbLabel);
  }
}
