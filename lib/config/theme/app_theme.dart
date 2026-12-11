import 'package:flutter/material.dart';
import 'app_colors.dart';
import 'app_text_styles.dart';

// Clase donde centralizamos todo el estilo global de la app
class AppTheme {
  // Método que devuelve el ThemeData principal
  static ThemeData getTheme() {
    return ThemeData(
      // 🔥 Activamos Material 3 (importante)
      useMaterial3: true,

      // 🎨 Definimos la paleta de colores base
      colorScheme: const ColorScheme(
        brightness: Brightness.light,

        primary:
            AppColors.primary, // Color principal (botones, elementos activos)
        onPrimary: Colors.white, // Color del texto sobre primary

        secondary: AppColors.secondary, // Color secundario
        onSecondary: Colors.white,

        error: Colors.red,
        onError: Colors.white,

        surface: Colors.white,
        onSurface: Colors.black,
        /*
        background: AppColors.background,
        onBackground: Colors.black,
        */
      ),

      // 🔤 Tipografía global
      textTheme: const TextTheme(
        headlineLarge: AppTextStyles.headline,
        titleLarge: AppTextStyles.title,
        bodyMedium: AppTextStyles.body,
        bodySmall: AppTextStyles.bodySecondary,
      ),

      // 🔘 Estilo global de botones
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,

          foregroundColor: Colors.white,

          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),

          padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 20),
        ),
      ),

      // Estilo global de interruptores Switch para toda la aplicación.
      // Material 3 aplica por defecto un overlay sobre el circulo interior (thumb) al hacer hover con el raton, y ese overlay se pinta con el mismo color primario del interruptor cuando esta activado, provocando que el circulo blanco se vuelva invisible en ese momento. Se fuerza un overlay neutro basado en negro translucido, que se comporta igual sobre el fondo blanco del interruptor apagado y sobre el fondo azul del interruptor encendido, manteniendo siempre la bola visible.
      switchTheme: SwitchThemeData(
        overlayColor: WidgetStateProperty.resolveWith<Color>((states) {
          if (states.contains(WidgetState.pressed)) {
            return Colors.black.withValues(alpha: 0.14);
          }
          if (states.contains(WidgetState.hovered)) {
            return Colors.black.withValues(alpha: 0.08);
          }
          if (states.contains(WidgetState.focused)) {
            return Colors.black.withValues(alpha: 0.10);
          }
          return Colors.transparent;
        }),
      ),

      // 🧱 Scaffold (pantallas)
      scaffoldBackgroundColor: AppColors.background,
    );
  }
}
