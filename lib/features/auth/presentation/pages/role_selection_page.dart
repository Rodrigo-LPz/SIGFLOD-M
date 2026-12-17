import 'package:flutter/material.dart';

import '../../../../config/theme/app_spacing.dart';
import '../../../../config/theme/app_text_styles.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../shared/widgets/app_button.dart';
import '../../../../shared/widgets/app_card.dart';
import '../../../../shared/widgets/language_selector.dart';
import '../../domain/models/app_user_model.dart';
import 'login_page.dart';
import 'register_page.dart';

class RoleSelectionPage extends StatelessWidget {
  const RoleSelectionPage({super.key});

  // Navega a la pantalla de acceso pasandole el rol seleccionado.
  void _openLogin(BuildContext context, UserRole role) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => LoginPage(role: role)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Muestra el selector de idioma en la esquina superior derecha.
              const Align(
                alignment: Alignment.topRight,
                child: LanguageSelector(),
              ),

              const SizedBox(height: AppSpacing.md),

              // Muestra el logo principal del sistema.
              Image.asset(
                'assets/images/sigflod_logo.png',
                width: 200,
                height: 200,
              ),

              const SizedBox(height: AppSpacing.lg),

              Text(
                t.portalTitle,
                style: AppTextStyles.headline,
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: AppSpacing.xxl),

              Text(
                t.accessAs,
                style: AppTextStyles.title,
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: AppSpacing.lg),

              // Acceso como logopeda (permisos completos).
              GestureDetector(
                onTap: () => _openLogin(context, UserRole.logopeda),
                child: AppCard(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      vertical: AppSpacing.md,
                    ),
                    child: Center(
                      child: Text(t.roleLogopeda, style: AppTextStyles.body),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: AppSpacing.md),

              // Acceso como familiar (permisos de solo lectura).
              GestureDetector(
                onTap: () => _openLogin(context, UserRole.familiar),
                child: AppCard(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      vertical: AppSpacing.md,
                    ),
                    child: Center(
                      child: Text(t.roleFamiliar, style: AppTextStyles.body),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: AppSpacing.lg),

              AppButton(
                label: t.createAccount,
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => RegisterPage()),
                  );
                },
              ),

              const Spacer(),

              Text(
                t.developedBy,
                style: AppTextStyles.bodySecondary,
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: AppSpacing.md),
            ],
          ),
        ),
      ),
    );
  }
}
