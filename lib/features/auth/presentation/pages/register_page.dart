import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/services.dart';

import '../../../../config/theme/app_spacing.dart';
import '../../../../config/theme/app_text_styles.dart';
import '../../../../core/services/auth_service.dart';
import '../../../../core/utils/input_formatters.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../shared/widgets/app_button.dart';
import '../../../../shared/widgets/app_text_field.dart';
import '../../../../shared/widgets/language_selector.dart';
import '../../../invitations/data/repositories/invitation_firestore_repository.dart';
import '../../data/repositories/user_firestore_repository.dart';

// Limites de longitud aplicados a los campos de texto del formulario.
const int _kFirstNameMaxLength = 40;
const int _kSurnameMaxLength = 40;
const int _kEmailMaxLength = 80;
const int _kPasswordMaxLength = 64;
const int _kInvitationCodeLength = 9; // 4 + "-" + 4

// Expresion que valida el formato del codigo de invitacion AAAA-AAAA, con
// cuatro caracteres alfanumericos en mayusculas, un guion y otros cuatro.
final RegExp _kInvitationCodePattern = RegExp(r'^[A-Z0-9]{4}-[A-Z0-9]{4}$');

// Expresion de validacion de formato basico de correo electronico, la misma
// que ya se utiliza en el flujo de login para mantener la coherencia.
final RegExp _kEmailPattern = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');

// Pantalla de registro para familiares con codigo de invitacion.
class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  // Controladores de los campos del formulario de registro.
  final _firstNameController = TextEditingController();
  final _firstSurnameController = TextEditingController();
  final _secondSurnameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  final _invitationCodeController = TextEditingController();

  // Claves globales de cada bloque del formulario, para el scroll automatico
  // hasta el primer campo con error al pulsar el boton de registro.
  final ScrollController _scrollController = ScrollController();
  final GlobalKey _firstNameKey = GlobalKey();
  final GlobalKey _firstSurnameKey = GlobalKey();
  final GlobalKey _secondSurnameKey = GlobalKey();
  final GlobalKey _emailKey = GlobalKey();
  final GlobalKey _passwordKey = GlobalKey();
  final GlobalKey _confirmPasswordKey = GlobalKey();
  final GlobalKey _invitationCodeKey = GlobalKey();

  // Errores inline por campo. Se muestran en rojo debajo de cada campo y se
  // limpian automaticamente al teclear o modificar su valor.
  String? _firstNameError;
  String? _firstSurnameError;
  String? _secondSurnameError;
  String? _emailError;
  String? _passwordError;
  String? _confirmPasswordError;
  String? _invitationCodeError;

  // Indica si el proceso de registro esta actualmente en curso.
  bool _isSubmitting = false;

  @override
  void initState() {
    super.initState();

    // Al teclear en cualquier campo de texto, se limpia su error inline para
    // que el usuario reciba retroalimentacion inmediata de la correccion.
    _firstNameController.addListener(
      () => _clearErrorIfSet(() => _firstNameError, (v) => _firstNameError = v),
    );
    _firstSurnameController.addListener(
      () => _clearErrorIfSet(
        () => _firstSurnameError,
        (v) => _firstSurnameError = v,
      ),
    );
    _secondSurnameController.addListener(
      () => _clearErrorIfSet(
        () => _secondSurnameError,
        (v) => _secondSurnameError = v,
      ),
    );
    _emailController.addListener(
      () => _clearErrorIfSet(() => _emailError, (v) => _emailError = v),
    );
    _passwordController.addListener(() {
      // Al tocar la contrasena, se limpia tanto su error como el de la
      // confirmacion porque un cambio aqui puede volver a hacerlas coincidir.
      _clearErrorIfSet(() => _passwordError, (v) => _passwordError = v);
      _clearErrorIfSet(
        () => _confirmPasswordError,
        (v) => _confirmPasswordError = v,
      );
    });
    _confirmPasswordController.addListener(
      () => _clearErrorIfSet(
        () => _confirmPasswordError,
        (v) => _confirmPasswordError = v,
      ),
    );
    _invitationCodeController.addListener(
      () => _clearErrorIfSet(
        () => _invitationCodeError,
        (v) => _invitationCodeError = v,
      ),
    );
  }

  @override
  void dispose() {
    _firstNameController.dispose();
    _firstSurnameController.dispose();
    _secondSurnameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _invitationCodeController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  // Helper generico para limpiar un error inline al teclear en su controlador.
  void _clearErrorIfSet(
    String? Function() getter,
    void Function(String?) setter,
  ) {
    if (getter() != null) {
      setState(() => setter(null));
    }
  }

  // Hace scroll automatico hasta el primer GlobalKey que tenga un error activo,
  // para que el usuario vea sin pensar donde esta la primera cosa a corregir.
  void _scrollToFirstError(List<GlobalKey> errorAnchors) {
    for (final key in errorAnchors) {
      final ctx = key.currentContext;
      if (ctx != null) {
        Scrollable.ensureVisible(
          ctx,
          duration: const Duration(milliseconds: 350),
          curve: Curves.easeInOut,
          alignment: 0.1,
        );
        return;
      }
    }
  }

  // Comprueba todos los campos, crea la cuenta y vincula al paciente. Reune
  // los errores de validacion inline en una sola pasada, hace scroll al primer
  // campo invalido y muestra el SnackBar generico pidiendo revision si hay
  // algo en rojo. Solo si el cliente queda limpio se llama a Firebase.
  Future<void> _register() async {
    final t = AppLocalizations.of(context)!;

    final firstName = _firstNameController.text.trim();
    final firstSurname = _firstSurnameController.text.trim();
    final secondSurname = _secondSurnameController.text.trim();
    final email = _emailController.text.trim();
    final password = _passwordController.text;
    final confirmPassword = _confirmPasswordController.text;
    final invitationCode = _invitationCodeController.text.trim().toUpperCase();

    String? firstNameError;
    String? firstSurnameError;
    String? secondSurnameError;
    String? emailError;
    String? passwordError;
    String? confirmPasswordError;
    String? invitationCodeError;

    if (firstName.isEmpty) {
      firstNameError = t.errorNameRequired;
    } else if (!AppInputFormatters.startsWithLetterOrDigit(firstName)) {
      firstNameError = t.errorFieldMustStartWithLetterOrDigit;
    }

    if (firstSurname.isEmpty) {
      firstSurnameError = t.errorSurnameRequired;
    } else if (!AppInputFormatters.startsWithLetterOrDigit(firstSurname)) {
      firstSurnameError = t.errorFieldMustStartWithLetterOrDigit;
    }

    if (secondSurname.isEmpty) {
      secondSurnameError = t.errorSurnameRequired;
    } else if (!AppInputFormatters.startsWithLetterOrDigit(secondSurname)) {
      secondSurnameError = t.errorFieldMustStartWithLetterOrDigit;
    }

    if (email.isEmpty) {
      emailError = t.errorEmailRequired;
    } else if (!_kEmailPattern.hasMatch(email)) {
      emailError = t.errorInvalidEmail;
    }

    if (password.isEmpty) {
      passwordError = t.errorPasswordRequired;
    } else if (password.length < 6) {
      passwordError = t.errorShortPassword;
    }

    if (confirmPassword.isEmpty) {
      confirmPasswordError = t.errorPasswordRequired;
    } else if (passwordError == null && password != confirmPassword) {
      confirmPasswordError = t.errorPasswordMismatch;
    }

    if (invitationCode.isEmpty) {
      invitationCodeError = t.errorGenericFieldRequired;
    } else if (!_kInvitationCodePattern.hasMatch(invitationCode)) {
      invitationCodeError = t.errorInvitationFormat;
    }

    final hasAnyError =
        firstNameError != null ||
        firstSurnameError != null ||
        secondSurnameError != null ||
        emailError != null ||
        passwordError != null ||
        confirmPasswordError != null ||
        invitationCodeError != null;

    if (hasAnyError) {
      setState(() {
        _firstNameError = firstNameError;
        _firstSurnameError = firstSurnameError;
        _secondSurnameError = secondSurnameError;
        _emailError = emailError;
        _passwordError = passwordError;
        _confirmPasswordError = confirmPasswordError;
        _invitationCodeError = invitationCodeError;
      });

      final anchors = <GlobalKey>[];
      if (firstNameError != null) anchors.add(_firstNameKey);
      if (firstSurnameError != null) anchors.add(_firstSurnameKey);
      if (secondSurnameError != null) anchors.add(_secondSurnameKey);
      if (emailError != null) anchors.add(_emailKey);
      if (passwordError != null) anchors.add(_passwordKey);
      if (confirmPasswordError != null) anchors.add(_confirmPasswordKey);
      if (invitationCodeError != null) anchors.add(_invitationCodeKey);

      _scrollToFirstError(anchors);
      _showSnack(t.errorReviewHighlightedFields);
      return;
    }

    setState(() => _isSubmitting = true);

    try {
      // Verifica que el codigo de invitacion existe en Firestore. Si no lo
      // encuentra se muestra el error inline bajo el propio campo, no como
      // SnackBar generico, para que el usuario sepa que es el problema.
      final invitation = await InvitationFirestoreRepository.instance
          .findByCode(invitationCode);

      if (invitation == null) {
        if (!mounted) return;
        setState(() {
          _invitationCodeError = t.errorInvitationNotFound;
          _isSubmitting = false;
        });
        _scrollToFirstError([_invitationCodeKey]);
        _showSnack(t.errorReviewHighlightedFields);
        return;
      }

      debugPrint('PASO 1: creando cuenta en Firebase Auth');

      // Crea la cuenta de Firebase Authentication con email y contrasena.
      final credential = await AuthService.instance
          .createUserWithEmailAndPassword(email: email, password: password);

      final uid = credential.user?.uid;
      if (uid == null) {
        _showSnack(t.errorUnexpected);
        return;
      }

      debugPrint('PASO 2: cuenta creada con uid $uid');

      // Construye el nombre completo a partir de las tres partes recibidas.
      final displayName = '$firstName $firstSurname $secondSurname';

      debugPrint('PASO 3: creando documento user en Firestore');

      // Crea el documento del usuario en Firestore con rol familiar.
      await UserFirestoreRepository.instance.createFamiliar(
        uid: uid,
        email: email,
        displayName: displayName,
        linkedPatientId: invitation.patientId,
      );

      debugPrint('PASO 4: documento user creado correctamente');

      // Consume la invitacion para impedir su reutilizacion.
      await InvitationFirestoreRepository.instance.consumeInvitation(
        invitationCode,
      );

      debugPrint('PASO 5: invitacion consumida correctamente');

      // Envia el correo de verificacion al recien registrado.
      await AuthService.instance.sendEmailVerification();

      debugPrint('PASO 6: email de verificacion enviado');

      // Cierra la sesion recien creada para forzar el flujo de verificacion.
      await AuthService.instance.signOut();

      if (!mounted) return;

      // Muestra un dialogo informativo de exito y vuelve a la pantalla anterior.
      await showDialog<void>(
        context: context,
        builder: (dialogContext) {
          return AlertDialog(
            title: Text(t.registrationSuccessTitle),
            content: Text(t.registrationSuccessMessage),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(dialogContext),
                child: Text(t.continueAction),
              ),
            ],
          );
        },
      );

      if (!mounted) return;

      // Vuelve atras solo si la navegacion lo permite todavia.
      if (Navigator.canPop(context)) {
        Navigator.pop(context);
      }
    } on FirebaseAuthException catch (e) {
      // Decide si el error de Firebase es asignable a un campo concreto o
      // si se debe mostrar como error general en la parte inferior.
      _handleFirebaseAuthError(e, t);
    } catch (_) {
      _showSnack(t.errorUnexpected);
    } finally {
      if (mounted) setState(() => _isSubmitting = false);
    }
  }

  // Mapea el codigo de error de FirebaseAuth al campo que corresponde cuando
  // se puede atribuir a uno concreto (email o contrasena), o a SnackBar
  // general cuando el fallo no esta ligado a un solo campo.
  void _handleFirebaseAuthError(FirebaseAuthException e, AppLocalizations t) {
    switch (e.code) {
      case 'email-already-in-use':
        setState(() => _emailError = t.errorEmailInUse);
        _scrollToFirstError([_emailKey]);
        _showSnack(t.errorReviewHighlightedFields);
        return;
      case 'invalid-email':
        setState(() => _emailError = t.errorBadEmailFormat);
        _scrollToFirstError([_emailKey]);
        _showSnack(t.errorReviewHighlightedFields);
        return;
      case 'weak-password':
        setState(() => _passwordError = t.errorWeakPassword);
        _scrollToFirstError([_passwordKey]);
        _showSnack(t.errorReviewHighlightedFields);
        return;
      default:
        _showSnack(t.errorGenericAuth);
        return;
    }
  }

  // Muestra un mensaje breve al usuario en la parte inferior de la pantalla.
  void _showSnack(String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text(t.createAccountTitle),
        centerTitle: true,
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: AppSpacing.md),
            child: Center(child: LanguageSelector()),
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.lg,
            vertical: AppSpacing.md,
          ),
          child: ListView(
            controller: _scrollController,
            children: [
              Text(
                t.createAccountSubtitle,
                style: AppTextStyles.title,
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: AppSpacing.xl),

              // Captura el nombre del nuevo usuario familiar.
              Container(
                key: _firstNameKey,
                child: AppTextField(
                  label: t.firstNameRegisterLabel,
                  hint: t.firstNameRegisterHint,
                  controller: _firstNameController,
                  maxLength: _kFirstNameMaxLength,
                  errorText: _firstNameError,
                  inputFormatters: [
                    AppInputFormatters.nameFormatter(
                      context: context,
                      errorMessage: t.errorInvalidNameChar,
                      maxLength: _kFirstNameMaxLength,
                      maxLengthMessage: t.errorFieldMaxLengthReached,
                      invalidStartMessage:
                          t.errorFieldMustStartWithLetterOrDigit,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: AppSpacing.md),

              // Captura el primer apellido del nuevo usuario familiar.
              Container(
                key: _firstSurnameKey,
                child: AppTextField(
                  label: t.firstSurnameLabel,
                  hint: t.firstSurnameHint,
                  controller: _firstSurnameController,
                  maxLength: _kSurnameMaxLength,
                  errorText: _firstSurnameError,
                  inputFormatters: [
                    AppInputFormatters.nameFormatter(
                      context: context,
                      errorMessage: t.errorInvalidNameChar,
                      maxLength: _kSurnameMaxLength,
                      maxLengthMessage: t.errorFieldMaxLengthReached,
                      invalidStartMessage:
                          t.errorFieldMustStartWithLetterOrDigit,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: AppSpacing.md),

              // Captura el segundo apellido del nuevo usuario familiar.
              Container(
                key: _secondSurnameKey,
                child: AppTextField(
                  label: t.secondSurnameLabel,
                  hint: t.secondSurnameHint,
                  controller: _secondSurnameController,
                  maxLength: _kSurnameMaxLength,
                  errorText: _secondSurnameError,
                  inputFormatters: [
                    AppInputFormatters.nameFormatter(
                      context: context,
                      errorMessage: t.errorInvalidNameChar,
                      maxLength: _kSurnameMaxLength,
                      maxLengthMessage: t.errorFieldMaxLengthReached,
                      invalidStartMessage:
                          t.errorFieldMustStartWithLetterOrDigit,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: AppSpacing.lg),

              // Captura el correo electronico para autenticarse posteriormente.
              Container(
                key: _emailKey,
                child: AppTextField(
                  label: t.emailLabel,
                  hint: t.emailHint,
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  maxLength: _kEmailMaxLength,
                  errorText: _emailError,
                ),
              ),

              const SizedBox(height: AppSpacing.md),

              // Captura la contrasena que el usuario quiere establecer.
              Container(
                key: _passwordKey,
                child: AppTextField(
                  label: t.passwordLabel,
                  hint: t.passwordHint,
                  controller: _passwordController,
                  obscureText: true,
                  maxLength: _kPasswordMaxLength,
                  errorText: _passwordError,
                ),
              ),

              const SizedBox(height: AppSpacing.md),

              // Captura la confirmacion de la contrasena para evitar errores.
              Container(
                key: _confirmPasswordKey,
                child: AppTextField(
                  label: t.confirmPasswordLabel,
                  hint: t.confirmPasswordHint,
                  controller: _confirmPasswordController,
                  obscureText: true,
                  maxLength: _kPasswordMaxLength,
                  errorText: _confirmPasswordError,
                ),
              ),

              const SizedBox(height: AppSpacing.lg),

              // Captura el codigo de invitacion entregado por el logopeda.
              // Se fuerza a mayusculas y solo acepta letras, numeros y guion,
              // ya que el formato esperado es alfanumerico tipo "A3X9-B2K7".
              Container(
                key: _invitationCodeKey,
                child: AppTextField(
                  label: t.invitationCodeLabel,
                  hint: t.invitationCodeHint,
                  controller: _invitationCodeController,
                  maxLength: _kInvitationCodeLength,
                  errorText: _invitationCodeError,
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'[A-Za-z0-9\-]')),
                    _UppercaseTextFormatter(),
                  ],
                ),
              ),

              const SizedBox(height: AppSpacing.xl),

              // Envia el formulario tras validar todos los campos introducidos.
              AppButton(
                label: t.registerButton,
                isLoading: _isSubmitting,
                onPressed: _isSubmitting ? null : _register,
              ),

              const SizedBox(height: AppSpacing.md),

              Text(
                t.alreadyHaveAccount,
                style: AppTextStyles.bodySecondary,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Formateador auxiliar que convierte la entrada del campo a mayusculas de
// forma automatica, para que el codigo de invitacion aparezca siempre en el
// formato esperado sin que el usuario tenga que activar Caps Lock.
class _UppercaseTextFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    return TextEditingValue(
      text: newValue.text.toUpperCase(),
      selection: newValue.selection,
    );
  }
}
