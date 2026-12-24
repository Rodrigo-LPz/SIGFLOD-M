import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_es.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('es'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In es, this message translates to:
  /// **'SIGFLOD'**
  String get appTitle;

  /// No description provided for @appSubtitle.
  ///
  /// In es, this message translates to:
  /// **'SIGFLOD ⁓ Logopedia'**
  String get appSubtitle;

  /// No description provided for @developedBy.
  ///
  /// In es, this message translates to:
  /// **'Desarrollado por Rodrigo López'**
  String get developedBy;

  /// No description provided for @portalTitle.
  ///
  /// In es, this message translates to:
  /// **'Portal de Gestión'**
  String get portalTitle;

  /// No description provided for @accessAs.
  ///
  /// In es, this message translates to:
  /// **'Acceder Como:'**
  String get accessAs;

  /// No description provided for @roleLogopeda.
  ///
  /// In es, this message translates to:
  /// **'Logopeda'**
  String get roleLogopeda;

  /// No description provided for @roleFamiliar.
  ///
  /// In es, this message translates to:
  /// **'Familiar'**
  String get roleFamiliar;

  /// No description provided for @createAccount.
  ///
  /// In es, this message translates to:
  /// **'Crear Cuenta'**
  String get createAccount;

  /// No description provided for @createAccountFutureNotice.
  ///
  /// In es, this message translates to:
  /// **'La creación de cuenta se implementará en una fase posterior.'**
  String get createAccountFutureNotice;

  /// No description provided for @emailLabel.
  ///
  /// In es, this message translates to:
  /// **'Correo electrónico'**
  String get emailLabel;

  /// No description provided for @emailHint.
  ///
  /// In es, this message translates to:
  /// **'Ingrese su correo electrónico...'**
  String get emailHint;

  /// No description provided for @passwordLabel.
  ///
  /// In es, this message translates to:
  /// **'Contraseña'**
  String get passwordLabel;

  /// No description provided for @passwordHint.
  ///
  /// In es, this message translates to:
  /// **'Ingrese su contraseña...'**
  String get passwordHint;

  /// No description provided for @acceptTerms.
  ///
  /// In es, this message translates to:
  /// **'Acepto los términos de servicio y política de privacidad.'**
  String get acceptTerms;

  /// No description provided for @accessButton.
  ///
  /// In es, this message translates to:
  /// **'Acceder'**
  String get accessButton;

  /// No description provided for @noAccountQuestion.
  ///
  /// In es, this message translates to:
  /// **'¿No tienes cuenta? Regístrate aquí.'**
  String get noAccountQuestion;

  /// No description provided for @errorEmailRequired.
  ///
  /// In es, this message translates to:
  /// **'El correo electrónico es obligatorio.'**
  String get errorEmailRequired;

  /// No description provided for @errorPasswordRequired.
  ///
  /// In es, this message translates to:
  /// **'La contraseña es obligatoria.'**
  String get errorPasswordRequired;

  /// No description provided for @errorInvalidEmail.
  ///
  /// In es, this message translates to:
  /// **'Introduce un correo electrónico válido.'**
  String get errorInvalidEmail;

  /// No description provided for @errorShortPassword.
  ///
  /// In es, this message translates to:
  /// **'La contraseña debe tener al menos 6 caracteres.'**
  String get errorShortPassword;

  /// No description provided for @errorTermsRequired.
  ///
  /// In es, this message translates to:
  /// **'Debes aceptar los términos y la política de privacidad.'**
  String get errorTermsRequired;

  /// No description provided for @errorSessionMissing.
  ///
  /// In es, this message translates to:
  /// **'No se pudo obtener la sesión del usuario.'**
  String get errorSessionMissing;

  /// No description provided for @errorProfileNotFound.
  ///
  /// In es, this message translates to:
  /// **'No se encontró el perfil del usuario en el sistema.'**
  String get errorProfileNotFound;

  /// No description provided for @errorRoleMismatch.
  ///
  /// In es, this message translates to:
  /// **'Las credenciales no corresponden al perfil seleccionado.'**
  String get errorRoleMismatch;

  /// No description provided for @errorUnexpected.
  ///
  /// In es, this message translates to:
  /// **'Ha ocurrido un error inesperado. Inténtalo de nuevo.'**
  String get errorUnexpected;

  /// No description provided for @errorUserNotFound.
  ///
  /// In es, this message translates to:
  /// **'No existe una cuenta con este correo electrónico.'**
  String get errorUserNotFound;

  /// No description provided for @errorWrongPassword.
  ///
  /// In es, this message translates to:
  /// **'La contraseña introducida es incorrecta.'**
  String get errorWrongPassword;

  /// No description provided for @errorBadEmailFormat.
  ///
  /// In es, this message translates to:
  /// **'El formato del correo electrónico no es válido.'**
  String get errorBadEmailFormat;

  /// No description provided for @errorUserDisabled.
  ///
  /// In es, this message translates to:
  /// **'Esta cuenta ha sido deshabilitada.'**
  String get errorUserDisabled;

  /// No description provided for @errorTooManyRequests.
  ///
  /// In es, this message translates to:
  /// **'Demasiados intentos fallidos. Inténtalo más tarde.'**
  String get errorTooManyRequests;

  /// No description provided for @errorInvalidCredential.
  ///
  /// In es, this message translates to:
  /// **'Credenciales incorrectas. Verifica tu correo y contraseña.'**
  String get errorInvalidCredential;

  /// No description provided for @errorGenericAuth.
  ///
  /// In es, this message translates to:
  /// **'Error de autenticación. Inténtalo de nuevo.'**
  String get errorGenericAuth;

  /// No description provided for @welcome.
  ///
  /// In es, this message translates to:
  /// **'Bienvenido/a'**
  String get welcome;

  /// No description provided for @quickAccess.
  ///
  /// In es, this message translates to:
  /// **'Accesos Rápidos'**
  String get quickAccess;

  /// No description provided for @myPatients.
  ///
  /// In es, this message translates to:
  /// **'Mis Pacientes'**
  String get myPatients;

  /// No description provided for @templates.
  ///
  /// In es, this message translates to:
  /// **'Plantillas'**
  String get templates;

  /// No description provided for @newActivity.
  ///
  /// In es, this message translates to:
  /// **'Nueva Actividad'**
  String get newActivity;

  /// No description provided for @recommendedActivities.
  ///
  /// In es, this message translates to:
  /// **'Actividades Recomendadas'**
  String get recommendedActivities;

  /// No description provided for @noTemplatesAvailable.
  ///
  /// In es, this message translates to:
  /// **'Todavía no hay plantillas disponibles.'**
  String get noTemplatesAvailable;

  /// No description provided for @latestProgress.
  ///
  /// In es, this message translates to:
  /// **'Últimos Progresos'**
  String get latestProgress;

  /// No description provided for @noActivitiesYet.
  ///
  /// In es, this message translates to:
  /// **'Todavía no hay actividades registradas.'**
  String get noActivitiesYet;

  /// No description provided for @logoutTooltip.
  ///
  /// In es, this message translates to:
  /// **'Cerrar sesión'**
  String get logoutTooltip;

  /// No description provided for @patientsListTitle.
  ///
  /// In es, this message translates to:
  /// **'Lista de Pacientes'**
  String get patientsListTitle;

  /// No description provided for @patientSelectorTitle.
  ///
  /// In es, this message translates to:
  /// **'Seleccionar Paciente'**
  String get patientSelectorTitle;

  /// No description provided for @addPatient.
  ///
  /// In es, this message translates to:
  /// **'Añadir Paciente'**
  String get addPatient;

  /// No description provided for @searchPatient.
  ///
  /// In es, this message translates to:
  /// **'Buscar paciente'**
  String get searchPatient;

  /// No description provided for @searchPatientHint.
  ///
  /// In es, this message translates to:
  /// **'Buscar paciente...'**
  String get searchPatientHint;

  /// No description provided for @noPatientsRegistered.
  ///
  /// In es, this message translates to:
  /// **'Todavía no hay pacientes registrados.'**
  String get noPatientsRegistered;

  /// No description provided for @patientFileTitle.
  ///
  /// In es, this message translates to:
  /// **'Ficha del Paciente'**
  String get patientFileTitle;

  /// No description provided for @birthDateLabel.
  ///
  /// In es, this message translates to:
  /// **'Fecha de nacimiento'**
  String get birthDateLabel;

  /// No description provided for @initialDiagnosisLabel.
  ///
  /// In es, this message translates to:
  /// **'Diagnóstico Inicial'**
  String get initialDiagnosisLabel;

  /// No description provided for @noInitialDiagnosis.
  ///
  /// In es, this message translates to:
  /// **'Sin diagnóstico inicial'**
  String get noInitialDiagnosis;

  /// No description provided for @observationsLabel.
  ///
  /// In es, this message translates to:
  /// **'Observaciones'**
  String get observationsLabel;

  /// No description provided for @noObservations.
  ///
  /// In es, this message translates to:
  /// **'Sin observaciones registradas'**
  String get noObservations;

  /// No description provided for @addImage.
  ///
  /// In es, this message translates to:
  /// **'Añadir Imagen'**
  String get addImage;

  /// No description provided for @registerActivity.
  ///
  /// In es, this message translates to:
  /// **'Registrar Actividad'**
  String get registerActivity;

  /// No description provided for @editPatientFile.
  ///
  /// In es, this message translates to:
  /// **'Editar Ficha'**
  String get editPatientFile;

  /// No description provided for @imagesFutureNotice.
  ///
  /// In es, this message translates to:
  /// **'La gestión de imágenes se implementará en una fase posterior.'**
  String get imagesFutureNotice;

  /// No description provided for @activityHistory.
  ///
  /// In es, this message translates to:
  /// **'Historial de Actividades'**
  String get activityHistory;

  /// No description provided for @noActivitiesForPatient.
  ///
  /// In es, this message translates to:
  /// **'Este paciente todavía no tiene actividades registradas.'**
  String get noActivitiesForPatient;

  /// No description provided for @templatesTitle.
  ///
  /// In es, this message translates to:
  /// **'Plantillas'**
  String get templatesTitle;

  /// No description provided for @templateSelectorTitle.
  ///
  /// In es, this message translates to:
  /// **'Seleccionar Plantilla'**
  String get templateSelectorTitle;

  /// No description provided for @createNewActivity.
  ///
  /// In es, this message translates to:
  /// **'Crear/Añadir Nueva Actividad'**
  String get createNewActivity;

  /// No description provided for @availableTemplates.
  ///
  /// In es, this message translates to:
  /// **'Plantillas Disponibles'**
  String get availableTemplates;

  /// No description provided for @registerActivityTitle.
  ///
  /// In es, this message translates to:
  /// **'Registrar Actividad'**
  String get registerActivityTitle;

  /// No description provided for @patientSection.
  ///
  /// In es, this message translates to:
  /// **'Paciente'**
  String get patientSection;

  /// No description provided for @selectPatient.
  ///
  /// In es, this message translates to:
  /// **'Seleccionar Paciente'**
  String get selectPatient;

  /// No description provided for @noneSelectedPatient.
  ///
  /// In es, this message translates to:
  /// **'Ninguno seleccionado'**
  String get noneSelectedPatient;

  /// No description provided for @templateSection.
  ///
  /// In es, this message translates to:
  /// **'Plantilla'**
  String get templateSection;

  /// No description provided for @selectTemplate.
  ///
  /// In es, this message translates to:
  /// **'Seleccionar Plantilla'**
  String get selectTemplate;

  /// No description provided for @noneSelectedTemplate.
  ///
  /// In es, this message translates to:
  /// **'Ninguna seleccionada'**
  String get noneSelectedTemplate;

  /// No description provided for @configurationSection.
  ///
  /// In es, this message translates to:
  /// **'Configuración'**
  String get configurationSection;

  /// No description provided for @repetitionsLabel.
  ///
  /// In es, this message translates to:
  /// **'Nº de repeticiones'**
  String get repetitionsLabel;

  /// No description provided for @timeLabel.
  ///
  /// In es, this message translates to:
  /// **'Tiempo (min)'**
  String get timeLabel;

  /// No description provided for @guidedModeLabel.
  ///
  /// In es, this message translates to:
  /// **'Modo guiado'**
  String get guidedModeLabel;

  /// No description provided for @startActivity.
  ///
  /// In es, this message translates to:
  /// **'Iniciar Actividad'**
  String get startActivity;

  /// No description provided for @errorSelectPatient.
  ///
  /// In es, this message translates to:
  /// **'Selecciona un paciente para continuar.'**
  String get errorSelectPatient;

  /// No description provided for @errorSelectTemplate.
  ///
  /// In es, this message translates to:
  /// **'Selecciona una plantilla para continuar.'**
  String get errorSelectTemplate;

  /// No description provided for @activityRegistered.
  ///
  /// In es, this message translates to:
  /// **'Actividad registrada para {name}.'**
  String activityRegistered(Object name);

  /// No description provided for @repetitionsShort.
  ///
  /// In es, this message translates to:
  /// **'Repeticiones'**
  String get repetitionsShort;

  /// No description provided for @timeShort.
  ///
  /// In es, this message translates to:
  /// **'Tiempo'**
  String get timeShort;

  /// No description provided for @guidedShort.
  ///
  /// In es, this message translates to:
  /// **'Guiado'**
  String get guidedShort;

  /// No description provided for @yesShort.
  ///
  /// In es, this message translates to:
  /// **'Sí'**
  String get yesShort;

  /// No description provided for @noShort.
  ///
  /// In es, this message translates to:
  /// **'No'**
  String get noShort;

  /// No description provided for @editPatientTitle.
  ///
  /// In es, this message translates to:
  /// **'Editar Paciente'**
  String get editPatientTitle;

  /// No description provided for @registerPatientTitle.
  ///
  /// In es, this message translates to:
  /// **'Registrar Paciente'**
  String get registerPatientTitle;

  /// No description provided for @basicInfoSection.
  ///
  /// In es, this message translates to:
  /// **'Información Básica'**
  String get basicInfoSection;

  /// No description provided for @clinicalInfoSection.
  ///
  /// In es, this message translates to:
  /// **'Información Clínica'**
  String get clinicalInfoSection;

  /// No description provided for @firstNameLabel.
  ///
  /// In es, this message translates to:
  /// **'Nombre'**
  String get firstNameLabel;

  /// No description provided for @surnameLabel.
  ///
  /// In es, this message translates to:
  /// **'Apellidos'**
  String get surnameLabel;

  /// No description provided for @birthDateLabelField.
  ///
  /// In es, this message translates to:
  /// **'Fecha de nacimiento'**
  String get birthDateLabelField;

  /// No description provided for @birthDateHint.
  ///
  /// In es, this message translates to:
  /// **'Selecciona una fecha'**
  String get birthDateHint;

  /// No description provided for @diagnosisLabelField.
  ///
  /// In es, this message translates to:
  /// **'Diagnóstico inicial'**
  String get diagnosisLabelField;

  /// No description provided for @observationsLabelField.
  ///
  /// In es, this message translates to:
  /// **'Observaciones'**
  String get observationsLabelField;

  /// No description provided for @saveChanges.
  ///
  /// In es, this message translates to:
  /// **'Guardar Cambios'**
  String get saveChanges;

  /// No description provided for @savePatient.
  ///
  /// In es, this message translates to:
  /// **'Guardar Paciente'**
  String get savePatient;

  /// No description provided for @errorPatientRequiredFields.
  ///
  /// In es, this message translates to:
  /// **'Debe completar al menos nombre, apellidos y fecha de nacimiento.'**
  String get errorPatientRequiredFields;

  /// No description provided for @templateTypeTitle.
  ///
  /// In es, this message translates to:
  /// **'Tipo de Plantilla'**
  String get templateTypeTitle;

  /// No description provided for @templateTypeQuestion.
  ///
  /// In es, this message translates to:
  /// **'¿Qué tipo de actividad quieres crear?'**
  String get templateTypeQuestion;

  /// No description provided for @templateTypeComprehension.
  ///
  /// In es, this message translates to:
  /// **'Comprensión'**
  String get templateTypeComprehension;

  /// No description provided for @templateTypeMotor.
  ///
  /// In es, this message translates to:
  /// **'Motora'**
  String get templateTypeMotor;

  /// No description provided for @templateTypeVocabulary.
  ///
  /// In es, this message translates to:
  /// **'Vocabulario'**
  String get templateTypeVocabulary;

  /// No description provided for @templateTypePhonemes.
  ///
  /// In es, this message translates to:
  /// **'Fonemas / Pronunciación'**
  String get templateTypePhonemes;

  /// No description provided for @templateTypeSequences.
  ///
  /// In es, this message translates to:
  /// **'Secuencias'**
  String get templateTypeSequences;

  /// No description provided for @templateTypeCustom.
  ///
  /// In es, this message translates to:
  /// **'Personalizado'**
  String get templateTypeCustom;

  /// No description provided for @templateConfigTitle.
  ///
  /// In es, this message translates to:
  /// **'Plantilla: {type}'**
  String templateConfigTitle(Object type);

  /// No description provided for @basicConfigSection.
  ///
  /// In es, this message translates to:
  /// **'Configuración Básica'**
  String get basicConfigSection;

  /// No description provided for @templateNameLabel.
  ///
  /// In es, this message translates to:
  /// **'Nombre de la Plantilla'**
  String get templateNameLabel;

  /// No description provided for @objectiveLabel.
  ///
  /// In es, this message translates to:
  /// **'Objetivo'**
  String get objectiveLabel;

  /// No description provided for @recommendedAgeLabel.
  ///
  /// In es, this message translates to:
  /// **'Edad Recomendada'**
  String get recommendedAgeLabel;

  /// No description provided for @levelLabel.
  ///
  /// In es, this message translates to:
  /// **'Nivel'**
  String get levelLabel;

  /// No description provided for @levelInitial.
  ///
  /// In es, this message translates to:
  /// **'Inicial'**
  String get levelInitial;

  /// No description provided for @levelMedium.
  ///
  /// In es, this message translates to:
  /// **'Medio'**
  String get levelMedium;

  /// No description provided for @levelAdvanced.
  ///
  /// In es, this message translates to:
  /// **'Avanzado'**
  String get levelAdvanced;

  /// No description provided for @templateObservationsLabel.
  ///
  /// In es, this message translates to:
  /// **'Observaciones'**
  String get templateObservationsLabel;

  /// No description provided for @continueButton.
  ///
  /// In es, this message translates to:
  /// **'Continuar'**
  String get continueButton;

  /// No description provided for @errorTemplateRequiredFields.
  ///
  /// In es, this message translates to:
  /// **'Debe completar al menos nombre, objetivo y edad recomendada.'**
  String get errorTemplateRequiredFields;

  /// No description provided for @wordsTitle.
  ///
  /// In es, this message translates to:
  /// **'Palabras'**
  String get wordsTitle;

  /// No description provided for @noWordsYet.
  ///
  /// In es, this message translates to:
  /// **'Todavía no se han añadido palabras.'**
  String get noWordsYet;

  /// No description provided for @addNewWord.
  ///
  /// In es, this message translates to:
  /// **'Añadir nueva palabra'**
  String get addNewWord;

  /// No description provided for @newWordLabel.
  ///
  /// In es, this message translates to:
  /// **'Escriba una nueva palabra'**
  String get newWordLabel;

  /// No description provided for @newWordHint.
  ///
  /// In es, this message translates to:
  /// **'Escriba una palabra...'**
  String get newWordHint;

  /// No description provided for @addWordButton.
  ///
  /// In es, this message translates to:
  /// **'Añadir Palabra'**
  String get addWordButton;

  /// No description provided for @errorEmptyWord.
  ///
  /// In es, this message translates to:
  /// **'Debe escribir una palabra antes de añadirla.'**
  String get errorEmptyWord;

  /// No description provided for @errorDuplicatedWord.
  ///
  /// In es, this message translates to:
  /// **'Esa palabra ya está añadida en la plantilla.'**
  String get errorDuplicatedWord;

  /// No description provided for @errorTemplateMissing.
  ///
  /// In es, this message translates to:
  /// **'No se pudo recuperar la plantilla base.'**
  String get errorTemplateMissing;

  /// No description provided for @errorEmptyWordList.
  ///
  /// In es, this message translates to:
  /// **'Debe añadir al menos una palabra a la plantilla.'**
  String get errorEmptyWordList;

  /// No description provided for @finalSettingsTitle.
  ///
  /// In es, this message translates to:
  /// **'Ajustes Finales'**
  String get finalSettingsTitle;

  /// No description provided for @repetitionsSetting.
  ///
  /// In es, this message translates to:
  /// **'Nº de Repeticiones'**
  String get repetitionsSetting;

  /// No description provided for @guidedModeSetting.
  ///
  /// In es, this message translates to:
  /// **'Modo Guiado'**
  String get guidedModeSetting;

  /// No description provided for @timeLimitSetting.
  ///
  /// In es, this message translates to:
  /// **'Tiempo Límite (min)'**
  String get timeLimitSetting;

  /// No description provided for @soundsSetting.
  ///
  /// In es, this message translates to:
  /// **'Sonidos'**
  String get soundsSetting;

  /// No description provided for @feedbackSetting.
  ///
  /// In es, this message translates to:
  /// **'Retroalimentación'**
  String get feedbackSetting;

  /// No description provided for @positiveReinforcementSetting.
  ///
  /// In es, this message translates to:
  /// **'Refuerzo Positivo'**
  String get positiveReinforcementSetting;

  /// No description provided for @previewButton.
  ///
  /// In es, this message translates to:
  /// **'Previsualizar'**
  String get previewButton;

  /// No description provided for @errorTemplateConfigMissing.
  ///
  /// In es, this message translates to:
  /// **'No se pudo recuperar la plantilla configurada.'**
  String get errorTemplateConfigMissing;

  /// No description provided for @previewTitle.
  ///
  /// In es, this message translates to:
  /// **'Previsualización'**
  String get previewTitle;

  /// No description provided for @activityPreviewTitle.
  ///
  /// In es, this message translates to:
  /// **'Previsualización de Actividad'**
  String get activityPreviewTitle;

  /// No description provided for @errorPreviewTemplateMissing.
  ///
  /// In es, this message translates to:
  /// **'No se pudo cargar la plantilla para la previsualización.'**
  String get errorPreviewTemplateMissing;

  /// No description provided for @backToTemplates.
  ///
  /// In es, this message translates to:
  /// **'Volver a Plantillas'**
  String get backToTemplates;

  /// No description provided for @backToActivity.
  ///
  /// In es, this message translates to:
  /// **'Volver a la Actividad'**
  String get backToActivity;

  /// No description provided for @typeLabel.
  ///
  /// In es, this message translates to:
  /// **'Tipo'**
  String get typeLabel;

  /// No description provided for @repeatWordsLabel.
  ///
  /// In es, this message translates to:
  /// **'Repite las palabras:'**
  String get repeatWordsLabel;

  /// No description provided for @noWordsInTemplate.
  ///
  /// In es, this message translates to:
  /// **'La plantilla no contiene palabras.'**
  String get noWordsInTemplate;

  /// No description provided for @closePreview.
  ///
  /// In es, this message translates to:
  /// **'Cerrar Previsualización'**
  String get closePreview;

  /// No description provided for @saveButton.
  ///
  /// In es, this message translates to:
  /// **'Guardar'**
  String get saveButton;

  /// No description provided for @attendanceSection.
  ///
  /// In es, this message translates to:
  /// **'Asistencia'**
  String get attendanceSection;

  /// No description provided for @attendedToggle.
  ///
  /// In es, this message translates to:
  /// **'Asistió'**
  String get attendedToggle;

  /// No description provided for @absentToggle.
  ///
  /// In es, this message translates to:
  /// **'Ausente'**
  String get absentToggle;

  /// No description provided for @appointmentDateLabel.
  ///
  /// In es, this message translates to:
  /// **'Fecha de la Cita'**
  String get appointmentDateLabel;

  /// No description provided for @appointmentDateHint.
  ///
  /// In es, this message translates to:
  /// **'Selecciona una fecha'**
  String get appointmentDateHint;

  /// No description provided for @appointmentScheduleLabel.
  ///
  /// In es, this message translates to:
  /// **'Horario'**
  String get appointmentScheduleLabel;

  /// No description provided for @startTimeLabel.
  ///
  /// In es, this message translates to:
  /// **'Desde'**
  String get startTimeLabel;

  /// No description provided for @endTimeLabel.
  ///
  /// In es, this message translates to:
  /// **'Hasta'**
  String get endTimeLabel;

  /// No description provided for @selectTimeHint.
  ///
  /// In es, this message translates to:
  /// **'Selecciona hora'**
  String get selectTimeHint;

  /// No description provided for @registerAbsence.
  ///
  /// In es, this message translates to:
  /// **'Registrar Ausencia'**
  String get registerAbsence;

  /// No description provided for @absenceRegistered.
  ///
  /// In es, this message translates to:
  /// **'Ausencia registrada para {name}.'**
  String absenceRegistered(Object name);

  /// No description provided for @errorMissingAppointmentDate.
  ///
  /// In es, this message translates to:
  /// **'Selecciona la fecha de la cita.'**
  String get errorMissingAppointmentDate;

  /// No description provided for @errorMissingStartTime.
  ///
  /// In es, this message translates to:
  /// **'Selecciona la hora de inicio.'**
  String get errorMissingStartTime;

  /// No description provided for @errorMissingEndTime.
  ///
  /// In es, this message translates to:
  /// **'Selecciona la hora de fin.'**
  String get errorMissingEndTime;

  /// No description provided for @errorInvalidSchedule.
  ///
  /// In es, this message translates to:
  /// **'La hora de inicio debe ser anterior a la hora de fin.'**
  String get errorInvalidSchedule;

  /// No description provided for @absentBadge.
  ///
  /// In es, this message translates to:
  /// **'Ausencia'**
  String get absentBadge;

  /// No description provided for @attendedBadge.
  ///
  /// In es, this message translates to:
  /// **'Asistencia'**
  String get attendedBadge;

  /// No description provided for @exportFullReport.
  ///
  /// In es, this message translates to:
  /// **'Exportar Informe Completo'**
  String get exportFullReport;

  /// No description provided for @exportRangeReport.
  ///
  /// In es, this message translates to:
  /// **'Exportar Informe por Fechas'**
  String get exportRangeReport;

  /// No description provided for @rangeReportTitle.
  ///
  /// In es, this message translates to:
  /// **'Informe por Fechas'**
  String get rangeReportTitle;

  /// No description provided for @rangeStartLabel.
  ///
  /// In es, this message translates to:
  /// **'Desde'**
  String get rangeStartLabel;

  /// No description provided for @rangeEndLabel.
  ///
  /// In es, this message translates to:
  /// **'Hasta'**
  String get rangeEndLabel;

  /// No description provided for @rangePickHint.
  ///
  /// In es, this message translates to:
  /// **'Selecciona una fecha'**
  String get rangePickHint;

  /// No description provided for @generateReport.
  ///
  /// In es, this message translates to:
  /// **'Generar Informe'**
  String get generateReport;

  /// No description provided for @errorMissingRangeStart.
  ///
  /// In es, this message translates to:
  /// **'Selecciona la fecha de inicio.'**
  String get errorMissingRangeStart;

  /// No description provided for @errorMissingRangeEnd.
  ///
  /// In es, this message translates to:
  /// **'Selecciona la fecha de fin.'**
  String get errorMissingRangeEnd;

  /// No description provided for @errorInvalidRange.
  ///
  /// In es, this message translates to:
  /// **'La fecha de inicio debe ser anterior o igual a la fecha de fin.'**
  String get errorInvalidRange;

  /// No description provided for @errorNoActivitiesInRange.
  ///
  /// In es, this message translates to:
  /// **'No hay actividades registradas en el rango seleccionado.'**
  String get errorNoActivitiesInRange;

  /// No description provided for @noPatientsFound.
  ///
  /// In es, this message translates to:
  /// **'Ningún paciente coincide con la búsqueda.'**
  String get noPatientsFound;

  /// No description provided for @errorInvalidNameChar.
  ///
  /// In es, this message translates to:
  /// **'Solo se admiten letras, espacios, guiones y apóstrofes.'**
  String get errorInvalidNameChar;

  /// No description provided for @errorInvalidTemplateNameChar.
  ///
  /// In es, this message translates to:
  /// **'Solo se admiten letras, números, espacios, guiones y guiones bajos.'**
  String get errorInvalidTemplateNameChar;

  /// No description provided for @errorInvalidAgeChar.
  ///
  /// In es, this message translates to:
  /// **'Solo se admiten números y guiones para indicar el rango.'**
  String get errorInvalidAgeChar;

  /// No description provided for @errorInvalidAgeFormat.
  ///
  /// In es, this message translates to:
  /// **'Introduzca una edad válida (comprendida entre 0 y 99 años) o un rango permitido (p. ej. 5-8). No se admiten más de 2 dígitos por cifra antes y después del guion.'**
  String get errorInvalidAgeFormat;

  /// No description provided for @recommendedAgeHint.
  ///
  /// In es, this message translates to:
  /// **'Ej.: 5-8'**
  String get recommendedAgeHint;

  /// No description provided for @deletePatient.
  ///
  /// In es, this message translates to:
  /// **'Eliminar Paciente'**
  String get deletePatient;

  /// No description provided for @deleteTemplate.
  ///
  /// In es, this message translates to:
  /// **'Eliminar Plantilla'**
  String get deleteTemplate;

  /// No description provided for @confirmDeletePatientTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Eliminar paciente?'**
  String get confirmDeletePatientTitle;

  /// No description provided for @confirmDeletePatientMessage.
  ///
  /// In es, this message translates to:
  /// **'Esta acción eliminará al paciente y todas sus actividades registradas. No se puede deshacer.'**
  String get confirmDeletePatientMessage;

  /// No description provided for @confirmDeleteTemplateTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Eliminar plantilla?'**
  String get confirmDeleteTemplateTitle;

  /// No description provided for @confirmDeleteTemplateMessage.
  ///
  /// In es, this message translates to:
  /// **'Esta acción eliminará la plantilla, pero las actividades de los pacientes que la hayan utilizado se conservarán en su historial. No se puede deshacer.'**
  String get confirmDeleteTemplateMessage;

  /// No description provided for @cancelAction.
  ///
  /// In es, this message translates to:
  /// **'Cancelar'**
  String get cancelAction;

  /// No description provided for @confirmAction.
  ///
  /// In es, this message translates to:
  /// **'Eliminar'**
  String get confirmAction;

  /// No description provided for @patientDeleted.
  ///
  /// In es, this message translates to:
  /// **'Paciente eliminado correctamente.'**
  String get patientDeleted;

  /// No description provided for @templateDeleted.
  ///
  /// In es, this message translates to:
  /// **'Plantilla eliminada correctamente.'**
  String get templateDeleted;

  /// No description provided for @editTemplateTitle.
  ///
  /// In es, this message translates to:
  /// **'Editar Plantilla'**
  String get editTemplateTitle;

  /// No description provided for @editTemplate.
  ///
  /// In es, this message translates to:
  /// **'Editar Plantilla'**
  String get editTemplate;

  /// No description provided for @createAccountTitle.
  ///
  /// In es, this message translates to:
  /// **'Crear Cuenta'**
  String get createAccountTitle;

  /// No description provided for @createAccountSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Acceso para familiares'**
  String get createAccountSubtitle;

  /// No description provided for @firstNameRegisterLabel.
  ///
  /// In es, this message translates to:
  /// **'Nombre'**
  String get firstNameRegisterLabel;

  /// No description provided for @firstNameRegisterHint.
  ///
  /// In es, this message translates to:
  /// **'Ingrese su nombre...'**
  String get firstNameRegisterHint;

  /// No description provided for @firstSurnameLabel.
  ///
  /// In es, this message translates to:
  /// **'Primer apellido'**
  String get firstSurnameLabel;

  /// No description provided for @firstSurnameHint.
  ///
  /// In es, this message translates to:
  /// **'Ingrese su primer apellido...'**
  String get firstSurnameHint;

  /// No description provided for @secondSurnameLabel.
  ///
  /// In es, this message translates to:
  /// **'Segundo apellido'**
  String get secondSurnameLabel;

  /// No description provided for @secondSurnameHint.
  ///
  /// In es, this message translates to:
  /// **'Ingrese su segundo apellido...'**
  String get secondSurnameHint;

  /// No description provided for @confirmPasswordLabel.
  ///
  /// In es, this message translates to:
  /// **'Confirmar contraseña'**
  String get confirmPasswordLabel;

  /// No description provided for @confirmPasswordHint.
  ///
  /// In es, this message translates to:
  /// **'Ingrese nuevamente su contraseña...'**
  String get confirmPasswordHint;

  /// No description provided for @invitationCodeLabel.
  ///
  /// In es, this message translates to:
  /// **'Código de invitación del paciente'**
  String get invitationCodeLabel;

  /// No description provided for @invitationCodeHint.
  ///
  /// In es, this message translates to:
  /// **'Ej.: A3X9-B2K7'**
  String get invitationCodeHint;

  /// No description provided for @registerButton.
  ///
  /// In es, this message translates to:
  /// **'Registrarse'**
  String get registerButton;

  /// No description provided for @alreadyHaveAccount.
  ///
  /// In es, this message translates to:
  /// **'¿Ya tienes cuenta? Inicia sesión.'**
  String get alreadyHaveAccount;

  /// No description provided for @errorAllFieldsRequired.
  ///
  /// In es, this message translates to:
  /// **'Debes completar todos los campos.'**
  String get errorAllFieldsRequired;

  /// No description provided for @errorPasswordMismatch.
  ///
  /// In es, this message translates to:
  /// **'Las contraseñas no coinciden.'**
  String get errorPasswordMismatch;

  /// No description provided for @errorEmailInUse.
  ///
  /// In es, this message translates to:
  /// **'Ya existe una cuenta con este correo electrónico.'**
  String get errorEmailInUse;

  /// No description provided for @errorWeakPassword.
  ///
  /// In es, this message translates to:
  /// **'La contraseña es demasiado débil.'**
  String get errorWeakPassword;

  /// No description provided for @errorInvitationNotFound.
  ///
  /// In es, this message translates to:
  /// **'El código de invitación no es válido o ya fue utilizado.'**
  String get errorInvitationNotFound;

  /// No description provided for @errorInvitationFormat.
  ///
  /// In es, this message translates to:
  /// **'El código debe tener el formato AAAA-AAAA (letras y números).'**
  String get errorInvitationFormat;

  /// No description provided for @errorPatientNotFound.
  ///
  /// In es, this message translates to:
  /// **'El paciente asociado a la invitación no existe.'**
  String get errorPatientNotFound;

  /// No description provided for @registrationSuccessTitle.
  ///
  /// In es, this message translates to:
  /// **'Cuenta creada correctamente'**
  String get registrationSuccessTitle;

  /// No description provided for @registrationSuccessMessage.
  ///
  /// In es, this message translates to:
  /// **'Te hemos enviado un correo de verificación. Revísalo para activar tu cuenta antes de iniciar sesión.'**
  String get registrationSuccessMessage;

  /// No description provided for @continueAction.
  ///
  /// In es, this message translates to:
  /// **'Continuar'**
  String get continueAction;

  /// No description provided for @emailNotVerifiedTitle.
  ///
  /// In es, this message translates to:
  /// **'Verifica tu correo electrónico'**
  String get emailNotVerifiedTitle;

  /// No description provided for @emailNotVerifiedMessage.
  ///
  /// In es, this message translates to:
  /// **'Antes de continuar, abre el enlace que te hemos enviado por correo y vuelve a intentarlo.'**
  String get emailNotVerifiedMessage;

  /// No description provided for @resendVerification.
  ///
  /// In es, this message translates to:
  /// **'Reenviar Correo de Verificación'**
  String get resendVerification;

  /// No description provided for @verificationSent.
  ///
  /// In es, this message translates to:
  /// **'Correo de verificación reenviado.'**
  String get verificationSent;

  /// No description provided for @checkAgainButton.
  ///
  /// In es, this message translates to:
  /// **'Ya he Verificado'**
  String get checkAgainButton;

  /// No description provided for @generateInvitationCode.
  ///
  /// In es, this message translates to:
  /// **'Generar Código de Invitación'**
  String get generateInvitationCode;

  /// No description provided for @invitationCodeGeneratedTitle.
  ///
  /// In es, this message translates to:
  /// **'Código Generado'**
  String get invitationCodeGeneratedTitle;

  /// No description provided for @invitationCodeGeneratedMessage.
  ///
  /// In es, this message translates to:
  /// **'Entrégale este código al familiar para que pueda registrarse. Solo se puede usar una vez.'**
  String get invitationCodeGeneratedMessage;

  /// No description provided for @copyCodeAction.
  ///
  /// In es, this message translates to:
  /// **'Copiar Código'**
  String get copyCodeAction;

  /// No description provided for @codeCopiedSnack.
  ///
  /// In es, this message translates to:
  /// **'Código copiado al portapapeles.'**
  String get codeCopiedSnack;

  /// No description provided for @choosePhotoSource.
  ///
  /// In es, this message translates to:
  /// **'¿Cómo quieres añadir la foto?'**
  String get choosePhotoSource;

  /// No description provided for @photoFromGallery.
  ///
  /// In es, this message translates to:
  /// **'Elegir de la Galería'**
  String get photoFromGallery;

  /// No description provided for @photoFromCamera.
  ///
  /// In es, this message translates to:
  /// **'Hacer una Foto'**
  String get photoFromCamera;

  /// No description provided for @removePhoto.
  ///
  /// In es, this message translates to:
  /// **'Quitar Foto'**
  String get removePhoto;

  /// No description provided for @changePhoto.
  ///
  /// In es, this message translates to:
  /// **'Cambiar Foto'**
  String get changePhoto;

  /// No description provided for @confirmRemovePhotoTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Quitar la foto?'**
  String get confirmRemovePhotoTitle;

  /// No description provided for @confirmRemovePhotoMessage.
  ///
  /// In es, this message translates to:
  /// **'La foto actual del paciente se eliminará. Podrás añadir otra cuando quieras.'**
  String get confirmRemovePhotoMessage;

  /// No description provided for @photoUpdated.
  ///
  /// In es, this message translates to:
  /// **'Foto actualizada correctamente.'**
  String get photoUpdated;

  /// No description provided for @photoRemoved.
  ///
  /// In es, this message translates to:
  /// **'Foto eliminada correctamente.'**
  String get photoRemoved;

  /// Mensaje mostrado cuando falla la subida de la foto del paciente a Storage.
  ///
  /// In es, this message translates to:
  /// **'Error al subir la foto. Inténtalo de nuevo.'**
  String get errorPhotoUploadFailed;

  /// No description provided for @phonemeTypeSimple.
  ///
  /// In es, this message translates to:
  /// **'Simple'**
  String get phonemeTypeSimple;

  /// No description provided for @phonemeTypeMultiple.
  ///
  /// In es, this message translates to:
  /// **'Múltiple'**
  String get phonemeTypeMultiple;

  /// No description provided for @phonemeTypeBlend.
  ///
  /// In es, this message translates to:
  /// **'Sinfón'**
  String get phonemeTypeBlend;

  /// No description provided for @phonemePositionInitial.
  ///
  /// In es, this message translates to:
  /// **'Inicial'**
  String get phonemePositionInitial;

  /// No description provided for @phonemePositionMiddle.
  ///
  /// In es, this message translates to:
  /// **'Media'**
  String get phonemePositionMiddle;

  /// No description provided for @phonemePositionFinal.
  ///
  /// In es, this message translates to:
  /// **'Final'**
  String get phonemePositionFinal;

  /// No description provided for @phonemePositionBlend.
  ///
  /// In es, this message translates to:
  /// **'Trabada'**
  String get phonemePositionBlend;

  /// No description provided for @motorGroupLips.
  ///
  /// In es, this message translates to:
  /// **'Labios'**
  String get motorGroupLips;

  /// No description provided for @motorGroupTongue.
  ///
  /// In es, this message translates to:
  /// **'Lengua'**
  String get motorGroupTongue;

  /// No description provided for @motorGroupCheeks.
  ///
  /// In es, this message translates to:
  /// **'Mejillas'**
  String get motorGroupCheeks;

  /// No description provided for @motorGroupJaw.
  ///
  /// In es, this message translates to:
  /// **'Mandíbula'**
  String get motorGroupJaw;

  /// No description provided for @motorGroupPalate.
  ///
  /// In es, this message translates to:
  /// **'Paladar'**
  String get motorGroupPalate;

  /// No description provided for @motorGroupBreath.
  ///
  /// In es, this message translates to:
  /// **'Soplo'**
  String get motorGroupBreath;

  /// No description provided for @comprehensionModalityReading.
  ///
  /// In es, this message translates to:
  /// **'Lectora'**
  String get comprehensionModalityReading;

  /// No description provided for @comprehensionModalityListening.
  ///
  /// In es, this message translates to:
  /// **'Auditiva'**
  String get comprehensionModalityListening;

  /// No description provided for @vocabularyModeNaming.
  ///
  /// In es, this message translates to:
  /// **'Denominación'**
  String get vocabularyModeNaming;

  /// No description provided for @vocabularyModeRiddle.
  ///
  /// In es, this message translates to:
  /// **'Adivinanza'**
  String get vocabularyModeRiddle;

  /// No description provided for @vocabularyModeCategorization.
  ///
  /// In es, this message translates to:
  /// **'Categorización'**
  String get vocabularyModeCategorization;

  /// No description provided for @customItemEditorTitleNew.
  ///
  /// In es, this message translates to:
  /// **'Nuevo Elemento'**
  String get customItemEditorTitleNew;

  /// No description provided for @customItemEditorTitleEdit.
  ///
  /// In es, this message translates to:
  /// **'Editar Elemento'**
  String get customItemEditorTitleEdit;

  /// No description provided for @customItemTextLabel.
  ///
  /// In es, this message translates to:
  /// **'Texto del elemento'**
  String get customItemTextLabel;

  /// No description provided for @customItemTextHint.
  ///
  /// In es, this message translates to:
  /// **'Introduce el texto que verá el paciente'**
  String get customItemTextHint;

  /// No description provided for @customItemSectionImage.
  ///
  /// In es, this message translates to:
  /// **'Imagen'**
  String get customItemSectionImage;

  /// No description provided for @customItemSectionAudio.
  ///
  /// In es, this message translates to:
  /// **'Audio'**
  String get customItemSectionAudio;

  /// No description provided for @customItemSectionVideo.
  ///
  /// In es, this message translates to:
  /// **'Vídeo'**
  String get customItemSectionVideo;

  /// No description provided for @customItemAddImage.
  ///
  /// In es, this message translates to:
  /// **'Añadir imagen'**
  String get customItemAddImage;

  /// No description provided for @customItemChangeImage.
  ///
  /// In es, this message translates to:
  /// **'Cambiar imagen'**
  String get customItemChangeImage;

  /// No description provided for @customItemRemoveImage.
  ///
  /// In es, this message translates to:
  /// **'Eliminar imagen'**
  String get customItemRemoveImage;

  /// No description provided for @customItemAddAudio.
  ///
  /// In es, this message translates to:
  /// **'Añadir audio'**
  String get customItemAddAudio;

  /// No description provided for @customItemChangeAudio.
  ///
  /// In es, this message translates to:
  /// **'Cambiar audio'**
  String get customItemChangeAudio;

  /// No description provided for @customItemRemoveAudio.
  ///
  /// In es, this message translates to:
  /// **'Eliminar audio'**
  String get customItemRemoveAudio;

  /// No description provided for @customItemAddVideo.
  ///
  /// In es, this message translates to:
  /// **'Añadir vídeo'**
  String get customItemAddVideo;

  /// No description provided for @customItemChangeVideo.
  ///
  /// In es, this message translates to:
  /// **'Cambiar vídeo'**
  String get customItemChangeVideo;

  /// No description provided for @customItemRemoveVideo.
  ///
  /// In es, this message translates to:
  /// **'Eliminar vídeo'**
  String get customItemRemoveVideo;

  /// No description provided for @customItemSaveButton.
  ///
  /// In es, this message translates to:
  /// **'Guardar Elemento'**
  String get customItemSaveButton;

  /// No description provided for @customItemImagePreview.
  ///
  /// In es, this message translates to:
  /// **'Imagen seleccionada'**
  String get customItemImagePreview;

  /// No description provided for @customItemAudioPreview.
  ///
  /// In es, this message translates to:
  /// **'Audio seleccionado'**
  String get customItemAudioPreview;

  /// No description provided for @customItemVideoPreview.
  ///
  /// In es, this message translates to:
  /// **'Vídeo seleccionado'**
  String get customItemVideoPreview;

  /// No description provided for @customItemErrorEmptyText.
  ///
  /// In es, this message translates to:
  /// **'El texto del elemento no puede estar vacío.'**
  String get customItemErrorEmptyText;

  /// No description provided for @customItemConfirmRemoveImageTitle.
  ///
  /// In es, this message translates to:
  /// **'Eliminar imagen'**
  String get customItemConfirmRemoveImageTitle;

  /// No description provided for @customItemConfirmRemoveImageMessage.
  ///
  /// In es, this message translates to:
  /// **'¿Seguro que quieres eliminar la imagen de este elemento?'**
  String get customItemConfirmRemoveImageMessage;

  /// No description provided for @customItemConfirmRemoveAudioTitle.
  ///
  /// In es, this message translates to:
  /// **'Eliminar audio'**
  String get customItemConfirmRemoveAudioTitle;

  /// No description provided for @customItemConfirmRemoveAudioMessage.
  ///
  /// In es, this message translates to:
  /// **'¿Seguro que quieres eliminar el audio de este elemento?'**
  String get customItemConfirmRemoveAudioMessage;

  /// No description provided for @customItemConfirmRemoveVideoTitle.
  ///
  /// In es, this message translates to:
  /// **'Eliminar vídeo'**
  String get customItemConfirmRemoveVideoTitle;

  /// No description provided for @customItemConfirmRemoveVideoMessage.
  ///
  /// In es, this message translates to:
  /// **'¿Seguro que quieres eliminar el vídeo de este elemento?'**
  String get customItemConfirmRemoveVideoMessage;

  /// No description provided for @customContentTitle.
  ///
  /// In es, this message translates to:
  /// **'Contenido de la Plantilla'**
  String get customContentTitle;

  /// No description provided for @customContentEmpty.
  ///
  /// In es, this message translates to:
  /// **'Todavía no has añadido ningún elemento.'**
  String get customContentEmpty;

  /// No description provided for @customContentEmptyHint.
  ///
  /// In es, this message translates to:
  /// **'Pulsa el botón para crear el primero.'**
  String get customContentEmptyHint;

  /// No description provided for @customContentAddItem.
  ///
  /// In es, this message translates to:
  /// **'Añadir Elemento'**
  String get customContentAddItem;

  /// No description provided for @customContentItemsCount.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =0{Sin elementos} =1{1 elemento} other{{count} elementos}}'**
  String customContentItemsCount(int count);

  /// No description provided for @customContentReorderHint.
  ///
  /// In es, this message translates to:
  /// **'Mantén pulsado un elemento y arrástralo para reordenar la lista.'**
  String get customContentReorderHint;

  /// No description provided for @customContentConfirmRemoveItemTitle.
  ///
  /// In es, this message translates to:
  /// **'Eliminar elemento'**
  String get customContentConfirmRemoveItemTitle;

  /// No description provided for @customContentConfirmRemoveItemMessage.
  ///
  /// In es, this message translates to:
  /// **'¿Seguro que quieres eliminar este elemento de la plantilla?'**
  String get customContentConfirmRemoveItemMessage;

  /// No description provided for @customContentErrorEmpty.
  ///
  /// In es, this message translates to:
  /// **'Debes añadir al menos un elemento antes de continuar.'**
  String get customContentErrorEmpty;

  /// No description provided for @customContentContinueButton.
  ///
  /// In es, this message translates to:
  /// **'Continuar a los ajustes'**
  String get customContentContinueButton;

  /// No description provided for @customItemBadgeImage.
  ///
  /// In es, this message translates to:
  /// **'Imagen'**
  String get customItemBadgeImage;

  /// No description provided for @customItemBadgeAudio.
  ///
  /// In es, this message translates to:
  /// **'Audio'**
  String get customItemBadgeAudio;

  /// No description provided for @customItemBadgeVideo.
  ///
  /// In es, this message translates to:
  /// **'Vídeo'**
  String get customItemBadgeVideo;

  /// No description provided for @mediaViewerClose.
  ///
  /// In es, this message translates to:
  /// **'Cerrar'**
  String get mediaViewerClose;

  /// No description provided for @mediaViewerImageTitle.
  ///
  /// In es, this message translates to:
  /// **'Vista previa de imagen'**
  String get mediaViewerImageTitle;

  /// No description provided for @mediaViewerAudioTitle.
  ///
  /// In es, this message translates to:
  /// **'Reproductor de audio'**
  String get mediaViewerAudioTitle;

  /// No description provided for @mediaViewerVideoTitle.
  ///
  /// In es, this message translates to:
  /// **'Reproductor de vídeo'**
  String get mediaViewerVideoTitle;

  /// No description provided for @mediaViewerImageHint.
  ///
  /// In es, this message translates to:
  /// **'Pellizca para ampliar o reducir la imagen.'**
  String get mediaViewerImageHint;

  /// No description provided for @mediaViewerAudioPlay.
  ///
  /// In es, this message translates to:
  /// **'Reproducir'**
  String get mediaViewerAudioPlay;

  /// No description provided for @mediaViewerAudioPause.
  ///
  /// In es, this message translates to:
  /// **'Pausar'**
  String get mediaViewerAudioPause;

  /// No description provided for @mediaViewerErrorLoad.
  ///
  /// In es, this message translates to:
  /// **'No se pudo cargar el archivo. Inténtalo de nuevo.'**
  String get mediaViewerErrorLoad;

  /// No description provided for @mediaViewerSkipBack.
  ///
  /// In es, this message translates to:
  /// **'Retroceder 10 segundos'**
  String get mediaViewerSkipBack;

  /// No description provided for @mediaViewerSkipForward.
  ///
  /// In es, this message translates to:
  /// **'Avanzar 10 segundos'**
  String get mediaViewerSkipForward;

  /// No description provided for @mediaViewerSpeed.
  ///
  /// In es, this message translates to:
  /// **'Velocidad de reproducción'**
  String get mediaViewerSpeed;

  /// No description provided for @mediaViewerSpeedCurrent.
  ///
  /// In es, this message translates to:
  /// **'{speed}x'**
  String mediaViewerSpeedCurrent(String speed);

  /// No description provided for @genderLabel.
  ///
  /// In es, this message translates to:
  /// **'Género'**
  String get genderLabel;

  /// No description provided for @genderMale.
  ///
  /// In es, this message translates to:
  /// **'Masculino'**
  String get genderMale;

  /// No description provided for @genderFemale.
  ///
  /// In es, this message translates to:
  /// **'Femenino'**
  String get genderFemale;

  /// No description provided for @errorGenderRequired.
  ///
  /// In es, this message translates to:
  /// **'Debes seleccionar un género.'**
  String get errorGenderRequired;

  /// No description provided for @phoneSectionTitle.
  ///
  /// In es, this message translates to:
  /// **'Teléfono(s) de Contacto'**
  String get phoneSectionTitle;

  /// No description provided for @phoneNumberLabel.
  ///
  /// In es, this message translates to:
  /// **'Número de teléfono'**
  String get phoneNumberLabel;

  /// No description provided for @phoneNumberHint.
  ///
  /// In es, this message translates to:
  /// **'Ej.: 600 123 456'**
  String get phoneNumberHint;

  /// No description provided for @phoneOwnerLabel.
  ///
  /// In es, this message translates to:
  /// **'¿A quién pertenece el teléfono?'**
  String get phoneOwnerLabel;

  /// No description provided for @phoneOwnerPatient.
  ///
  /// In es, this message translates to:
  /// **'Paciente'**
  String get phoneOwnerPatient;

  /// No description provided for @phoneOwnerMother.
  ///
  /// In es, this message translates to:
  /// **'Madre'**
  String get phoneOwnerMother;

  /// No description provided for @phoneOwnerFather.
  ///
  /// In es, this message translates to:
  /// **'Padre'**
  String get phoneOwnerFather;

  /// No description provided for @phoneOwnerGuardian.
  ///
  /// In es, this message translates to:
  /// **'Tutor/a'**
  String get phoneOwnerGuardian;

  /// No description provided for @phoneOwnerSibling.
  ///
  /// In es, this message translates to:
  /// **'Hermano/a'**
  String get phoneOwnerSibling;

  /// No description provided for @phoneOwnerGrandparent.
  ///
  /// In es, this message translates to:
  /// **'Abuelo/a'**
  String get phoneOwnerGrandparent;

  /// No description provided for @phoneOwnerOtherRelative.
  ///
  /// In es, this message translates to:
  /// **'Otro familiar'**
  String get phoneOwnerOtherRelative;

  /// No description provided for @phoneOwnerOtherRelativeSpecifyLabel.
  ///
  /// In es, this message translates to:
  /// **'Especifica la relación paciente — contacto (\"Otro familiar\")'**
  String get phoneOwnerOtherRelativeSpecifyLabel;

  /// No description provided for @phoneOwnerOtherRelativeSpecifyHint.
  ///
  /// In es, this message translates to:
  /// **'Ej.: Tía, Vecina'**
  String get phoneOwnerOtherRelativeSpecifyHint;

  /// No description provided for @addPhoneButton.
  ///
  /// In es, this message translates to:
  /// **'Añadir teléfono'**
  String get addPhoneButton;

  /// No description provided for @removePhoneTooltip.
  ///
  /// In es, this message translates to:
  /// **'Eliminar este teléfono'**
  String get removePhoneTooltip;

  /// No description provided for @errorPhoneRequired.
  ///
  /// In es, this message translates to:
  /// **'Debes indicar el número de teléfono.'**
  String get errorPhoneRequired;

  /// No description provided for @errorPhoneOwnerRequired.
  ///
  /// In es, this message translates to:
  /// **'Debes indicar a quién pertenece el teléfono.'**
  String get errorPhoneOwnerRequired;

  /// No description provided for @errorPhoneOwnerDetailRequired.
  ///
  /// In es, this message translates to:
  /// **'Debes especificar la relación familiar.'**
  String get errorPhoneOwnerDetailRequired;

  /// No description provided for @errorAtLeastOnePhone.
  ///
  /// In es, this message translates to:
  /// **'Debes registrar al menos un teléfono de contacto.'**
  String get errorAtLeastOnePhone;

  /// No description provided for @errorMaxPhonesReached.
  ///
  /// In es, this message translates to:
  /// **'Puedes registrar hasta 5 teléfonos de contacto.'**
  String get errorMaxPhonesReached;

  /// No description provided for @errorDuplicatePhone.
  ///
  /// In es, this message translates to:
  /// **'Hay números de teléfono repetidos en la lista.'**
  String get errorDuplicatePhone;

  /// No description provided for @errorReviewHighlightedFields.
  ///
  /// In es, this message translates to:
  /// **'Revisa los campos marcados en rojo.'**
  String get errorReviewHighlightedFields;

  /// No description provided for @errorGenericFieldRequired.
  ///
  /// In es, this message translates to:
  /// **'Este campo es obligatorio.'**
  String get errorGenericFieldRequired;

  /// No description provided for @schoolLabel.
  ///
  /// In es, this message translates to:
  /// **'Centro escolar'**
  String get schoolLabel;

  /// No description provided for @schoolHint.
  ///
  /// In es, this message translates to:
  /// **'Nombre del centro'**
  String get schoolHint;

  /// No description provided for @schoolTypeLabel.
  ///
  /// In es, this message translates to:
  /// **'Tipo de centro'**
  String get schoolTypeLabel;

  /// No description provided for @schoolTypeCEIP.
  ///
  /// In es, this message translates to:
  /// **'CEIP'**
  String get schoolTypeCEIP;

  /// No description provided for @schoolTypeCEIPSO.
  ///
  /// In es, this message translates to:
  /// **'CEIPSO'**
  String get schoolTypeCEIPSO;

  /// No description provided for @schoolTypeCEE.
  ///
  /// In es, this message translates to:
  /// **'CEE'**
  String get schoolTypeCEE;

  /// No description provided for @schoolTypeCPEE.
  ///
  /// In es, this message translates to:
  /// **'CPEE'**
  String get schoolTypeCPEE;

  /// No description provided for @schoolTypeIES.
  ///
  /// In es, this message translates to:
  /// **'IES'**
  String get schoolTypeIES;

  /// No description provided for @schoolTypeCIFP.
  ///
  /// In es, this message translates to:
  /// **'CIFP'**
  String get schoolTypeCIFP;

  /// No description provided for @schoolTypeCPR.
  ///
  /// In es, this message translates to:
  /// **'CPR'**
  String get schoolTypeCPR;

  /// No description provided for @schoolTypeNursery.
  ///
  /// In es, this message translates to:
  /// **'Guardería'**
  String get schoolTypeNursery;

  /// No description provided for @schoolTypeOther.
  ///
  /// In es, this message translates to:
  /// **'Otro'**
  String get schoolTypeOther;

  /// No description provided for @schoolTypeOtherSpecifyLabel.
  ///
  /// In es, this message translates to:
  /// **'Especifica el tipo de centro'**
  String get schoolTypeOtherSpecifyLabel;

  /// No description provided for @schoolTypeOtherSpecifyHint.
  ///
  /// In es, this message translates to:
  /// **'Ej.: Colegio privado'**
  String get schoolTypeOtherSpecifyHint;

  /// No description provided for @professionLabel.
  ///
  /// In es, this message translates to:
  /// **'Profesión'**
  String get professionLabel;

  /// No description provided for @professionHint.
  ///
  /// In es, this message translates to:
  /// **'Ej.: Enfermero, Estudiante de Medicina'**
  String get professionHint;

  /// No description provided for @errorDiagnosisRequired.
  ///
  /// In es, this message translates to:
  /// **'El diagnóstico inicial es obligatorio.'**
  String get errorDiagnosisRequired;

  /// No description provided for @errorNameRequired.
  ///
  /// In es, this message translates to:
  /// **'El nombre es obligatorio.'**
  String get errorNameRequired;

  /// No description provided for @errorSurnameRequired.
  ///
  /// In es, this message translates to:
  /// **'Los apellidos son obligatorios.'**
  String get errorSurnameRequired;

  /// No description provided for @errorBirthDateRequired.
  ///
  /// In es, this message translates to:
  /// **'La fecha de nacimiento es obligatoria.'**
  String get errorBirthDateRequired;

  /// No description provided for @errorPhoneInvalidLength.
  ///
  /// In es, this message translates to:
  /// **'El número debe tener 9 dígitos.'**
  String get errorPhoneInvalidLength;

  /// No description provided for @errorPhoneInvalidPrefix.
  ///
  /// In es, this message translates to:
  /// **'El número debe empezar por 6 o 7 (móvil).'**
  String get errorPhoneInvalidPrefix;

  /// No description provided for @errorPhoneMaxLengthReached.
  ///
  /// In es, this message translates to:
  /// **'El número no puede tener más de 9 dígitos.'**
  String get errorPhoneMaxLengthReached;

  /// No description provided for @errorFieldTooLong.
  ///
  /// In es, this message translates to:
  /// **'Este campo supera la longitud máxima permitida.'**
  String get errorFieldTooLong;

  /// No description provided for @errorInvalidPhoneChar.
  ///
  /// In es, this message translates to:
  /// **'El teléfono solo admite dígitos.'**
  String get errorInvalidPhoneChar;

  /// No description provided for @errorInvalidFreeTextChar.
  ///
  /// In es, this message translates to:
  /// **'Carácter no permitido en este campo.'**
  String get errorInvalidFreeTextChar;

  /// No description provided for @errorSchoolCustomTypeRequired.
  ///
  /// In es, this message translates to:
  /// **'Debes especificar el tipo de centro.'**
  String get errorSchoolCustomTypeRequired;

  /// No description provided for @errorFieldMustStartWithLetterOrDigit.
  ///
  /// In es, this message translates to:
  /// **'El campo debe empezar por una letra o un número.'**
  String get errorFieldMustStartWithLetterOrDigit;

  /// No description provided for @examineButton.
  ///
  /// In es, this message translates to:
  /// **'Examinar paciente'**
  String get examineButton;

  /// No description provided for @examineComingSoon.
  ///
  /// In es, this message translates to:
  /// **'El examen diagnóstico estará disponible próximamente.'**
  String get examineComingSoon;

  /// No description provided for @importDiagnosisButton.
  ///
  /// In es, this message translates to:
  /// **'Adjuntar informe evaluativo'**
  String get importDiagnosisButton;

  /// No description provided for @importObservationsButton.
  ///
  /// In es, this message translates to:
  /// **'Adjuntar informe de seguimiento'**
  String get importObservationsButton;

  /// No description provided for @importFeatureComingSoon.
  ///
  /// In es, this message translates to:
  /// **'La importación de documentos estará disponible próximamente.'**
  String get importFeatureComingSoon;

  /// No description provided for @errorFieldMaxLengthReached.
  ///
  /// In es, this message translates to:
  /// **'Has alcanzado el límite de caracteres de este campo.'**
  String get errorFieldMaxLengthReached;

  /// No description provided for @loginAsLogopedaBadge.
  ///
  /// In es, this message translates to:
  /// **'Accediendo como Logopeda'**
  String get loginAsLogopedaBadge;

  /// No description provided for @loginAsFamiliarBadge.
  ///
  /// In es, this message translates to:
  /// **'Accediendo como Familiar'**
  String get loginAsFamiliarBadge;

  /// No description provided for @errorPickStartDateFirst.
  ///
  /// In es, this message translates to:
  /// **'Selecciona primero la fecha de inicio.'**
  String get errorPickStartDateFirst;

  /// No description provided for @errorPickStartTimeFirst.
  ///
  /// In es, this message translates to:
  /// **'Selecciona primero la hora de inicio.'**
  String get errorPickStartTimeFirst;

  /// No description provided for @errorEndTimeMustBeAfter.
  ///
  /// In es, this message translates to:
  /// **'La hora de fin debe ser posterior a las {startTime}.'**
  String errorEndTimeMustBeAfter(String startTime);

  /// No description provided for @patientAgeYears.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{1 año} other{{count} años}}'**
  String patientAgeYears(int count);

  /// No description provided for @patientAgeMonths.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{1 mes} other{{count} meses}}'**
  String patientAgeMonths(int count);

  /// No description provided for @genderHintSelect.
  ///
  /// In es, this message translates to:
  /// **'Selecciona un género'**
  String get genderHintSelect;

  /// No description provided for @genderSheetTitle.
  ///
  /// In es, this message translates to:
  /// **'Selecciona el género'**
  String get genderSheetTitle;

  /// No description provided for @customPreviewTitle.
  ///
  /// In es, this message translates to:
  /// **'Previsualización de Plantilla'**
  String get customPreviewTitle;

  /// No description provided for @customPreviewGeneralSection.
  ///
  /// In es, this message translates to:
  /// **'Datos Generales'**
  String get customPreviewGeneralSection;

  /// No description provided for @customPreviewContentSection.
  ///
  /// In es, this message translates to:
  /// **'Contenido'**
  String get customPreviewContentSection;

  /// No description provided for @customPreviewSettingsSection.
  ///
  /// In es, this message translates to:
  /// **'Ajustes Finales'**
  String get customPreviewSettingsSection;

  /// No description provided for @customPreviewItemsCount.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =0{Sin items} =1{1 item} other{{count} items}}'**
  String customPreviewItemsCount(int count);

  /// No description provided for @customPreviewFieldName.
  ///
  /// In es, this message translates to:
  /// **'Nombre'**
  String get customPreviewFieldName;

  /// No description provided for @customPreviewFieldObjective.
  ///
  /// In es, this message translates to:
  /// **'Objetivo'**
  String get customPreviewFieldObjective;

  /// No description provided for @customPreviewFieldAge.
  ///
  /// In es, this message translates to:
  /// **'Edad'**
  String get customPreviewFieldAge;

  /// No description provided for @customPreviewFieldLevel.
  ///
  /// In es, this message translates to:
  /// **'Nivel'**
  String get customPreviewFieldLevel;

  /// No description provided for @customPreviewFieldObservations.
  ///
  /// In es, this message translates to:
  /// **'Observaciones'**
  String get customPreviewFieldObservations;

  /// No description provided for @customPreviewFieldRepetitions.
  ///
  /// In es, this message translates to:
  /// **'Repeticiones'**
  String get customPreviewFieldRepetitions;

  /// No description provided for @customPreviewFieldTimeLimit.
  ///
  /// In es, this message translates to:
  /// **'Tiempo límite'**
  String get customPreviewFieldTimeLimit;

  /// No description provided for @customPreviewFieldGuidedMode.
  ///
  /// In es, this message translates to:
  /// **'Modo guiado'**
  String get customPreviewFieldGuidedMode;

  /// No description provided for @customPreviewFieldSounds.
  ///
  /// In es, this message translates to:
  /// **'Sonidos'**
  String get customPreviewFieldSounds;

  /// No description provided for @customPreviewFieldFeedback.
  ///
  /// In es, this message translates to:
  /// **'Retroalimentación'**
  String get customPreviewFieldFeedback;

  /// No description provided for @customPreviewFieldPositiveReinforcement.
  ///
  /// In es, this message translates to:
  /// **'Refuerzo positivo'**
  String get customPreviewFieldPositiveReinforcement;

  /// No description provided for @customPreviewMinutes.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{1 minuto} other{{count} minutos}}'**
  String customPreviewMinutes(int count);

  /// No description provided for @customPreviewYes.
  ///
  /// In es, this message translates to:
  /// **'Sí'**
  String get customPreviewYes;

  /// No description provided for @customPreviewNo.
  ///
  /// In es, this message translates to:
  /// **'No'**
  String get customPreviewNo;

  /// No description provided for @customPreviewItemNumber.
  ///
  /// In es, this message translates to:
  /// **'Item {number}'**
  String customPreviewItemNumber(int number);

  /// No description provided for @customPreviewItemNoMedia.
  ///
  /// In es, this message translates to:
  /// **'Sin multimedia'**
  String get customPreviewItemNoMedia;

  /// No description provided for @customPreviewObservationsEmpty.
  ///
  /// In es, this message translates to:
  /// **'Sin observaciones'**
  String get customPreviewObservationsEmpty;

  /// No description provided for @customPreviewSaveButton.
  ///
  /// In es, this message translates to:
  /// **'Guardar Plantilla'**
  String get customPreviewSaveButton;

  /// No description provided for @customPreviewSaving.
  ///
  /// In es, this message translates to:
  /// **'Guardando plantilla…'**
  String get customPreviewSaving;

  /// No description provided for @customPreviewSavingUploading.
  ///
  /// In es, this message translates to:
  /// **'Subiendo archivos ({current} de {total})…'**
  String customPreviewSavingUploading(int current, int total);

  /// No description provided for @customPreviewSavingFinalizing.
  ///
  /// In es, this message translates to:
  /// **'Finalizando guardado…'**
  String get customPreviewSavingFinalizing;

  /// No description provided for @customPreviewSuccess.
  ///
  /// In es, this message translates to:
  /// **'Plantilla guardada correctamente.'**
  String get customPreviewSuccess;

  /// No description provided for @customPreviewErrorTitle.
  ///
  /// In es, this message translates to:
  /// **'Error al guardar'**
  String get customPreviewErrorTitle;

  /// No description provided for @customPreviewErrorUploadMessage.
  ///
  /// In es, this message translates to:
  /// **'No se pudo subir uno de los archivos de la plantilla. Comprueba tu conexión e inténtalo de nuevo.'**
  String get customPreviewErrorUploadMessage;

  /// No description provided for @customPreviewErrorFirestoreMessage.
  ///
  /// In es, this message translates to:
  /// **'La plantilla no se pudo guardar en la base de datos. Comprueba tu conexión e inténtalo de nuevo.'**
  String get customPreviewErrorFirestoreMessage;

  /// No description provided for @customPreviewErrorRetry.
  ///
  /// In es, this message translates to:
  /// **'Reintentar'**
  String get customPreviewErrorRetry;

  /// No description provided for @customPreviewErrorCancel.
  ///
  /// In es, this message translates to:
  /// **'Cancelar'**
  String get customPreviewErrorCancel;

  /// No description provided for @customPreviewUploadingLabel.
  ///
  /// In es, this message translates to:
  /// **'Subiendo archivos ({current} de {total})'**
  String customPreviewUploadingLabel(int current, int total);

  /// No description provided for @customPreviewUploadingFileLine.
  ///
  /// In es, this message translates to:
  /// **'{typeLabel} ({sizeLabel}) — {percent}%'**
  String customPreviewUploadingFileLine(
    String typeLabel,
    String sizeLabel,
    int percent,
  );

  /// No description provided for @customPreviewTimeBothLine.
  ///
  /// In es, this message translates to:
  /// **'Restante: {remaining} · Transcurrido: {elapsed}'**
  String customPreviewTimeBothLine(String remaining, String elapsed);

  /// No description provided for @customPreviewTimeElapsedOnlyLine.
  ///
  /// In es, this message translates to:
  /// **'Transcurrido: {elapsed}'**
  String customPreviewTimeElapsedOnlyLine(String elapsed);

  /// No description provided for @customPreviewMediaImage.
  ///
  /// In es, this message translates to:
  /// **'Imagen'**
  String get customPreviewMediaImage;

  /// No description provided for @customPreviewMediaAudio.
  ///
  /// In es, this message translates to:
  /// **'Audio'**
  String get customPreviewMediaAudio;

  /// No description provided for @customPreviewMediaVideo.
  ///
  /// In es, this message translates to:
  /// **'Vídeo'**
  String get customPreviewMediaVideo;

  /// No description provided for @durationSecondsShort.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{1 seg} other{{count} seg}}'**
  String durationSecondsShort(int count);

  /// No description provided for @durationMinutesSecondsShort.
  ///
  /// In es, this message translates to:
  /// **'{minutes} min {seconds} seg'**
  String durationMinutesSecondsShort(int minutes, int seconds);

  /// No description provided for @durationHoursMinutesShort.
  ///
  /// In es, this message translates to:
  /// **'{hours} h {minutes} min'**
  String durationHoursMinutesShort(int hours, int minutes);

  /// No description provided for @fileSizeBytes.
  ///
  /// In es, this message translates to:
  /// **'{count} B'**
  String fileSizeBytes(int count);

  /// No description provided for @fileSizeKilobytes.
  ///
  /// In es, this message translates to:
  /// **'{count} KB'**
  String fileSizeKilobytes(int count);

  /// No description provided for @fileSizeMegabytes.
  ///
  /// In es, this message translates to:
  /// **'{count} MB'**
  String fileSizeMegabytes(int count);

  /// No description provided for @fileSizeGigabytes.
  ///
  /// In es, this message translates to:
  /// **'{count} GB'**
  String fileSizeGigabytes(String count);

  /// No description provided for @heavyFileDialogTitle.
  ///
  /// In es, this message translates to:
  /// **'Archivo pesado detectado'**
  String get heavyFileDialogTitle;

  /// No description provided for @heavyFileDialogBodyImage.
  ///
  /// In es, this message translates to:
  /// **'La imagen que has seleccionado pesa {sizeLabel}. Esto hará que la subida tarde más y que al paciente le cueste más abrir la plantilla. Puedes usarla tal cual, pero ten en cuenta que la subida y la descarga posterior serán más lentas.'**
  String heavyFileDialogBodyImage(String sizeLabel);

  /// No description provided for @heavyFileDialogBodyAudio.
  ///
  /// In es, this message translates to:
  /// **'El audio que has seleccionado pesa {sizeLabel}. Esto hará que la subida tarde más y que al paciente le cueste más abrir la plantilla. Puedes usarlo tal cual, pero ten en cuenta que la subida y la descarga posterior serán más lentas.'**
  String heavyFileDialogBodyAudio(String sizeLabel);

  /// No description provided for @heavyFileDialogBodyVideo.
  ///
  /// In es, this message translates to:
  /// **'El vídeo que has seleccionado pesa {sizeLabel}. Esto hará que la subida tarde más y que al paciente le cueste más abrir la plantilla. Puedes usarlo tal cual, pero ten en cuenta que la subida y la descarga posterior serán más lentas.'**
  String heavyFileDialogBodyVideo(String sizeLabel);

  /// No description provided for @heavyFileDialogRecommendationIntro.
  ///
  /// In es, this message translates to:
  /// **'Si la calidad máxima no es imprescindible para este recurso, y si así lo considera, puede comprimirlo (reducir su peso) con herramientas gratuitas y de alta calidad y fiabilidad como las siguientes:'**
  String get heavyFileDialogRecommendationIntro;

  /// No description provided for @heavyFileDialogRecommendationImageTools.
  ///
  /// In es, this message translates to:
  /// **'Para imágenes: {tool1} o {tool2}.'**
  String heavyFileDialogRecommendationImageTools(String tool1, String tool2);

  /// No description provided for @heavyFileDialogRecommendationAudioTools.
  ///
  /// In es, this message translates to:
  /// **'Para audios: {tool1} o {tool2}.'**
  String heavyFileDialogRecommendationAudioTools(String tool1, String tool2);

  /// No description provided for @heavyFileDialogRecommendationVideoTools.
  ///
  /// In es, this message translates to:
  /// **'Para vídeos: {tool1} o {tool2}.'**
  String heavyFileDialogRecommendationVideoTools(String tool1, String tool2);

  /// No description provided for @heavyFileDialogChangeFile.
  ///
  /// In es, this message translates to:
  /// **'Cambiar archivo'**
  String get heavyFileDialogChangeFile;

  /// No description provided for @heavyFileDialogUseAnyway.
  ///
  /// In es, this message translates to:
  /// **'Usar igual'**
  String get heavyFileDialogUseAnyway;

  /// No description provided for @linkOpenFailed.
  ///
  /// In es, this message translates to:
  /// **'No se pudo abrir el enlace: {url}'**
  String linkOpenFailed(String url);

  /// No description provided for @customPreviewOfflineTitle.
  ///
  /// In es, this message translates to:
  /// **'Sin conexión a internet'**
  String get customPreviewOfflineTitle;

  /// No description provided for @customPreviewOfflineMessage.
  ///
  /// In es, this message translates to:
  /// **'No se detecta conexión a internet. Para guardar la plantilla el equipo necesita estar conectado. Compruebe su WiFi o datos móviles e inténtelo de nuevo.'**
  String get customPreviewOfflineMessage;

  /// No description provided for @customPreviewStallWarning.
  ///
  /// In es, this message translates to:
  /// **'Sin progreso detectado (subida estancada). La red puede estar caída. Compruebe su conexión con el equipo.'**
  String get customPreviewStallWarning;

  /// No description provided for @customPreviewPauseButton.
  ///
  /// In es, this message translates to:
  /// **'Pausar'**
  String get customPreviewPauseButton;

  /// No description provided for @customPreviewResumeButton.
  ///
  /// In es, this message translates to:
  /// **'Reanudar'**
  String get customPreviewResumeButton;

  /// No description provided for @customPreviewCancelButton.
  ///
  /// In es, this message translates to:
  /// **'Cancelar'**
  String get customPreviewCancelButton;

  /// No description provided for @customPreviewPausedLabel.
  ///
  /// In es, this message translates to:
  /// **'Subida pausada'**
  String get customPreviewPausedLabel;

  /// No description provided for @customPreviewCancelConfirmTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Cancelar la subida?'**
  String get customPreviewCancelConfirmTitle;

  /// No description provided for @customPreviewCancelConfirmMessage.
  ///
  /// In es, this message translates to:
  /// **'Si cancela ahora se perderán los archivos ya subidos y la plantilla no se guardará. ¿Desea continuar?'**
  String get customPreviewCancelConfirmMessage;

  /// No description provided for @customPreviewCancelConfirmKeep.
  ///
  /// In es, this message translates to:
  /// **'Seguir subiendo'**
  String get customPreviewCancelConfirmKeep;

  /// No description provided for @customPreviewCancelConfirmCancel.
  ///
  /// In es, this message translates to:
  /// **'Sí, cancelar'**
  String get customPreviewCancelConfirmCancel;

  /// No description provided for @customPreviewCancelledToast.
  ///
  /// In es, this message translates to:
  /// **'Subida cancelada.'**
  String get customPreviewCancelledToast;

  /// No description provided for @customItemAddImageSubLabel.
  ///
  /// In es, this message translates to:
  /// **'jpg, png, webp · máx. 20 MB'**
  String get customItemAddImageSubLabel;

  /// No description provided for @customItemAddAudioSubLabel.
  ///
  /// In es, this message translates to:
  /// **'mp3, wav, m4a, aac, ogg · máx. 30 MB'**
  String get customItemAddAudioSubLabel;

  /// No description provided for @customItemAddVideoSubLabel.
  ///
  /// In es, this message translates to:
  /// **'mp4, mov, webm, avi · máx. 3 GB'**
  String get customItemAddVideoSubLabel;

  /// No description provided for @errorUnsupportedImageFormat.
  ///
  /// In es, this message translates to:
  /// **'Formato de imagen no permitido. Formatos aceptados: {formats}.'**
  String errorUnsupportedImageFormat(String formats);

  /// No description provided for @errorUnsupportedAudioFormat.
  ///
  /// In es, this message translates to:
  /// **'Formato de audio no permitido. Formatos aceptados: {formats}.'**
  String errorUnsupportedAudioFormat(String formats);

  /// No description provided for @errorUnsupportedVideoFormat.
  ///
  /// In es, this message translates to:
  /// **'Formato de vídeo no permitido. Formatos aceptados: {formats}.'**
  String errorUnsupportedVideoFormat(String formats);

  /// No description provided for @assessmentsListTitle.
  ///
  /// In es, this message translates to:
  /// **'Evaluaciones diagnósticas'**
  String get assessmentsListTitle;

  /// No description provided for @assessmentsListNewButton.
  ///
  /// In es, this message translates to:
  /// **'Nueva Evaluación'**
  String get assessmentsListNewButton;

  /// No description provided for @assessmentsListEmpty.
  ///
  /// In es, this message translates to:
  /// **'Este paciente no tiene evaluaciones registradas todavía.'**
  String get assessmentsListEmpty;

  /// No description provided for @assessmentsListLoadError.
  ///
  /// In es, this message translates to:
  /// **'No se han podido cargar las evaluaciones.'**
  String get assessmentsListLoadError;

  /// No description provided for @assessmentTypeInitial.
  ///
  /// In es, this message translates to:
  /// **'Evaluación inicial'**
  String get assessmentTypeInitial;

  /// No description provided for @assessmentTypeReassessmentWithNumber.
  ///
  /// In es, this message translates to:
  /// **'Reevaluación nº {number}'**
  String assessmentTypeReassessmentWithNumber(int number);

  /// No description provided for @assessmentStatusDraft.
  ///
  /// In es, this message translates to:
  /// **'Estado: borrador'**
  String get assessmentStatusDraft;

  /// No description provided for @assessmentStatusInProgress.
  ///
  /// In es, this message translates to:
  /// **'Estado: en curso'**
  String get assessmentStatusInProgress;

  /// No description provided for @assessmentStatusClosed.
  ///
  /// In es, this message translates to:
  /// **'Estado: cerrada'**
  String get assessmentStatusClosed;

  /// No description provided for @assessmentStatusArchived.
  ///
  /// In es, this message translates to:
  /// **'Estado: archivada'**
  String get assessmentStatusArchived;

  /// No description provided for @assessmentCardOpen.
  ///
  /// In es, this message translates to:
  /// **'Abrir'**
  String get assessmentCardOpen;

  /// No description provided for @assessmentCardContinue.
  ///
  /// In es, this message translates to:
  /// **'Continuar'**
  String get assessmentCardContinue;

  /// No description provided for @assessmentCardDiscard.
  ///
  /// In es, this message translates to:
  /// **'Descartar'**
  String get assessmentCardDiscard;

  /// No description provided for @assessmentDiscardConfirmTitle.
  ///
  /// In es, this message translates to:
  /// **'Descartar borrador'**
  String get assessmentDiscardConfirmTitle;

  /// No description provided for @assessmentDiscardConfirmMessage.
  ///
  /// In es, this message translates to:
  /// **'Se eliminará esta evaluación en borrador. Esta acción no se puede deshacer.'**
  String get assessmentDiscardConfirmMessage;

  /// No description provided for @assessmentDiscardConfirmCancel.
  ///
  /// In es, this message translates to:
  /// **'Cancelar'**
  String get assessmentDiscardConfirmCancel;

  /// No description provided for @assessmentDiscardConfirmAccept.
  ///
  /// In es, this message translates to:
  /// **'Sí, descartar'**
  String get assessmentDiscardConfirmAccept;

  /// No description provided for @assessmentDiscardError.
  ///
  /// In es, this message translates to:
  /// **'No se ha podido descartar el borrador. Inténtalo de nuevo.'**
  String get assessmentDiscardError;

  /// No description provided for @assessmentStartTitle.
  ///
  /// In es, this message translates to:
  /// **'Nueva Evaluación'**
  String get assessmentStartTitle;

  /// No description provided for @assessmentStartLoadError.
  ///
  /// In es, this message translates to:
  /// **'No se ha podido comprobar el estado de las evaluaciones del paciente.'**
  String get assessmentStartLoadError;

  /// No description provided for @assessmentStartRetry.
  ///
  /// In es, this message translates to:
  /// **'Reintentar'**
  String get assessmentStartRetry;

  /// No description provided for @assessmentStartSummaryNone.
  ///
  /// In es, this message translates to:
  /// **'Este paciente todavía no tiene ninguna evaluación registrada.'**
  String get assessmentStartSummaryNone;

  /// No description provided for @assessmentStartSummaryInitialOnly.
  ///
  /// In es, this message translates to:
  /// **'Este paciente ya tiene su evaluación inicial creada.'**
  String get assessmentStartSummaryInitialOnly;

  /// No description provided for @assessmentStartSummaryInitialAndReassessments.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{Este paciente ya tiene su evaluación inicial y {count} reevaluación.} other{Este paciente ya tiene su evaluación inicial y {count} reevaluaciones.}}'**
  String assessmentStartSummaryInitialAndReassessments(int count);

  /// No description provided for @assessmentStartFirstTitle.
  ///
  /// In es, this message translates to:
  /// **'Primera evaluación'**
  String get assessmentStartFirstTitle;

  /// No description provided for @assessmentStartFirstDescription.
  ///
  /// In es, this message translates to:
  /// **'Esta es la evaluación inicial del paciente. Todos los campos arrancarán vacíos para rellenarlos desde cero.'**
  String get assessmentStartFirstDescription;

  /// No description provided for @assessmentStartFirstButton.
  ///
  /// In es, this message translates to:
  /// **'Crear Evaluación'**
  String get assessmentStartFirstButton;

  /// No description provided for @assessmentStartFirstDisabledTooltip.
  ///
  /// In es, this message translates to:
  /// **'Este paciente ya tiene su evaluación inicial creada. Crea una reevaluación en su lugar.'**
  String get assessmentStartFirstDisabledTooltip;

  /// No description provided for @assessmentStartReassessmentTitle.
  ///
  /// In es, this message translates to:
  /// **'Reevaluación'**
  String get assessmentStartReassessmentTitle;

  /// No description provided for @assessmentStartReassessmentDescription.
  ///
  /// In es, this message translates to:
  /// **'Los antecedentes familiares, de desarrollo y médicos se copian de la evaluación inicial. Podrás editarlos durante la reevaluación para reflejar el progreso del paciente.'**
  String get assessmentStartReassessmentDescription;

  /// No description provided for @assessmentStartReassessmentButton.
  ///
  /// In es, this message translates to:
  /// **'Reevaluar'**
  String get assessmentStartReassessmentButton;

  /// No description provided for @assessmentStartReassessmentDisabledTooltip.
  ///
  /// In es, this message translates to:
  /// **'Antes de poder reevaluar hay que crear la evaluación inicial del paciente.'**
  String get assessmentStartReassessmentDisabledTooltip;

  /// No description provided for @assessmentStartSessionError.
  ///
  /// In es, this message translates to:
  /// **'No hay un usuario en sesión válido. Vuelve a iniciar sesión e inténtalo de nuevo.'**
  String get assessmentStartSessionError;

  /// No description provided for @assessmentStartCreateError.
  ///
  /// In es, this message translates to:
  /// **'No se ha podido crear la evaluación. Inténtalo de nuevo.'**
  String get assessmentStartCreateError;

  /// No description provided for @assessmentStartCreatedConfirmation.
  ///
  /// In es, this message translates to:
  /// **'Evaluación creada correctamente (id: {id}).'**
  String assessmentStartCreatedConfirmation(String id);

  /// No description provided for @assessmentWizardPlaceholder.
  ///
  /// In es, this message translates to:
  /// **'La pantalla de edición de la evaluación se activará en la siguiente entrega del sprint.'**
  String get assessmentWizardPlaceholder;

  /// No description provided for @assessmentCardDraftBadge.
  ///
  /// In es, this message translates to:
  /// **'BORRADOR'**
  String get assessmentCardDraftBadge;

  /// No description provided for @assessmentsListSortAscendingTooltip.
  ///
  /// In es, this message translates to:
  /// **'Ordenar las reevaluaciones de la más antigua a la más reciente'**
  String get assessmentsListSortAscendingTooltip;

  /// No description provided for @assessmentsListSortDescendingTooltip.
  ///
  /// In es, this message translates to:
  /// **'Ordenar las reevaluaciones de la más reciente a la más antigua'**
  String get assessmentsListSortDescendingTooltip;

  /// No description provided for @patientDetailAssessmentsButton.
  ///
  /// In es, this message translates to:
  /// **'Evaluaciones diagnósticas'**
  String get patientDetailAssessmentsButton;

  /// No description provided for @assessmentBlockAdministrative.
  ///
  /// In es, this message translates to:
  /// **'Administrativo'**
  String get assessmentBlockAdministrative;

  /// No description provided for @assessmentBlockAnamnesis.
  ///
  /// In es, this message translates to:
  /// **'Anamnesis'**
  String get assessmentBlockAnamnesis;

  /// No description provided for @assessmentBlockExploredAreas.
  ///
  /// In es, this message translates to:
  /// **'Áreas exploradas'**
  String get assessmentBlockExploredAreas;

  /// No description provided for @assessmentBlockAppliedTests.
  ///
  /// In es, this message translates to:
  /// **'Pruebas aplicadas'**
  String get assessmentBlockAppliedTests;

  /// No description provided for @assessmentBlockDiagnosticPlan.
  ///
  /// In es, this message translates to:
  /// **'Plan diagnóstico'**
  String get assessmentBlockDiagnosticPlan;

  /// No description provided for @assessmentWizardPrevious.
  ///
  /// In es, this message translates to:
  /// **'Anterior'**
  String get assessmentWizardPrevious;

  /// No description provided for @assessmentWizardNext.
  ///
  /// In es, this message translates to:
  /// **'Siguiente'**
  String get assessmentWizardNext;

  /// No description provided for @assessmentWizardClose.
  ///
  /// In es, this message translates to:
  /// **'Cerrar'**
  String get assessmentWizardClose;

  /// No description provided for @assessmentWizardStepProgress.
  ///
  /// In es, this message translates to:
  /// **'Paso {current} de {total}'**
  String assessmentWizardStepProgress(int current, int total);

  /// No description provided for @assessmentWizardBlockPlaceholder.
  ///
  /// In es, this message translates to:
  /// **'Este bloque todavía no está disponible. Se desarrollará en los próximos sprints.'**
  String get assessmentWizardBlockPlaceholder;

  /// No description provided for @saveStatusSaving.
  ///
  /// In es, this message translates to:
  /// **'Guardando…'**
  String get saveStatusSaving;

  /// No description provided for @saveStatusSaved.
  ///
  /// In es, this message translates to:
  /// **'Guardado'**
  String get saveStatusSaved;

  /// No description provided for @saveStatusError.
  ///
  /// In es, this message translates to:
  /// **'Error al guardar'**
  String get saveStatusError;

  /// No description provided for @saveStatusRetry.
  ///
  /// In es, this message translates to:
  /// **'Reintentar'**
  String get saveStatusRetry;

  /// No description provided for @anamnesisBlockCommon.
  ///
  /// In es, this message translates to:
  /// **'Datos comunes'**
  String get anamnesisBlockCommon;

  /// No description provided for @anamnesisBlockCommonSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Motivo de consulta, antecedentes y datos generales'**
  String get anamnesisBlockCommonSubtitle;

  /// No description provided for @anamnesisBlockChild.
  ///
  /// In es, this message translates to:
  /// **'Bloque infantil'**
  String get anamnesisBlockChild;

  /// No description provided for @anamnesisBlockChildSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Historia perinatal, desarrollo e hitos del lenguaje'**
  String get anamnesisBlockChildSubtitle;

  /// No description provided for @anamnesisBlockAdult.
  ///
  /// In es, this message translates to:
  /// **'Bloque adulto'**
  String get anamnesisBlockAdult;

  /// No description provided for @anamnesisBlockAdultSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Historia educativa y laboral, antecedentes y hábitos'**
  String get anamnesisBlockAdultSubtitle;

  /// No description provided for @anamnesisFinalNotes.
  ///
  /// In es, this message translates to:
  /// **'Notas finales'**
  String get anamnesisFinalNotes;

  /// No description provided for @anamnesisFinalNotesSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Observaciones del logopeda al cierre del bloque'**
  String get anamnesisFinalNotesSubtitle;

  /// No description provided for @anamnesisNarrative.
  ///
  /// In es, this message translates to:
  /// **'Narrativa libre'**
  String get anamnesisNarrative;

  /// No description provided for @anamnesisSummaryAgeYears.
  ///
  /// In es, this message translates to:
  /// **'{years, plural, =1{1 año} other{{years} años}}'**
  String anamnesisSummaryAgeYears(int years);

  /// No description provided for @anamnesisSummaryAgeUnknown.
  ///
  /// In es, this message translates to:
  /// **'edad no registrada'**
  String get anamnesisSummaryAgeUnknown;

  /// No description provided for @anamnesisSummaryActiveBlocks.
  ///
  /// In es, this message translates to:
  /// **'Bloques activos'**
  String get anamnesisSummaryActiveBlocks;

  /// No description provided for @anamnesisToggleChildBlock.
  ///
  /// In es, this message translates to:
  /// **'Activar bloque infantil'**
  String get anamnesisToggleChildBlock;

  /// No description provided for @anamnesisToggleAdultBlock.
  ///
  /// In es, this message translates to:
  /// **'Activar bloque adulto'**
  String get anamnesisToggleAdultBlock;

  /// No description provided for @anamnesisDropdownUnspecified.
  ///
  /// In es, this message translates to:
  /// **'Sin especificar'**
  String get anamnesisDropdownUnspecified;

  /// No description provided for @anamnesisValueUnknown.
  ///
  /// In es, this message translates to:
  /// **'Se desconoce'**
  String get anamnesisValueUnknown;

  /// No description provided for @anamnesisCommonReason.
  ///
  /// In es, this message translates to:
  /// **'Motivo de consulta'**
  String get anamnesisCommonReason;

  /// No description provided for @anamnesisCommonReferringProfessional.
  ///
  /// In es, this message translates to:
  /// **'Profesional derivante'**
  String get anamnesisCommonReferringProfessional;

  /// No description provided for @anamnesisCommonMedicalDiagnoses.
  ///
  /// In es, this message translates to:
  /// **'Diagnósticos médicos'**
  String get anamnesisCommonMedicalDiagnoses;

  /// No description provided for @anamnesisCommonCurrentMedications.
  ///
  /// In es, this message translates to:
  /// **'Medicación actual'**
  String get anamnesisCommonCurrentMedications;

  /// No description provided for @anamnesisCommonFamilyHistory.
  ///
  /// In es, this message translates to:
  /// **'Antecedentes familiares'**
  String get anamnesisCommonFamilyHistory;

  /// No description provided for @anamnesisCommonMotherTongue.
  ///
  /// In es, this message translates to:
  /// **'Lengua materna'**
  String get anamnesisCommonMotherTongue;

  /// No description provided for @anamnesisCommonLaterality.
  ///
  /// In es, this message translates to:
  /// **'Lateralidad'**
  String get anamnesisCommonLaterality;

  /// No description provided for @anamnesisCommonPreviousTherapy.
  ///
  /// In es, this message translates to:
  /// **'Terapia logopédica previa'**
  String get anamnesisCommonPreviousTherapy;

  /// No description provided for @anamnesisCommonPreviousAssessments.
  ///
  /// In es, this message translates to:
  /// **'Evaluaciones previas'**
  String get anamnesisCommonPreviousAssessments;

  /// No description provided for @anamnesisCommonAdditionalInfo.
  ///
  /// In es, this message translates to:
  /// **'Información adicional relevante'**
  String get anamnesisCommonAdditionalInfo;

  /// No description provided for @anamnesisChildPregnancyWeeks.
  ///
  /// In es, this message translates to:
  /// **'Semanas de gestación al nacer'**
  String get anamnesisChildPregnancyWeeks;

  /// No description provided for @anamnesisChildDeliveryType.
  ///
  /// In es, this message translates to:
  /// **'Tipo de parto'**
  String get anamnesisChildDeliveryType;

  /// No description provided for @anamnesisChildPerinatalComplications.
  ///
  /// In es, this message translates to:
  /// **'Complicaciones perinatales'**
  String get anamnesisChildPerinatalComplications;

  /// No description provided for @anamnesisChildBirthWeight.
  ///
  /// In es, this message translates to:
  /// **'Peso al nacer (gramos)'**
  String get anamnesisChildBirthWeight;

  /// No description provided for @anamnesisChildBreastfeeding.
  ///
  /// In es, this message translates to:
  /// **'Duración de la lactancia'**
  String get anamnesisChildBreastfeeding;

  /// No description provided for @anamnesisChildFeedingDifficulties.
  ///
  /// In es, this message translates to:
  /// **'Dificultades de alimentación'**
  String get anamnesisChildFeedingDifficulties;

  /// No description provided for @anamnesisChildFirstWordsMonths.
  ///
  /// In es, this message translates to:
  /// **'Primeras palabras (meses)'**
  String get anamnesisChildFirstWordsMonths;

  /// No description provided for @anamnesisChildFirstSentencesMonths.
  ///
  /// In es, this message translates to:
  /// **'Primeras frases (meses)'**
  String get anamnesisChildFirstSentencesMonths;

  /// No description provided for @anamnesisChildMotorMilestones.
  ///
  /// In es, this message translates to:
  /// **'Hitos motores'**
  String get anamnesisChildMotorMilestones;

  /// No description provided for @anamnesisChildLanguageMilestones.
  ///
  /// In es, this message translates to:
  /// **'Hitos del lenguaje'**
  String get anamnesisChildLanguageMilestones;

  /// No description provided for @anamnesisChildSocialDevelopment.
  ///
  /// In es, this message translates to:
  /// **'Desarrollo social'**
  String get anamnesisChildSocialDevelopment;

  /// No description provided for @anamnesisChildSleepPatterns.
  ///
  /// In es, this message translates to:
  /// **'Patrones de sueño'**
  String get anamnesisChildSleepPatterns;

  /// No description provided for @anamnesisChildCurrentSchooling.
  ///
  /// In es, this message translates to:
  /// **'Escolarización actual'**
  String get anamnesisChildCurrentSchooling;

  /// No description provided for @anamnesisChildSchoolSupport.
  ///
  /// In es, this message translates to:
  /// **'Apoyo escolar'**
  String get anamnesisChildSchoolSupport;

  /// No description provided for @anamnesisChildAcademicPerformance.
  ///
  /// In es, this message translates to:
  /// **'Rendimiento académico'**
  String get anamnesisChildAcademicPerformance;

  /// No description provided for @anamnesisChildBehavioralConcerns.
  ///
  /// In es, this message translates to:
  /// **'Preocupaciones conductuales'**
  String get anamnesisChildBehavioralConcerns;

  /// No description provided for @anamnesisChildPediatricConditions.
  ///
  /// In es, this message translates to:
  /// **'Condiciones pediátricas'**
  String get anamnesisChildPediatricConditions;

  /// No description provided for @anamnesisChildEarInfections.
  ///
  /// In es, this message translates to:
  /// **'Infecciones de oído previas'**
  String get anamnesisChildEarInfections;

  /// No description provided for @anamnesisAdultEducationLevel.
  ///
  /// In es, this message translates to:
  /// **'Nivel educativo'**
  String get anamnesisAdultEducationLevel;

  /// No description provided for @anamnesisAdultCurrentOccupation.
  ///
  /// In es, this message translates to:
  /// **'Ocupación actual'**
  String get anamnesisAdultCurrentOccupation;

  /// No description provided for @anamnesisAdultVocalDemands.
  ///
  /// In es, this message translates to:
  /// **'Demandas vocales en el trabajo'**
  String get anamnesisAdultVocalDemands;

  /// No description provided for @anamnesisAdultLivingArrangement.
  ///
  /// In es, this message translates to:
  /// **'Situación de convivencia'**
  String get anamnesisAdultLivingArrangement;

  /// No description provided for @anamnesisAdultSocialSupport.
  ///
  /// In es, this message translates to:
  /// **'Apoyo social'**
  String get anamnesisAdultSocialSupport;

  /// No description provided for @anamnesisAdultNeurologicalHistory.
  ///
  /// In es, this message translates to:
  /// **'Antecedentes neurológicos'**
  String get anamnesisAdultNeurologicalHistory;

  /// No description provided for @anamnesisAdultStrokeTbi.
  ///
  /// In es, this message translates to:
  /// **'Historia de ictus o TCE'**
  String get anamnesisAdultStrokeTbi;

  /// No description provided for @anamnesisAdultCognitiveComplaints.
  ///
  /// In es, this message translates to:
  /// **'Quejas cognitivas'**
  String get anamnesisAdultCognitiveComplaints;

  /// No description provided for @anamnesisAdultVoiceHistory.
  ///
  /// In es, this message translates to:
  /// **'Historia de voz'**
  String get anamnesisAdultVoiceHistory;

  /// No description provided for @anamnesisAdultSwallowingHistory.
  ///
  /// In es, this message translates to:
  /// **'Historia de deglución'**
  String get anamnesisAdultSwallowingHistory;

  /// No description provided for @anamnesisAdultHearingHistory.
  ///
  /// In es, this message translates to:
  /// **'Historia auditiva'**
  String get anamnesisAdultHearingHistory;

  /// No description provided for @anamnesisAdultSmokingHabits.
  ///
  /// In es, this message translates to:
  /// **'Hábitos de tabaco'**
  String get anamnesisAdultSmokingHabits;

  /// No description provided for @anamnesisAdultAlcoholHabits.
  ///
  /// In es, this message translates to:
  /// **'Hábitos de alcohol'**
  String get anamnesisAdultAlcoholHabits;

  /// No description provided for @anamnesisAdultHydrationHabits.
  ///
  /// In es, this message translates to:
  /// **'Hábitos de hidratación'**
  String get anamnesisAdultHydrationHabits;

  /// No description provided for @anamnesisAdultSleepPatterns.
  ///
  /// In es, this message translates to:
  /// **'Patrones de sueño'**
  String get anamnesisAdultSleepPatterns;

  /// No description provided for @anamnesisAdultPreviousSurgeries.
  ///
  /// In es, this message translates to:
  /// **'Cirugías previas'**
  String get anamnesisAdultPreviousSurgeries;

  /// No description provided for @anamnesisAdultOccupationalExposures.
  ///
  /// In es, this message translates to:
  /// **'Exposiciones laborales'**
  String get anamnesisAdultOccupationalExposures;

  /// No description provided for @anamnesisDeliveryVaginal.
  ///
  /// In es, this message translates to:
  /// **'Vaginal'**
  String get anamnesisDeliveryVaginal;

  /// No description provided for @anamnesisDeliveryCesarean.
  ///
  /// In es, this message translates to:
  /// **'Cesárea'**
  String get anamnesisDeliveryCesarean;

  /// No description provided for @anamnesisDeliveryInstrumental.
  ///
  /// In es, this message translates to:
  /// **'Instrumental'**
  String get anamnesisDeliveryInstrumental;

  /// No description provided for @anamnesisEducationNone.
  ///
  /// In es, this message translates to:
  /// **'Sin estudios'**
  String get anamnesisEducationNone;

  /// No description provided for @anamnesisEducationPrimary.
  ///
  /// In es, this message translates to:
  /// **'Primaria'**
  String get anamnesisEducationPrimary;

  /// No description provided for @anamnesisEducationSecondary.
  ///
  /// In es, this message translates to:
  /// **'Secundaria'**
  String get anamnesisEducationSecondary;

  /// No description provided for @anamnesisEducationHighSchool.
  ///
  /// In es, this message translates to:
  /// **'Bachillerato'**
  String get anamnesisEducationHighSchool;

  /// No description provided for @anamnesisEducationVocational.
  ///
  /// In es, this message translates to:
  /// **'Formación profesional'**
  String get anamnesisEducationVocational;

  /// No description provided for @anamnesisEducationBachelor.
  ///
  /// In es, this message translates to:
  /// **'Grado universitario'**
  String get anamnesisEducationBachelor;

  /// No description provided for @anamnesisEducationMaster.
  ///
  /// In es, this message translates to:
  /// **'Máster'**
  String get anamnesisEducationMaster;

  /// No description provided for @anamnesisEducationDoctorate.
  ///
  /// In es, this message translates to:
  /// **'Doctorado'**
  String get anamnesisEducationDoctorate;

  /// No description provided for @anamnesisLivingWithParents.
  ///
  /// In es, this message translates to:
  /// **'Con padres o familia de origen'**
  String get anamnesisLivingWithParents;

  /// No description provided for @anamnesisLivingWithPartner.
  ///
  /// In es, this message translates to:
  /// **'Con pareja'**
  String get anamnesisLivingWithPartner;

  /// No description provided for @anamnesisLivingWithPartnerAndChildren.
  ///
  /// In es, this message translates to:
  /// **'Con pareja e hijos'**
  String get anamnesisLivingWithPartnerAndChildren;

  /// No description provided for @anamnesisLivingWithChildren.
  ///
  /// In es, this message translates to:
  /// **'Con hijos'**
  String get anamnesisLivingWithChildren;

  /// No description provided for @anamnesisLivingAlone.
  ///
  /// In es, this message translates to:
  /// **'Solo/a'**
  String get anamnesisLivingAlone;

  /// No description provided for @anamnesisLivingResidence.
  ///
  /// In es, this message translates to:
  /// **'En residencia o centro'**
  String get anamnesisLivingResidence;

  /// No description provided for @anamnesisLivingOther.
  ///
  /// In es, this message translates to:
  /// **'Otra'**
  String get anamnesisLivingOther;

  /// No description provided for @anamnesisLateralityRight.
  ///
  /// In es, this message translates to:
  /// **'Diestro'**
  String get anamnesisLateralityRight;

  /// No description provided for @anamnesisLateralityLeft.
  ///
  /// In es, this message translates to:
  /// **'Zurdo'**
  String get anamnesisLateralityLeft;

  /// No description provided for @anamnesisLateralityAmbidextrous.
  ///
  /// In es, this message translates to:
  /// **'Ambidiestro'**
  String get anamnesisLateralityAmbidextrous;

  /// No description provided for @anamnesisMotherTongueSpanish.
  ///
  /// In es, this message translates to:
  /// **'Español'**
  String get anamnesisMotherTongueSpanish;

  /// No description provided for @anamnesisMotherTongueEnglish.
  ///
  /// In es, this message translates to:
  /// **'Inglés'**
  String get anamnesisMotherTongueEnglish;

  /// No description provided for @anamnesisMotherTongueCatalan.
  ///
  /// In es, this message translates to:
  /// **'Catalán'**
  String get anamnesisMotherTongueCatalan;

  /// No description provided for @anamnesisMotherTongueGalician.
  ///
  /// In es, this message translates to:
  /// **'Gallego'**
  String get anamnesisMotherTongueGalician;

  /// No description provided for @anamnesisMotherTongueBasque.
  ///
  /// In es, this message translates to:
  /// **'Euskera'**
  String get anamnesisMotherTongueBasque;

  /// No description provided for @anamnesisMotherTongueOther.
  ///
  /// In es, this message translates to:
  /// **'Otra'**
  String get anamnesisMotherTongueOther;

  /// No description provided for @severitySelectorUnspecified.
  ///
  /// In es, this message translates to:
  /// **'Sin especificar'**
  String get severitySelectorUnspecified;

  /// No description provided for @severityNormal.
  ///
  /// In es, this message translates to:
  /// **'Normal'**
  String get severityNormal;

  /// No description provided for @severityMild.
  ///
  /// In es, this message translates to:
  /// **'Leve'**
  String get severityMild;

  /// No description provided for @severityModerate.
  ///
  /// In es, this message translates to:
  /// **'Moderada'**
  String get severityModerate;

  /// No description provided for @severitySevere.
  ///
  /// In es, this message translates to:
  /// **'Grave'**
  String get severitySevere;

  /// No description provided for @severityProfound.
  ///
  /// In es, this message translates to:
  /// **'Muy grave'**
  String get severityProfound;

  /// No description provided for @exploredAreaStatusActive.
  ///
  /// In es, this message translates to:
  /// **'Activa'**
  String get exploredAreaStatusActive;

  /// No description provided for @exploredAreaStatusNotAssessed.
  ///
  /// In es, this message translates to:
  /// **'No evaluada'**
  String get exploredAreaStatusNotAssessed;

  /// No description provided for @exploredAreaSpeech.
  ///
  /// In es, this message translates to:
  /// **'Habla'**
  String get exploredAreaSpeech;

  /// No description provided for @exploredAreaLanguageComprehension.
  ///
  /// In es, this message translates to:
  /// **'Lenguaje comprensivo'**
  String get exploredAreaLanguageComprehension;

  /// No description provided for @exploredAreaLanguageExpression.
  ///
  /// In es, this message translates to:
  /// **'Lenguaje expresivo'**
  String get exploredAreaLanguageExpression;

  /// No description provided for @exploredAreaReadingWriting.
  ///
  /// In es, this message translates to:
  /// **'Lectoescritura'**
  String get exploredAreaReadingWriting;

  /// No description provided for @exploredAreaVoice.
  ///
  /// In es, this message translates to:
  /// **'Voz'**
  String get exploredAreaVoice;

  /// No description provided for @exploredAreaSwallowing.
  ///
  /// In es, this message translates to:
  /// **'Deglución'**
  String get exploredAreaSwallowing;

  /// No description provided for @exploredAreaHearing.
  ///
  /// In es, this message translates to:
  /// **'Audición'**
  String get exploredAreaHearing;

  /// No description provided for @exploredAreaPragmatics.
  ///
  /// In es, this message translates to:
  /// **'Pragmática'**
  String get exploredAreaPragmatics;

  /// No description provided for @exploredAreasSummary.
  ///
  /// In es, this message translates to:
  /// **'{active, plural, =0{Ninguna área activa de {total}} =1{1 área activa de {total}} other{{active} áreas activas de {total}}}'**
  String exploredAreasSummary(int active, int total);

  /// No description provided for @exploredAreaDetailCancel.
  ///
  /// In es, this message translates to:
  /// **'Cancelar'**
  String get exploredAreaDetailCancel;

  /// No description provided for @exploredAreaDetailSave.
  ///
  /// In es, this message translates to:
  /// **'Guardar'**
  String get exploredAreaDetailSave;

  /// No description provided for @exploredAreaDetailEnabledLabel.
  ///
  /// In es, this message translates to:
  /// **'Área activa'**
  String get exploredAreaDetailEnabledLabel;

  /// No description provided for @exploredAreaDetailEnabledSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Marca esta área como evaluada en esta sesión'**
  String get exploredAreaDetailEnabledSubtitle;

  /// No description provided for @exploredAreaDetailSeverityLabel.
  ///
  /// In es, this message translates to:
  /// **'Severidad clínica'**
  String get exploredAreaDetailSeverityLabel;

  /// No description provided for @exploredAreaDetailStructuredFindings.
  ///
  /// In es, this message translates to:
  /// **'Hallazgos estructurados'**
  String get exploredAreaDetailStructuredFindings;

  /// No description provided for @exploredAreaDetailNarrative.
  ///
  /// In es, this message translates to:
  /// **'Narrativa libre'**
  String get exploredAreaDetailNarrative;

  /// No description provided for @exploredAreaDetailFollowUp.
  ///
  /// In es, this message translates to:
  /// **'Seguimiento'**
  String get exploredAreaDetailFollowUp;

  /// No description provided for @exploredAreaDetailRequiresFollowUp.
  ///
  /// In es, this message translates to:
  /// **'Requiere derivación especializada'**
  String get exploredAreaDetailRequiresFollowUp;

  /// No description provided for @exploredAreaDetailFollowUpNotes.
  ///
  /// In es, this message translates to:
  /// **'Notas de derivación'**
  String get exploredAreaDetailFollowUpNotes;

  /// No description provided for @exploredAreaDetailEvidence.
  ///
  /// In es, this message translates to:
  /// **'Evidencias multimedia'**
  String get exploredAreaDetailEvidence;

  /// No description provided for @exploredAreaDetailEvidencePlaceholder.
  ///
  /// In es, this message translates to:
  /// **'La subida de evidencias se implementará en el Sprint 3.'**
  String get exploredAreaDetailEvidencePlaceholder;

  /// No description provided for @exploredAreaDetailNotAssessedReasonLabel.
  ///
  /// In es, this message translates to:
  /// **'Motivo de no evaluación'**
  String get exploredAreaDetailNotAssessedReasonLabel;

  /// No description provided for @exploredAreaDetailNotAssessedReasonUnspecified.
  ///
  /// In es, this message translates to:
  /// **'Sin especificar'**
  String get exploredAreaDetailNotAssessedReasonUnspecified;

  /// No description provided for @exploredAreaDetailNotAssessedDetails.
  ///
  /// In es, this message translates to:
  /// **'Detalles adicionales'**
  String get exploredAreaDetailNotAssessedDetails;

  /// No description provided for @notAssessedPatientRefused.
  ///
  /// In es, this message translates to:
  /// **'El paciente no quiso o no colaboró'**
  String get notAssessedPatientRefused;

  /// No description provided for @notAssessedTimeConstraints.
  ///
  /// In es, this message translates to:
  /// **'Falta de tiempo en la sesión'**
  String get notAssessedTimeConstraints;

  /// No description provided for @notAssessedNotApplicable.
  ///
  /// In es, this message translates to:
  /// **'No aplica al caso'**
  String get notAssessedNotApplicable;

  /// No description provided for @notAssessedRequiresEquipment.
  ///
  /// In es, this message translates to:
  /// **'Requiere equipamiento no disponible'**
  String get notAssessedRequiresEquipment;

  /// No description provided for @notAssessedOther.
  ///
  /// In es, this message translates to:
  /// **'Otro motivo'**
  String get notAssessedOther;

  /// No description provided for @speechImpairedPhonemes.
  ///
  /// In es, this message translates to:
  /// **'Fonemas alterados (separados por comas)'**
  String get speechImpairedPhonemes;

  /// No description provided for @speechPhonologicalProcesses.
  ///
  /// In es, this message translates to:
  /// **'Procesos fonológicos (separados por comas)'**
  String get speechPhonologicalProcesses;

  /// No description provided for @speechDisfluencyTypes.
  ///
  /// In es, this message translates to:
  /// **'Tipos de disfluencia (separados por comas)'**
  String get speechDisfluencyTypes;

  /// No description provided for @speechIntelligibilityPercent.
  ///
  /// In es, this message translates to:
  /// **'Inteligibilidad estimada (%)'**
  String get speechIntelligibilityPercent;

  /// No description provided for @langComprehensionVocabulary.
  ///
  /// In es, this message translates to:
  /// **'Comprensión de vocabulario'**
  String get langComprehensionVocabulary;

  /// No description provided for @langComprehensionSimpleInstructions.
  ///
  /// In es, this message translates to:
  /// **'Comprensión de órdenes simples'**
  String get langComprehensionSimpleInstructions;

  /// No description provided for @langComprehensionComplexInstructions.
  ///
  /// In es, this message translates to:
  /// **'Comprensión de órdenes complejas'**
  String get langComprehensionComplexInstructions;

  /// No description provided for @langComprehensionDiscourse.
  ///
  /// In es, this message translates to:
  /// **'Comprensión de discurso'**
  String get langComprehensionDiscourse;

  /// No description provided for @langExpressionVocabulary.
  ///
  /// In es, this message translates to:
  /// **'Vocabulario expresivo'**
  String get langExpressionVocabulary;

  /// No description provided for @langExpressionMorphosyntax.
  ///
  /// In es, this message translates to:
  /// **'Morfosintaxis'**
  String get langExpressionMorphosyntax;

  /// No description provided for @langExpressionSentences.
  ///
  /// In es, this message translates to:
  /// **'Construcción de frases'**
  String get langExpressionSentences;

  /// No description provided for @langExpressionNarrative.
  ///
  /// In es, this message translates to:
  /// **'Discurso narrativo'**
  String get langExpressionNarrative;

  /// No description provided for @langExpressionWordRetrieval.
  ///
  /// In es, this message translates to:
  /// **'Dificultades de acceso léxico'**
  String get langExpressionWordRetrieval;

  /// No description provided for @readingWritingDecoding.
  ///
  /// In es, this message translates to:
  /// **'Decodificación'**
  String get readingWritingDecoding;

  /// No description provided for @readingWritingComprehension.
  ///
  /// In es, this message translates to:
  /// **'Comprensión lectora'**
  String get readingWritingComprehension;

  /// No description provided for @readingWritingSpontaneous.
  ///
  /// In es, this message translates to:
  /// **'Escritura espontánea'**
  String get readingWritingSpontaneous;

  /// No description provided for @readingWritingDictation.
  ///
  /// In es, this message translates to:
  /// **'Escritura al dictado'**
  String get readingWritingDictation;

  /// No description provided for @readingWritingDifficulties.
  ///
  /// In es, this message translates to:
  /// **'Dificultades detectadas'**
  String get readingWritingDifficulties;

  /// No description provided for @voiceQuality.
  ///
  /// In es, this message translates to:
  /// **'Calidad vocal'**
  String get voiceQuality;

  /// No description provided for @voicePitch.
  ///
  /// In es, this message translates to:
  /// **'Tono'**
  String get voicePitch;

  /// No description provided for @voiceLoudness.
  ///
  /// In es, this message translates to:
  /// **'Intensidad'**
  String get voiceLoudness;

  /// No description provided for @voiceResonance.
  ///
  /// In es, this message translates to:
  /// **'Resonancia'**
  String get voiceResonance;

  /// No description provided for @voiceBreathing.
  ///
  /// In es, this message translates to:
  /// **'Patrón respiratorio'**
  String get voiceBreathing;

  /// No description provided for @voiceHygiene.
  ///
  /// In es, this message translates to:
  /// **'Hábitos de higiene vocal'**
  String get voiceHygiene;

  /// No description provided for @swallowingOralPhase.
  ///
  /// In es, this message translates to:
  /// **'Fase oral'**
  String get swallowingOralPhase;

  /// No description provided for @swallowingPharyngealPhase.
  ///
  /// In es, this message translates to:
  /// **'Fase faríngea'**
  String get swallowingPharyngealPhase;

  /// No description provided for @swallowingEsophagealPhase.
  ///
  /// In es, this message translates to:
  /// **'Fase esofágica'**
  String get swallowingEsophagealPhase;

  /// No description provided for @swallowingAspirationSigns.
  ///
  /// In es, this message translates to:
  /// **'Signos de aspiración'**
  String get swallowingAspirationSigns;

  /// No description provided for @swallowingProblematicConsistencies.
  ///
  /// In es, this message translates to:
  /// **'Consistencias problemáticas (separadas por comas)'**
  String get swallowingProblematicConsistencies;

  /// No description provided for @hearingScreening.
  ///
  /// In es, this message translates to:
  /// **'Resultado del screening'**
  String get hearingScreening;

  /// No description provided for @hearingAidUse.
  ///
  /// In es, this message translates to:
  /// **'Uso de audífonos o implantes'**
  String get hearingAidUse;

  /// No description provided for @hearingAudiometry.
  ///
  /// In es, this message translates to:
  /// **'Antecedentes de audiometría'**
  String get hearingAudiometry;

  /// No description provided for @hearingOtolaryngology.
  ///
  /// In es, this message translates to:
  /// **'Antecedentes ORL'**
  String get hearingOtolaryngology;

  /// No description provided for @pragmaticsTurnTaking.
  ///
  /// In es, this message translates to:
  /// **'Turnos conversacionales'**
  String get pragmaticsTurnTaking;

  /// No description provided for @pragmaticsEyeContact.
  ///
  /// In es, this message translates to:
  /// **'Contacto ocular'**
  String get pragmaticsEyeContact;

  /// No description provided for @pragmaticsTopicMaintenance.
  ///
  /// In es, this message translates to:
  /// **'Mantenimiento del tema'**
  String get pragmaticsTopicMaintenance;

  /// No description provided for @pragmaticsNonLiteral.
  ///
  /// In es, this message translates to:
  /// **'Lenguaje no literal'**
  String get pragmaticsNonLiteral;

  /// No description provided for @pragmaticsContextAdjustment.
  ///
  /// In es, this message translates to:
  /// **'Adecuación al contexto'**
  String get pragmaticsContextAdjustment;

  /// No description provided for @exploredAreaDetailDiscard.
  ///
  /// In es, this message translates to:
  /// **'Descartar cambios'**
  String get exploredAreaDetailDiscard;

  /// No description provided for @exploredAreaDetailUnsavedChanges.
  ///
  /// In es, this message translates to:
  /// **'Tienes cambios sin guardar'**
  String get exploredAreaDetailUnsavedChanges;

  /// No description provided for @exploredAreaDetailDiscardConfirmTitle.
  ///
  /// In es, this message translates to:
  /// **'Descartar cambios'**
  String get exploredAreaDetailDiscardConfirmTitle;

  /// No description provided for @exploredAreaDetailDiscardConfirmMessage.
  ///
  /// In es, this message translates to:
  /// **'Vas a perder los cambios que hiciste en esta área. ¿Quieres continuar?'**
  String get exploredAreaDetailDiscardConfirmMessage;

  /// No description provided for @exploredAreaDetailDiscardConfirmCancel.
  ///
  /// In es, this message translates to:
  /// **'Seguir editando'**
  String get exploredAreaDetailDiscardConfirmCancel;

  /// No description provided for @exploredAreaDetailDiscardConfirmAccept.
  ///
  /// In es, this message translates to:
  /// **'Descartar'**
  String get exploredAreaDetailDiscardConfirmAccept;

  /// No description provided for @exploredAreaDetailClearTooltip.
  ///
  /// In es, this message translates to:
  /// **'Borrar todos los datos de esta área'**
  String get exploredAreaDetailClearTooltip;

  /// No description provided for @exploredAreaDetailClearConfirmTitle.
  ///
  /// In es, this message translates to:
  /// **'Borrar datos del área'**
  String get exploredAreaDetailClearConfirmTitle;

  /// No description provided for @exploredAreaDetailClearConfirmMessage.
  ///
  /// In es, this message translates to:
  /// **'Vas a borrar todos los datos clínicos registrados en esta área. Esta acción no se puede deshacer.'**
  String get exploredAreaDetailClearConfirmMessage;

  /// No description provided for @exploredAreaDetailClearConfirmCancel.
  ///
  /// In es, this message translates to:
  /// **'Cancelar'**
  String get exploredAreaDetailClearConfirmCancel;

  /// No description provided for @exploredAreaDetailClearConfirmAccept.
  ///
  /// In es, this message translates to:
  /// **'Borrar'**
  String get exploredAreaDetailClearConfirmAccept;

  /// No description provided for @numericFieldOnlyDigits.
  ///
  /// In es, this message translates to:
  /// **'Este campo solo acepta números'**
  String get numericFieldOnlyDigits;

  /// No description provided for @exploredAreaDetailDiscardTooltip.
  ///
  /// In es, this message translates to:
  /// **'Descartar todos los cambios hechos en esta área'**
  String get exploredAreaDetailDiscardTooltip;

  /// No description provided for @exploredAreaDetailDiscardNothingTooltip.
  ///
  /// In es, this message translates to:
  /// **'Cerrar esta pantalla'**
  String get exploredAreaDetailDiscardNothingTooltip;

  /// No description provided for @exploredAreaDetailSaveTooltip.
  ///
  /// In es, this message translates to:
  /// **'Guardar los cambios en esta área'**
  String get exploredAreaDetailSaveTooltip;

  /// No description provided for @exploredAreaDetailSaveDisabledTooltip.
  ///
  /// In es, this message translates to:
  /// **'Haz algún cambio para poder guardar'**
  String get exploredAreaDetailSaveDisabledTooltip;

  /// No description provided for @numericFieldMaxValue.
  ///
  /// In es, this message translates to:
  /// **'El valor máximo permitido es {max}'**
  String numericFieldMaxValue(int max);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'es'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
