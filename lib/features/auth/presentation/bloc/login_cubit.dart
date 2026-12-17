import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/widgets.dart';
import '../../../../core/services/auth_service.dart';
import '../../../../core/services/session_service.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/repositories/user_firestore_repository.dart';
import '../../domain/models/app_user_model.dart';

part 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit({UserRole initialRole = UserRole.logopeda})
    : super(LoginState(selectedRole: initialRole));

  // Almacena la referencia al servicio de autenticacion.
  final AuthService _authService = AuthService.instance;

  // Almacena la referencia al repositorio de usuarios de Firestore.
  final UserFirestoreRepository _userRepository =
      UserFirestoreRepository.instance;

  // Actualiza el email en el estado y limpia su error inline asociado.
  void emailChanged(String value) {
    emit(state.copyWith(email: value, clearError: true, clearEmailError: true));
  }

  // Actualiza la contrasena en el estado y limpia su error inline asociado.
  void passwordChanged(String value) {
    emit(
      state.copyWith(
        password: value,
        clearError: true,
        clearPasswordError: true,
      ),
    );
  }

  // Actualiza la aceptacion de terminos en el estado y limpia su error.
  void toggleTerms(bool value) {
    emit(
      state.copyWith(
        acceptedTerms: value,
        clearError: true,
        clearTermsError: true,
      ),
    );
  }

  // Valida el formulario y ejecuta el proceso de autenticacion con Firebase.
  //
  // Reune primero las validaciones del lado cliente marcando los campos uno
  // a uno en rojo. Si algo no es valido, se emiten los errores inline y no
  // se llama al servidor. Solo si el cliente queda limpio se intenta el
  // signInWithEmailAndPassword y se traducen los errores de Firebase a
  // errores de campo (invalid-email a emailError, wrong-password a
  // passwordError) o, si no encajan en un campo concreto, a error general.
  Future<void> submit(BuildContext context) async {
    final t = AppLocalizations.of(context)!;

    String? emailError;
    String? passwordError;
    String? termsError;

    if (state.email.trim().isEmpty) {
      emailError = t.errorEmailRequired;
    } else if (!state.isEmailValid) {
      emailError = t.errorInvalidEmail;
    }

    if (state.password.isEmpty) {
      passwordError = t.errorPasswordRequired;
    } else if (!state.isPasswordValid) {
      passwordError = t.errorShortPassword;
    }

    if (!state.acceptedTerms) {
      termsError = t.errorTermsRequired;
    }

    if (emailError != null || passwordError != null || termsError != null) {
      emit(
        state.copyWith(
          emailError: emailError,
          passwordError: passwordError,
          termsError: termsError,
          clearError: true,
        ),
      );
      return;
    }

    emit(
      state.copyWith(
        isSubmitting: true,
        clearError: true,
        clearEmailError: true,
        clearPasswordError: true,
        clearTermsError: true,
      ),
    );

    try {
      // Autentica las credenciales contra Firebase Authentication.
      final credential = await _authService.signInWithEmailAndPassword(
        email: state.email.trim(),
        password: state.password.trim(),
      );

      final uid = credential.user?.uid;
      if (uid == null) {
        emit(state.copyWith(isSubmitting: false, error: t.errorSessionMissing));
        return;
      }

      // Recupera el perfil completo del usuario desde Firestore.
      final appUser = await _userRepository.getByUid(uid);

      if (appUser == null) {
        await _authService.signOut();
        emit(
          state.copyWith(isSubmitting: false, error: t.errorProfileNotFound),
        );
        return;
      }

      // Valida que el rol del perfil coincida con el rol seleccionado.
      if (appUser.role != state.selectedRole) {
        await _authService.signOut();
        emit(state.copyWith(isSubmitting: false, error: t.errorRoleMismatch));
        return;
      }

      // Refresca el estado del usuario para conocer su flag de verificacion.
      await _authService.reloadCurrentUser();

      // Exige que los familiares tengan su correo electronico verificado.
      final firebaseUser = _authService.currentUser;
      if (appUser.role == UserRole.familiar &&
          firebaseUser != null &&
          !firebaseUser.emailVerified) {
        await _authService.signOut();
        emit(
          state.copyWith(isSubmitting: false, error: '__EMAIL_NOT_VERIFIED__'),
        );
        return;
      }

      // Registra el usuario activo en el servicio global de sesion.
      SessionService.instance.setUser(appUser);

      emit(state.copyWith(isSubmitting: false, isSuccess: true));
    } on FirebaseAuthException catch (e) {
      // Decide si el error de Firebase es asignable a un campo concreto o
      // si se debe mostrar como error general en la parte inferior.
      _emitFirebaseError(e.code, t);
    } catch (_) {
      emit(state.copyWith(isSubmitting: false, error: t.errorUnexpected));
    }
  }

  // Traduce el codigo de error de Firebase al estado que corresponda: en
  // rojo bajo un campo cuando se puede atribuir al email o a la contrasena,
  // y como error general cuando es un fallo de la combinacion o de la cuenta.
  void _emitFirebaseError(String code, AppLocalizations t) {
    switch (code) {
      case 'invalid-email':
        emit(
          state.copyWith(
            isSubmitting: false,
            emailError: t.errorBadEmailFormat,
          ),
        );
        return;
      case 'user-not-found':
        emit(
          state.copyWith(isSubmitting: false, emailError: t.errorUserNotFound),
        );
        return;
      case 'wrong-password':
        emit(
          state.copyWith(
            isSubmitting: false,
            passwordError: t.errorWrongPassword,
          ),
        );
        return;
      case 'user-disabled':
        emit(state.copyWith(isSubmitting: false, error: t.errorUserDisabled));
        return;
      case 'too-many-requests':
        emit(
          state.copyWith(isSubmitting: false, error: t.errorTooManyRequests),
        );
        return;
      case 'invalid-credential':
        emit(
          state.copyWith(isSubmitting: false, error: t.errorInvalidCredential),
        );
        return;
      default:
        emit(state.copyWith(isSubmitting: false, error: t.errorGenericAuth));
        return;
    }
  }
}
