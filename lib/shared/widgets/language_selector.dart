import 'package:flutter/material.dart';
import 'package:country_flags/country_flags.dart';

import '../../config/theme/app_spacing.dart';
import '../../core/services/locale_service.dart';

// Selector visual del idioma activo con dos banderas pulsables, reutilizable
// en todas las pantallas de la aplicacion. Se coloca tipicamente en los
// "actions" del AppBar para que el usuario pueda cambiar de idioma desde
// cualquier parte sin tener que volver a la pantalla de seleccion de rol.
class LanguageSelector extends StatelessWidget {
  const LanguageSelector({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<Locale>(
      valueListenable: LocaleService.instance.currentLocale,
      builder: (context, locale, _) {
        final isSpanish = locale.languageCode == 'es';

        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Bandera de Espana: activa el idioma castellano.
            GestureDetector(
              onTap: () => LocaleService.instance.setSpanish(),
              child: Opacity(
                opacity: isSpanish ? 1.0 : 0.4,
                child: CountryFlag.fromCountryCode(
                  'ES',
                  theme: const ImageTheme(
                    width: 40,
                    height: 28,
                    shape: RoundedRectangle(6),
                  ),
                ),
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            // Bandera del Reino Unido: activa el idioma ingles.
            GestureDetector(
              onTap: () => LocaleService.instance.setEnglish(),
              child: Opacity(
                opacity: isSpanish ? 0.4 : 1.0,
                child: CountryFlag.fromCountryCode(
                  'GB',
                  theme: const ImageTheme(
                    width: 40,
                    height: 28,
                    shape: RoundedRectangle(6),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
