import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../config/theme/app_spacing.dart';
import '../../../../config/theme/app_text_styles.dart';
import '../../../../core/routes/app_routes.dart';
import '../../../../core/services/auth_service.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../shared/widgets/app_button.dart';
import '../../../../shared/widgets/app_text_field.dart';
import '../../../../shared/widgets/language_selector.dart';
import '../../domain/models/app_user_model.dart';
import '../bloc/login_cubit.dart';

class LoginPage extends StatelessWidget {
  // Rol seleccionado en la pantalla anterior de seleccion de perfil.
  final UserRole role;

  const LoginPage({super.key, this.role = UserRole.logopeda});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => LoginCubit(initialRole: role),
      child: _LoginView(role: role),
    );
  }
}

class _LoginView extends StatelessWidget {
  final UserRole role;

  const _LoginView({required this.role});

  // Muestra un dialogo modal que indica al usuario que debe verificar su correo.
  Future<void> _showEmailVerificationDialog(BuildContext context) async {
    final t = AppLocalizations.of(context)!;

    await showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(t.emailNotVerifiedTitle),
          content: Text(t.emailNotVerifiedMessage),
          actions: [
            TextButton(
              onPressed: () async {
                try {
                  await AuthService.instance.sendEmailVerification();
                } catch (_) {
                  // Ignora silenciosamente si el reenvio falla por limite.
                }
                if (!dialogContext.mounted) return;
                ScaffoldMessenger.of(
                  dialogContext,
                ).showSnackBar(SnackBar(content: Text(t.verificationSent)));
              },
              child: Text(t.resendVerification),
            ),
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: Text(t.continueAction),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;

    // Texto y color identificativos del rol con el que se esta entrando. Se
    // muestran como un chip bajo el titulo del portal para que el usuario
    // sepa de un vistazo si esta en el login de Logopeda o de Familiar.
    final roleBadgeLabel = role == UserRole.logopeda
        ? t.loginAsLogopedaBadge
        : t.loginAsFamiliarBadge;
    final roleBadgeColor = role == UserRole.logopeda
        ? const Color(0xFF2196F3)
        : const Color(0xFF8E24AA);

    return BlocConsumer<LoginCubit, LoginState>(
      listenWhen: (previous, current) =>
          previous.error != current.error ||
          previous.isSuccess != current.isSuccess,

      listener: (context, state) {
        // Navega al dashboard si el login fue exitoso.
        if (state.isSuccess) {
          Navigator.pushReplacementNamed(context, AppRoutes.dashboard);
          return;
        }

        // Detecta el marcador interno del flujo de verificacion pendiente.
        if (state.error == '__EMAIL_NOT_VERIFIED__') {
          _showEmailVerificationDialog(context);
          return;
        }

        // Muestra el error general en un SnackBar solo cuando el fallo no
        // es asignable a un campo concreto.
        if (state.error != null && state.error!.isNotEmpty) {
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(SnackBar(content: Text(state.error!)));
        }
      },

      builder: (context, state) {
        final cubit = context.read<LoginCubit>();
        final hasTermsError = state.termsError != null;

        return Scaffold(
          // AppBar transparente con la flecha de atras y el selector de
          // idioma a la derecha, para que el usuario pueda cambiar de idioma
          // o volver a la pantalla de seleccion de rol en cualquier momento.
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            actions: const [
              Padding(
                padding: EdgeInsets.only(right: AppSpacing.md),
                child: Center(child: LanguageSelector()),
              ),
            ],
          ),
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(height: AppSpacing.md),

                  // Muestra el logo principal de la pantalla de acceso.
                  Image.asset(
                    'assets/images/sigflod_logo.png',
                    width: 300,
                    height: 300,
                  ),

                  const SizedBox(height: AppSpacing.sm),

                  Text(t.portalTitle, style: AppTextStyles.headline),

                  const SizedBox(height: AppSpacing.sm),

                  // Chip identificador del rol con el que se va a autenticar.
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.md,
                      vertical: AppSpacing.xs,
                    ),
                    decoration: BoxDecoration(
                      color: roleBadgeColor.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: roleBadgeColor.withValues(alpha: 0.4),
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          role == UserRole.logopeda
                              ? Icons.medical_services_outlined
                              : Icons.family_restroom,
                          size: 18,
                          color: roleBadgeColor,
                        ),
                        const SizedBox(width: AppSpacing.xs),
                        Text(
                          roleBadgeLabel,
                          style: AppTextStyles.label.copyWith(
                            color: roleBadgeColor,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: AppSpacing.xl),

                  // Captura el correo electronico del usuario.
                  AppTextField(
                    label: t.emailLabel,
                    hint: t.emailHint,
                    keyboardType: TextInputType.emailAddress,
                    onChanged: cubit.emailChanged,
                    errorText: state.emailError,
                  ),

                  const SizedBox(height: AppSpacing.md),

                  // Captura la contrasena del usuario.
                  AppTextField(
                    label: t.passwordLabel,
                    hint: t.passwordHint,
                    obscureText: true,
                    onChanged: cubit.passwordChanged,
                    errorText: state.passwordError,
                  ),

                  const SizedBox(height: AppSpacing.md),

                  // Registra la aceptacion de terminos y politica de privacidad.
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Checkbox(
                            value: state.acceptedTerms,
                            onChanged: (value) {
                              cubit.toggleTerms(value ?? false);
                            },
                            side: hasTermsError
                                ? BorderSide(
                                    color: Theme.of(context).colorScheme.error,
                                    width: 2,
                                  )
                                : null,
                          ),
                          Expanded(
                            child: Text(
                              t.acceptTerms,
                              style: hasTermsError
                                  ? AppTextStyles.label.copyWith(
                                      color: Theme.of(
                                        context,
                                      ).colorScheme.error,
                                    )
                                  : AppTextStyles.label,
                            ),
                          ),
                        ],
                      ),
                      if (hasTermsError)
                        Padding(
                          padding: const EdgeInsets.only(
                            left: AppSpacing.md,
                            top: 2,
                          ),
                          child: Text(
                            state.termsError!,
                            style: TextStyle(
                              color: Theme.of(context).colorScheme.error,
                              fontSize: 12,
                            ),
                          ),
                        ),
                    ],
                  ),

                  const SizedBox(height: AppSpacing.lg),

                  // Envia el formulario y desencadena el proceso de autenticacion.
                  AppButton(
                    label: t.accessButton,
                    isLoading: state.isSubmitting,
                    onPressed: state.isSubmitting
                        ? null
                        : () => cubit.submit(context),
                  ),

                  const Spacer(),

                  Text(t.noAccountQuestion, style: AppTextStyles.bodySecondary),

                  const SizedBox(height: AppSpacing.md),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
