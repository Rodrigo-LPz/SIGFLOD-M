part of 'login_cubit.dart';

class LoginState extends Equatable {
  final String email;
  final String password;
  final bool acceptedTerms;
  final bool isSubmitting;
  final bool isSuccess;

  // Error general que llega por SnackBar (fallos del servidor que no son
  // atribuibles a un campo concreto, por ejemplo "cuenta deshabilitada" o
  // "demasiados intentos"). Sigue existiendo para no perder los mensajes
  // globales ni el marcador especial de email sin verificar.
  final String? error;

  // Errores inline por campo. Se muestran en rojo debajo del campo y se
  // limpian automaticamente al teclear o cambiar su valor.
  final String? emailError;
  final String? passwordError;
  final String? termsError;

  final UserRole selectedRole;

  const LoginState({
    this.email = '',
    this.password = '',
    this.acceptedTerms = false,
    this.isSubmitting = false,
    this.isSuccess = false,
    this.error,
    this.emailError,
    this.passwordError,
    this.termsError,
    this.selectedRole = UserRole.logopeda,
  });

  // Valida que el email tenga formato correcto.
  bool get isEmailValid =>
      RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email.trim());

  // Valida que la contrasena cumpla el minimo exigido por Firebase.
  bool get isPasswordValid => password.trim().length >= 6;

  // Determina si el formulario esta listo para enviarse.
  bool get canSubmit =>
      isEmailValid && isPasswordValid && acceptedTerms && !isSubmitting;

  LoginState copyWith({
    String? email,
    String? password,
    bool? acceptedTerms,
    bool? isSubmitting,
    bool? isSuccess,
    String? error,
    bool clearError = false,
    String? emailError,
    bool clearEmailError = false,
    String? passwordError,
    bool clearPasswordError = false,
    String? termsError,
    bool clearTermsError = false,
    UserRole? selectedRole,
  }) {
    return LoginState(
      email: email ?? this.email,
      password: password ?? this.password,
      acceptedTerms: acceptedTerms ?? this.acceptedTerms,
      isSubmitting: isSubmitting ?? this.isSubmitting,
      isSuccess: isSuccess ?? this.isSuccess,
      error: clearError ? null : (error ?? this.error),
      emailError: clearEmailError ? null : (emailError ?? this.emailError),
      passwordError: clearPasswordError
          ? null
          : (passwordError ?? this.passwordError),
      termsError: clearTermsError ? null : (termsError ?? this.termsError),
      selectedRole: selectedRole ?? this.selectedRole,
    );
  }

  @override
  List<Object?> get props => [
    email,
    password,
    acceptedTerms,
    isSubmitting,
    isSuccess,
    error,
    emailError,
    passwordError,
    termsError,
    selectedRole,
  ];
}
