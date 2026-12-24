// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'SIGFLOD';

  @override
  String get appSubtitle => 'SIGFLOD ⁓ Logopedia';

  @override
  String get developedBy => 'Desarrollado por Rodrigo López';

  @override
  String get portalTitle => 'Portal de Gestión';

  @override
  String get accessAs => 'Acceder Como:';

  @override
  String get roleLogopeda => 'Logopeda';

  @override
  String get roleFamiliar => 'Familiar';

  @override
  String get createAccount => 'Crear Cuenta';

  @override
  String get createAccountFutureNotice =>
      'La creación de cuenta se implementará en una fase posterior.';

  @override
  String get emailLabel => 'Correo electrónico';

  @override
  String get emailHint => 'Ingrese su correo electrónico...';

  @override
  String get passwordLabel => 'Contraseña';

  @override
  String get passwordHint => 'Ingrese su contraseña...';

  @override
  String get acceptTerms =>
      'Acepto los términos de servicio y política de privacidad.';

  @override
  String get accessButton => 'Acceder';

  @override
  String get noAccountQuestion => '¿No tienes cuenta? Regístrate aquí.';

  @override
  String get errorEmailRequired => 'El correo electrónico es obligatorio.';

  @override
  String get errorPasswordRequired => 'La contraseña es obligatoria.';

  @override
  String get errorInvalidEmail => 'Introduce un correo electrónico válido.';

  @override
  String get errorShortPassword =>
      'La contraseña debe tener al menos 6 caracteres.';

  @override
  String get errorTermsRequired =>
      'Debes aceptar los términos y la política de privacidad.';

  @override
  String get errorSessionMissing => 'No se pudo obtener la sesión del usuario.';

  @override
  String get errorProfileNotFound =>
      'No se encontró el perfil del usuario en el sistema.';

  @override
  String get errorRoleMismatch =>
      'Las credenciales no corresponden al perfil seleccionado.';

  @override
  String get errorUnexpected =>
      'Ha ocurrido un error inesperado. Inténtalo de nuevo.';

  @override
  String get errorUserNotFound =>
      'No existe una cuenta con este correo electrónico.';

  @override
  String get errorWrongPassword => 'La contraseña introducida es incorrecta.';

  @override
  String get errorBadEmailFormat =>
      'El formato del correo electrónico no es válido.';

  @override
  String get errorUserDisabled => 'Esta cuenta ha sido deshabilitada.';

  @override
  String get errorTooManyRequests =>
      'Demasiados intentos fallidos. Inténtalo más tarde.';

  @override
  String get errorInvalidCredential =>
      'Credenciales incorrectas. Verifica tu correo y contraseña.';

  @override
  String get errorGenericAuth => 'Error de autenticación. Inténtalo de nuevo.';

  @override
  String get welcome => 'Bienvenido/a';

  @override
  String get quickAccess => 'Accesos Rápidos';

  @override
  String get myPatients => 'Mis Pacientes';

  @override
  String get templates => 'Plantillas';

  @override
  String get newActivity => 'Nueva Actividad';

  @override
  String get recommendedActivities => 'Actividades Recomendadas';

  @override
  String get noTemplatesAvailable => 'Todavía no hay plantillas disponibles.';

  @override
  String get latestProgress => 'Últimos Progresos';

  @override
  String get noActivitiesYet => 'Todavía no hay actividades registradas.';

  @override
  String get logoutTooltip => 'Cerrar sesión';

  @override
  String get patientsListTitle => 'Lista de Pacientes';

  @override
  String get patientSelectorTitle => 'Seleccionar Paciente';

  @override
  String get addPatient => 'Añadir Paciente';

  @override
  String get searchPatient => 'Buscar paciente';

  @override
  String get searchPatientHint => 'Buscar paciente...';

  @override
  String get noPatientsRegistered => 'Todavía no hay pacientes registrados.';

  @override
  String get patientFileTitle => 'Ficha del Paciente';

  @override
  String get birthDateLabel => 'Fecha de nacimiento';

  @override
  String get initialDiagnosisLabel => 'Diagnóstico Inicial';

  @override
  String get noInitialDiagnosis => 'Sin diagnóstico inicial';

  @override
  String get observationsLabel => 'Observaciones';

  @override
  String get noObservations => 'Sin observaciones registradas';

  @override
  String get addImage => 'Añadir Imagen';

  @override
  String get registerActivity => 'Registrar Actividad';

  @override
  String get editPatientFile => 'Editar Ficha';

  @override
  String get imagesFutureNotice =>
      'La gestión de imágenes se implementará en una fase posterior.';

  @override
  String get activityHistory => 'Historial de Actividades';

  @override
  String get noActivitiesForPatient =>
      'Este paciente todavía no tiene actividades registradas.';

  @override
  String get templatesTitle => 'Plantillas';

  @override
  String get templateSelectorTitle => 'Seleccionar Plantilla';

  @override
  String get createNewActivity => 'Crear/Añadir Nueva Actividad';

  @override
  String get availableTemplates => 'Plantillas Disponibles';

  @override
  String get registerActivityTitle => 'Registrar Actividad';

  @override
  String get patientSection => 'Paciente';

  @override
  String get selectPatient => 'Seleccionar Paciente';

  @override
  String get noneSelectedPatient => 'Ninguno seleccionado';

  @override
  String get templateSection => 'Plantilla';

  @override
  String get selectTemplate => 'Seleccionar Plantilla';

  @override
  String get noneSelectedTemplate => 'Ninguna seleccionada';

  @override
  String get configurationSection => 'Configuración';

  @override
  String get repetitionsLabel => 'Nº de repeticiones';

  @override
  String get timeLabel => 'Tiempo (min)';

  @override
  String get guidedModeLabel => 'Modo guiado';

  @override
  String get startActivity => 'Iniciar Actividad';

  @override
  String get errorSelectPatient => 'Selecciona un paciente para continuar.';

  @override
  String get errorSelectTemplate => 'Selecciona una plantilla para continuar.';

  @override
  String activityRegistered(Object name) {
    return 'Actividad registrada para $name.';
  }

  @override
  String get repetitionsShort => 'Repeticiones';

  @override
  String get timeShort => 'Tiempo';

  @override
  String get guidedShort => 'Guiado';

  @override
  String get yesShort => 'Sí';

  @override
  String get noShort => 'No';

  @override
  String get editPatientTitle => 'Editar Paciente';

  @override
  String get registerPatientTitle => 'Registrar Paciente';

  @override
  String get basicInfoSection => 'Información Básica';

  @override
  String get clinicalInfoSection => 'Información Clínica';

  @override
  String get firstNameLabel => 'Nombre';

  @override
  String get surnameLabel => 'Apellidos';

  @override
  String get birthDateLabelField => 'Fecha de nacimiento';

  @override
  String get birthDateHint => 'Selecciona una fecha';

  @override
  String get diagnosisLabelField => 'Diagnóstico inicial';

  @override
  String get observationsLabelField => 'Observaciones';

  @override
  String get saveChanges => 'Guardar Cambios';

  @override
  String get savePatient => 'Guardar Paciente';

  @override
  String get errorPatientRequiredFields =>
      'Debe completar al menos nombre, apellidos y fecha de nacimiento.';

  @override
  String get templateTypeTitle => 'Tipo de Plantilla';

  @override
  String get templateTypeQuestion => '¿Qué tipo de actividad quieres crear?';

  @override
  String get templateTypeComprehension => 'Comprensión';

  @override
  String get templateTypeMotor => 'Motora';

  @override
  String get templateTypeVocabulary => 'Vocabulario';

  @override
  String get templateTypePhonemes => 'Fonemas / Pronunciación';

  @override
  String get templateTypeSequences => 'Secuencias';

  @override
  String get templateTypeCustom => 'Personalizado';

  @override
  String templateConfigTitle(Object type) {
    return 'Plantilla: $type';
  }

  @override
  String get basicConfigSection => 'Configuración Básica';

  @override
  String get templateNameLabel => 'Nombre de la Plantilla';

  @override
  String get objectiveLabel => 'Objetivo';

  @override
  String get recommendedAgeLabel => 'Edad Recomendada';

  @override
  String get levelLabel => 'Nivel';

  @override
  String get levelInitial => 'Inicial';

  @override
  String get levelMedium => 'Medio';

  @override
  String get levelAdvanced => 'Avanzado';

  @override
  String get templateObservationsLabel => 'Observaciones';

  @override
  String get continueButton => 'Continuar';

  @override
  String get errorTemplateRequiredFields =>
      'Debe completar al menos nombre, objetivo y edad recomendada.';

  @override
  String get wordsTitle => 'Palabras';

  @override
  String get noWordsYet => 'Todavía no se han añadido palabras.';

  @override
  String get addNewWord => 'Añadir nueva palabra';

  @override
  String get newWordLabel => 'Escriba una nueva palabra';

  @override
  String get newWordHint => 'Escriba una palabra...';

  @override
  String get addWordButton => 'Añadir Palabra';

  @override
  String get errorEmptyWord => 'Debe escribir una palabra antes de añadirla.';

  @override
  String get errorDuplicatedWord =>
      'Esa palabra ya está añadida en la plantilla.';

  @override
  String get errorTemplateMissing => 'No se pudo recuperar la plantilla base.';

  @override
  String get errorEmptyWordList =>
      'Debe añadir al menos una palabra a la plantilla.';

  @override
  String get finalSettingsTitle => 'Ajustes Finales';

  @override
  String get repetitionsSetting => 'Nº de Repeticiones';

  @override
  String get guidedModeSetting => 'Modo Guiado';

  @override
  String get timeLimitSetting => 'Tiempo Límite (min)';

  @override
  String get soundsSetting => 'Sonidos';

  @override
  String get feedbackSetting => 'Retroalimentación';

  @override
  String get positiveReinforcementSetting => 'Refuerzo Positivo';

  @override
  String get previewButton => 'Previsualizar';

  @override
  String get errorTemplateConfigMissing =>
      'No se pudo recuperar la plantilla configurada.';

  @override
  String get previewTitle => 'Previsualización';

  @override
  String get activityPreviewTitle => 'Previsualización de Actividad';

  @override
  String get errorPreviewTemplateMissing =>
      'No se pudo cargar la plantilla para la previsualización.';

  @override
  String get backToTemplates => 'Volver a Plantillas';

  @override
  String get backToActivity => 'Volver a la Actividad';

  @override
  String get typeLabel => 'Tipo';

  @override
  String get repeatWordsLabel => 'Repite las palabras:';

  @override
  String get noWordsInTemplate => 'La plantilla no contiene palabras.';

  @override
  String get closePreview => 'Cerrar Previsualización';

  @override
  String get saveButton => 'Guardar';

  @override
  String get attendanceSection => 'Asistencia';

  @override
  String get attendedToggle => 'Asistió';

  @override
  String get absentToggle => 'Ausente';

  @override
  String get appointmentDateLabel => 'Fecha de la Cita';

  @override
  String get appointmentDateHint => 'Selecciona una fecha';

  @override
  String get appointmentScheduleLabel => 'Horario';

  @override
  String get startTimeLabel => 'Desde';

  @override
  String get endTimeLabel => 'Hasta';

  @override
  String get selectTimeHint => 'Selecciona hora';

  @override
  String get registerAbsence => 'Registrar Ausencia';

  @override
  String absenceRegistered(Object name) {
    return 'Ausencia registrada para $name.';
  }

  @override
  String get errorMissingAppointmentDate => 'Selecciona la fecha de la cita.';

  @override
  String get errorMissingStartTime => 'Selecciona la hora de inicio.';

  @override
  String get errorMissingEndTime => 'Selecciona la hora de fin.';

  @override
  String get errorInvalidSchedule =>
      'La hora de inicio debe ser anterior a la hora de fin.';

  @override
  String get absentBadge => 'Ausencia';

  @override
  String get attendedBadge => 'Asistencia';

  @override
  String get exportFullReport => 'Exportar Informe Completo';

  @override
  String get exportRangeReport => 'Exportar Informe por Fechas';

  @override
  String get rangeReportTitle => 'Informe por Fechas';

  @override
  String get rangeStartLabel => 'Desde';

  @override
  String get rangeEndLabel => 'Hasta';

  @override
  String get rangePickHint => 'Selecciona una fecha';

  @override
  String get generateReport => 'Generar Informe';

  @override
  String get errorMissingRangeStart => 'Selecciona la fecha de inicio.';

  @override
  String get errorMissingRangeEnd => 'Selecciona la fecha de fin.';

  @override
  String get errorInvalidRange =>
      'La fecha de inicio debe ser anterior o igual a la fecha de fin.';

  @override
  String get errorNoActivitiesInRange =>
      'No hay actividades registradas en el rango seleccionado.';

  @override
  String get noPatientsFound => 'Ningún paciente coincide con la búsqueda.';

  @override
  String get errorInvalidNameChar =>
      'Solo se admiten letras, espacios, guiones y apóstrofes.';

  @override
  String get errorInvalidTemplateNameChar =>
      'Solo se admiten letras, números, espacios, guiones y guiones bajos.';

  @override
  String get errorInvalidAgeChar =>
      'Solo se admiten números y guiones para indicar el rango.';

  @override
  String get errorInvalidAgeFormat =>
      'Introduzca una edad válida (comprendida entre 0 y 99 años) o un rango permitido (p. ej. 5-8). No se admiten más de 2 dígitos por cifra antes y después del guion.';

  @override
  String get recommendedAgeHint => 'Ej.: 5-8';

  @override
  String get deletePatient => 'Eliminar Paciente';

  @override
  String get deleteTemplate => 'Eliminar Plantilla';

  @override
  String get confirmDeletePatientTitle => '¿Eliminar paciente?';

  @override
  String get confirmDeletePatientMessage =>
      'Esta acción eliminará al paciente y todas sus actividades registradas. No se puede deshacer.';

  @override
  String get confirmDeleteTemplateTitle => '¿Eliminar plantilla?';

  @override
  String get confirmDeleteTemplateMessage =>
      'Esta acción eliminará la plantilla, pero las actividades de los pacientes que la hayan utilizado se conservarán en su historial. No se puede deshacer.';

  @override
  String get cancelAction => 'Cancelar';

  @override
  String get confirmAction => 'Eliminar';

  @override
  String get patientDeleted => 'Paciente eliminado correctamente.';

  @override
  String get templateDeleted => 'Plantilla eliminada correctamente.';

  @override
  String get editTemplateTitle => 'Editar Plantilla';

  @override
  String get editTemplate => 'Editar Plantilla';

  @override
  String get createAccountTitle => 'Crear Cuenta';

  @override
  String get createAccountSubtitle => 'Acceso para familiares';

  @override
  String get firstNameRegisterLabel => 'Nombre';

  @override
  String get firstNameRegisterHint => 'Ingrese su nombre...';

  @override
  String get firstSurnameLabel => 'Primer apellido';

  @override
  String get firstSurnameHint => 'Ingrese su primer apellido...';

  @override
  String get secondSurnameLabel => 'Segundo apellido';

  @override
  String get secondSurnameHint => 'Ingrese su segundo apellido...';

  @override
  String get confirmPasswordLabel => 'Confirmar contraseña';

  @override
  String get confirmPasswordHint => 'Ingrese nuevamente su contraseña...';

  @override
  String get invitationCodeLabel => 'Código de invitación del paciente';

  @override
  String get invitationCodeHint => 'Ej.: A3X9-B2K7';

  @override
  String get registerButton => 'Registrarse';

  @override
  String get alreadyHaveAccount => '¿Ya tienes cuenta? Inicia sesión.';

  @override
  String get errorAllFieldsRequired => 'Debes completar todos los campos.';

  @override
  String get errorPasswordMismatch => 'Las contraseñas no coinciden.';

  @override
  String get errorEmailInUse =>
      'Ya existe una cuenta con este correo electrónico.';

  @override
  String get errorWeakPassword => 'La contraseña es demasiado débil.';

  @override
  String get errorInvitationNotFound =>
      'El código de invitación no es válido o ya fue utilizado.';

  @override
  String get errorInvitationFormat =>
      'El código debe tener el formato AAAA-AAAA (letras y números).';

  @override
  String get errorPatientNotFound =>
      'El paciente asociado a la invitación no existe.';

  @override
  String get registrationSuccessTitle => 'Cuenta creada correctamente';

  @override
  String get registrationSuccessMessage =>
      'Te hemos enviado un correo de verificación. Revísalo para activar tu cuenta antes de iniciar sesión.';

  @override
  String get continueAction => 'Continuar';

  @override
  String get emailNotVerifiedTitle => 'Verifica tu correo electrónico';

  @override
  String get emailNotVerifiedMessage =>
      'Antes de continuar, abre el enlace que te hemos enviado por correo y vuelve a intentarlo.';

  @override
  String get resendVerification => 'Reenviar Correo de Verificación';

  @override
  String get verificationSent => 'Correo de verificación reenviado.';

  @override
  String get checkAgainButton => 'Ya he Verificado';

  @override
  String get generateInvitationCode => 'Generar Código de Invitación';

  @override
  String get invitationCodeGeneratedTitle => 'Código Generado';

  @override
  String get invitationCodeGeneratedMessage =>
      'Entrégale este código al familiar para que pueda registrarse. Solo se puede usar una vez.';

  @override
  String get copyCodeAction => 'Copiar Código';

  @override
  String get codeCopiedSnack => 'Código copiado al portapapeles.';

  @override
  String get choosePhotoSource => '¿Cómo quieres añadir la foto?';

  @override
  String get photoFromGallery => 'Elegir de la Galería';

  @override
  String get photoFromCamera => 'Hacer una Foto';

  @override
  String get removePhoto => 'Quitar Foto';

  @override
  String get changePhoto => 'Cambiar Foto';

  @override
  String get confirmRemovePhotoTitle => '¿Quitar la foto?';

  @override
  String get confirmRemovePhotoMessage =>
      'La foto actual del paciente se eliminará. Podrás añadir otra cuando quieras.';

  @override
  String get photoUpdated => 'Foto actualizada correctamente.';

  @override
  String get photoRemoved => 'Foto eliminada correctamente.';

  @override
  String get errorPhotoUploadFailed =>
      'Error al subir la foto. Inténtalo de nuevo.';

  @override
  String get phonemeTypeSimple => 'Simple';

  @override
  String get phonemeTypeMultiple => 'Múltiple';

  @override
  String get phonemeTypeBlend => 'Sinfón';

  @override
  String get phonemePositionInitial => 'Inicial';

  @override
  String get phonemePositionMiddle => 'Media';

  @override
  String get phonemePositionFinal => 'Final';

  @override
  String get phonemePositionBlend => 'Trabada';

  @override
  String get motorGroupLips => 'Labios';

  @override
  String get motorGroupTongue => 'Lengua';

  @override
  String get motorGroupCheeks => 'Mejillas';

  @override
  String get motorGroupJaw => 'Mandíbula';

  @override
  String get motorGroupPalate => 'Paladar';

  @override
  String get motorGroupBreath => 'Soplo';

  @override
  String get comprehensionModalityReading => 'Lectora';

  @override
  String get comprehensionModalityListening => 'Auditiva';

  @override
  String get vocabularyModeNaming => 'Denominación';

  @override
  String get vocabularyModeRiddle => 'Adivinanza';

  @override
  String get vocabularyModeCategorization => 'Categorización';

  @override
  String get customItemEditorTitleNew => 'Nuevo Elemento';

  @override
  String get customItemEditorTitleEdit => 'Editar Elemento';

  @override
  String get customItemTextLabel => 'Texto del elemento';

  @override
  String get customItemTextHint => 'Introduce el texto que verá el paciente';

  @override
  String get customItemSectionImage => 'Imagen';

  @override
  String get customItemSectionAudio => 'Audio';

  @override
  String get customItemSectionVideo => 'Vídeo';

  @override
  String get customItemAddImage => 'Añadir imagen';

  @override
  String get customItemChangeImage => 'Cambiar imagen';

  @override
  String get customItemRemoveImage => 'Eliminar imagen';

  @override
  String get customItemAddAudio => 'Añadir audio';

  @override
  String get customItemChangeAudio => 'Cambiar audio';

  @override
  String get customItemRemoveAudio => 'Eliminar audio';

  @override
  String get customItemAddVideo => 'Añadir vídeo';

  @override
  String get customItemChangeVideo => 'Cambiar vídeo';

  @override
  String get customItemRemoveVideo => 'Eliminar vídeo';

  @override
  String get customItemSaveButton => 'Guardar Elemento';

  @override
  String get customItemImagePreview => 'Imagen seleccionada';

  @override
  String get customItemAudioPreview => 'Audio seleccionado';

  @override
  String get customItemVideoPreview => 'Vídeo seleccionado';

  @override
  String get customItemErrorEmptyText =>
      'El texto del elemento no puede estar vacío.';

  @override
  String get customItemConfirmRemoveImageTitle => 'Eliminar imagen';

  @override
  String get customItemConfirmRemoveImageMessage =>
      '¿Seguro que quieres eliminar la imagen de este elemento?';

  @override
  String get customItemConfirmRemoveAudioTitle => 'Eliminar audio';

  @override
  String get customItemConfirmRemoveAudioMessage =>
      '¿Seguro que quieres eliminar el audio de este elemento?';

  @override
  String get customItemConfirmRemoveVideoTitle => 'Eliminar vídeo';

  @override
  String get customItemConfirmRemoveVideoMessage =>
      '¿Seguro que quieres eliminar el vídeo de este elemento?';

  @override
  String get customContentTitle => 'Contenido de la Plantilla';

  @override
  String get customContentEmpty => 'Todavía no has añadido ningún elemento.';

  @override
  String get customContentEmptyHint => 'Pulsa el botón para crear el primero.';

  @override
  String get customContentAddItem => 'Añadir Elemento';

  @override
  String customContentItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementos',
      one: '1 elemento',
      zero: 'Sin elementos',
    );
    return '$_temp0';
  }

  @override
  String get customContentReorderHint =>
      'Mantén pulsado un elemento y arrástralo para reordenar la lista.';

  @override
  String get customContentConfirmRemoveItemTitle => 'Eliminar elemento';

  @override
  String get customContentConfirmRemoveItemMessage =>
      '¿Seguro que quieres eliminar este elemento de la plantilla?';

  @override
  String get customContentErrorEmpty =>
      'Debes añadir al menos un elemento antes de continuar.';

  @override
  String get customContentContinueButton => 'Continuar a los ajustes';

  @override
  String get customItemBadgeImage => 'Imagen';

  @override
  String get customItemBadgeAudio => 'Audio';

  @override
  String get customItemBadgeVideo => 'Vídeo';

  @override
  String get mediaViewerClose => 'Cerrar';

  @override
  String get mediaViewerImageTitle => 'Vista previa de imagen';

  @override
  String get mediaViewerAudioTitle => 'Reproductor de audio';

  @override
  String get mediaViewerVideoTitle => 'Reproductor de vídeo';

  @override
  String get mediaViewerImageHint =>
      'Pellizca para ampliar o reducir la imagen.';

  @override
  String get mediaViewerAudioPlay => 'Reproducir';

  @override
  String get mediaViewerAudioPause => 'Pausar';

  @override
  String get mediaViewerErrorLoad =>
      'No se pudo cargar el archivo. Inténtalo de nuevo.';

  @override
  String get mediaViewerSkipBack => 'Retroceder 10 segundos';

  @override
  String get mediaViewerSkipForward => 'Avanzar 10 segundos';

  @override
  String get mediaViewerSpeed => 'Velocidad de reproducción';

  @override
  String mediaViewerSpeedCurrent(String speed) {
    return '${speed}x';
  }

  @override
  String get genderLabel => 'Género';

  @override
  String get genderMale => 'Masculino';

  @override
  String get genderFemale => 'Femenino';

  @override
  String get errorGenderRequired => 'Debes seleccionar un género.';

  @override
  String get phoneSectionTitle => 'Teléfono(s) de Contacto';

  @override
  String get phoneNumberLabel => 'Número de teléfono';

  @override
  String get phoneNumberHint => 'Ej.: 600 123 456';

  @override
  String get phoneOwnerLabel => '¿A quién pertenece el teléfono?';

  @override
  String get phoneOwnerPatient => 'Paciente';

  @override
  String get phoneOwnerMother => 'Madre';

  @override
  String get phoneOwnerFather => 'Padre';

  @override
  String get phoneOwnerGuardian => 'Tutor/a';

  @override
  String get phoneOwnerSibling => 'Hermano/a';

  @override
  String get phoneOwnerGrandparent => 'Abuelo/a';

  @override
  String get phoneOwnerOtherRelative => 'Otro familiar';

  @override
  String get phoneOwnerOtherRelativeSpecifyLabel =>
      'Especifica la relación paciente — contacto (\"Otro familiar\")';

  @override
  String get phoneOwnerOtherRelativeSpecifyHint => 'Ej.: Tía, Vecina';

  @override
  String get addPhoneButton => 'Añadir teléfono';

  @override
  String get removePhoneTooltip => 'Eliminar este teléfono';

  @override
  String get errorPhoneRequired => 'Debes indicar el número de teléfono.';

  @override
  String get errorPhoneOwnerRequired =>
      'Debes indicar a quién pertenece el teléfono.';

  @override
  String get errorPhoneOwnerDetailRequired =>
      'Debes especificar la relación familiar.';

  @override
  String get errorAtLeastOnePhone =>
      'Debes registrar al menos un teléfono de contacto.';

  @override
  String get errorMaxPhonesReached =>
      'Puedes registrar hasta 5 teléfonos de contacto.';

  @override
  String get errorDuplicatePhone =>
      'Hay números de teléfono repetidos en la lista.';

  @override
  String get errorReviewHighlightedFields =>
      'Revisa los campos marcados en rojo.';

  @override
  String get errorGenericFieldRequired => 'Este campo es obligatorio.';

  @override
  String get schoolLabel => 'Centro escolar';

  @override
  String get schoolHint => 'Nombre del centro';

  @override
  String get schoolTypeLabel => 'Tipo de centro';

  @override
  String get schoolTypeCEIP => 'CEIP';

  @override
  String get schoolTypeCEIPSO => 'CEIPSO';

  @override
  String get schoolTypeCEE => 'CEE';

  @override
  String get schoolTypeCPEE => 'CPEE';

  @override
  String get schoolTypeIES => 'IES';

  @override
  String get schoolTypeCIFP => 'CIFP';

  @override
  String get schoolTypeCPR => 'CPR';

  @override
  String get schoolTypeNursery => 'Guardería';

  @override
  String get schoolTypeOther => 'Otro';

  @override
  String get schoolTypeOtherSpecifyLabel => 'Especifica el tipo de centro';

  @override
  String get schoolTypeOtherSpecifyHint => 'Ej.: Colegio privado';

  @override
  String get professionLabel => 'Profesión';

  @override
  String get professionHint => 'Ej.: Enfermero, Estudiante de Medicina';

  @override
  String get errorDiagnosisRequired => 'El diagnóstico inicial es obligatorio.';

  @override
  String get errorNameRequired => 'El nombre es obligatorio.';

  @override
  String get errorSurnameRequired => 'Los apellidos son obligatorios.';

  @override
  String get errorBirthDateRequired => 'La fecha de nacimiento es obligatoria.';

  @override
  String get errorPhoneInvalidLength => 'El número debe tener 9 dígitos.';

  @override
  String get errorPhoneInvalidPrefix =>
      'El número debe empezar por 6 o 7 (móvil).';

  @override
  String get errorPhoneMaxLengthReached =>
      'El número no puede tener más de 9 dígitos.';

  @override
  String get errorFieldTooLong =>
      'Este campo supera la longitud máxima permitida.';

  @override
  String get errorInvalidPhoneChar => 'El teléfono solo admite dígitos.';

  @override
  String get errorInvalidFreeTextChar => 'Carácter no permitido en este campo.';

  @override
  String get errorSchoolCustomTypeRequired =>
      'Debes especificar el tipo de centro.';

  @override
  String get errorFieldMustStartWithLetterOrDigit =>
      'El campo debe empezar por una letra o un número.';

  @override
  String get examineButton => 'Examinar paciente';

  @override
  String get examineComingSoon =>
      'El examen diagnóstico estará disponible próximamente.';

  @override
  String get importDiagnosisButton => 'Adjuntar informe evaluativo';

  @override
  String get importObservationsButton => 'Adjuntar informe de seguimiento';

  @override
  String get importFeatureComingSoon =>
      'La importación de documentos estará disponible próximamente.';

  @override
  String get errorFieldMaxLengthReached =>
      'Has alcanzado el límite de caracteres de este campo.';

  @override
  String get loginAsLogopedaBadge => 'Accediendo como Logopeda';

  @override
  String get loginAsFamiliarBadge => 'Accediendo como Familiar';

  @override
  String get errorPickStartDateFirst =>
      'Selecciona primero la fecha de inicio.';

  @override
  String get errorPickStartTimeFirst => 'Selecciona primero la hora de inicio.';

  @override
  String errorEndTimeMustBeAfter(String startTime) {
    return 'La hora de fin debe ser posterior a las $startTime.';
  }

  @override
  String patientAgeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count años',
      one: '1 año',
    );
    return '$_temp0';
  }

  @override
  String patientAgeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count meses',
      one: '1 mes',
    );
    return '$_temp0';
  }

  @override
  String get genderHintSelect => 'Selecciona un género';

  @override
  String get genderSheetTitle => 'Selecciona el género';

  @override
  String get customPreviewTitle => 'Previsualización de Plantilla';

  @override
  String get customPreviewGeneralSection => 'Datos Generales';

  @override
  String get customPreviewContentSection => 'Contenido';

  @override
  String get customPreviewSettingsSection => 'Ajustes Finales';

  @override
  String customPreviewItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '1 item',
      zero: 'Sin items',
    );
    return '$_temp0';
  }

  @override
  String get customPreviewFieldName => 'Nombre';

  @override
  String get customPreviewFieldObjective => 'Objetivo';

  @override
  String get customPreviewFieldAge => 'Edad';

  @override
  String get customPreviewFieldLevel => 'Nivel';

  @override
  String get customPreviewFieldObservations => 'Observaciones';

  @override
  String get customPreviewFieldRepetitions => 'Repeticiones';

  @override
  String get customPreviewFieldTimeLimit => 'Tiempo límite';

  @override
  String get customPreviewFieldGuidedMode => 'Modo guiado';

  @override
  String get customPreviewFieldSounds => 'Sonidos';

  @override
  String get customPreviewFieldFeedback => 'Retroalimentación';

  @override
  String get customPreviewFieldPositiveReinforcement => 'Refuerzo positivo';

  @override
  String customPreviewMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minutos',
      one: '1 minuto',
    );
    return '$_temp0';
  }

  @override
  String get customPreviewYes => 'Sí';

  @override
  String get customPreviewNo => 'No';

  @override
  String customPreviewItemNumber(int number) {
    return 'Item $number';
  }

  @override
  String get customPreviewItemNoMedia => 'Sin multimedia';

  @override
  String get customPreviewObservationsEmpty => 'Sin observaciones';

  @override
  String get customPreviewSaveButton => 'Guardar Plantilla';

  @override
  String get customPreviewSaving => 'Guardando plantilla…';

  @override
  String customPreviewSavingUploading(int current, int total) {
    return 'Subiendo archivos ($current de $total)…';
  }

  @override
  String get customPreviewSavingFinalizing => 'Finalizando guardado…';

  @override
  String get customPreviewSuccess => 'Plantilla guardada correctamente.';

  @override
  String get customPreviewErrorTitle => 'Error al guardar';

  @override
  String get customPreviewErrorUploadMessage =>
      'No se pudo subir uno de los archivos de la plantilla. Comprueba tu conexión e inténtalo de nuevo.';

  @override
  String get customPreviewErrorFirestoreMessage =>
      'La plantilla no se pudo guardar en la base de datos. Comprueba tu conexión e inténtalo de nuevo.';

  @override
  String get customPreviewErrorRetry => 'Reintentar';

  @override
  String get customPreviewErrorCancel => 'Cancelar';

  @override
  String customPreviewUploadingLabel(int current, int total) {
    return 'Subiendo archivos ($current de $total)';
  }

  @override
  String customPreviewUploadingFileLine(
    String typeLabel,
    String sizeLabel,
    int percent,
  ) {
    return '$typeLabel ($sizeLabel) — $percent%';
  }

  @override
  String customPreviewTimeBothLine(String remaining, String elapsed) {
    return 'Restante: $remaining · Transcurrido: $elapsed';
  }

  @override
  String customPreviewTimeElapsedOnlyLine(String elapsed) {
    return 'Transcurrido: $elapsed';
  }

  @override
  String get customPreviewMediaImage => 'Imagen';

  @override
  String get customPreviewMediaAudio => 'Audio';

  @override
  String get customPreviewMediaVideo => 'Vídeo';

  @override
  String durationSecondsShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count seg',
      one: '1 seg',
    );
    return '$_temp0';
  }

  @override
  String durationMinutesSecondsShort(int minutes, int seconds) {
    return '$minutes min $seconds seg';
  }

  @override
  String durationHoursMinutesShort(int hours, int minutes) {
    return '$hours h $minutes min';
  }

  @override
  String fileSizeBytes(int count) {
    return '$count B';
  }

  @override
  String fileSizeKilobytes(int count) {
    return '$count KB';
  }

  @override
  String fileSizeMegabytes(int count) {
    return '$count MB';
  }

  @override
  String fileSizeGigabytes(String count) {
    return '$count GB';
  }

  @override
  String get heavyFileDialogTitle => 'Archivo pesado detectado';

  @override
  String heavyFileDialogBodyImage(String sizeLabel) {
    return 'La imagen que has seleccionado pesa $sizeLabel. Esto hará que la subida tarde más y que al paciente le cueste más abrir la plantilla. Puedes usarla tal cual, pero ten en cuenta que la subida y la descarga posterior serán más lentas.';
  }

  @override
  String heavyFileDialogBodyAudio(String sizeLabel) {
    return 'El audio que has seleccionado pesa $sizeLabel. Esto hará que la subida tarde más y que al paciente le cueste más abrir la plantilla. Puedes usarlo tal cual, pero ten en cuenta que la subida y la descarga posterior serán más lentas.';
  }

  @override
  String heavyFileDialogBodyVideo(String sizeLabel) {
    return 'El vídeo que has seleccionado pesa $sizeLabel. Esto hará que la subida tarde más y que al paciente le cueste más abrir la plantilla. Puedes usarlo tal cual, pero ten en cuenta que la subida y la descarga posterior serán más lentas.';
  }

  @override
  String get heavyFileDialogRecommendationIntro =>
      'Si la calidad máxima no es imprescindible para este recurso, y si así lo considera, puede comprimirlo (reducir su peso) con herramientas gratuitas y de alta calidad y fiabilidad como las siguientes:';

  @override
  String heavyFileDialogRecommendationImageTools(String tool1, String tool2) {
    return 'Para imágenes: $tool1 o $tool2.';
  }

  @override
  String heavyFileDialogRecommendationAudioTools(String tool1, String tool2) {
    return 'Para audios: $tool1 o $tool2.';
  }

  @override
  String heavyFileDialogRecommendationVideoTools(String tool1, String tool2) {
    return 'Para vídeos: $tool1 o $tool2.';
  }

  @override
  String get heavyFileDialogChangeFile => 'Cambiar archivo';

  @override
  String get heavyFileDialogUseAnyway => 'Usar igual';

  @override
  String linkOpenFailed(String url) {
    return 'No se pudo abrir el enlace: $url';
  }

  @override
  String get customPreviewOfflineTitle => 'Sin conexión a internet';

  @override
  String get customPreviewOfflineMessage =>
      'No se detecta conexión a internet. Para guardar la plantilla el equipo necesita estar conectado. Compruebe su WiFi o datos móviles e inténtelo de nuevo.';

  @override
  String get customPreviewStallWarning =>
      'Sin progreso detectado (subida estancada). La red puede estar caída. Compruebe su conexión con el equipo.';

  @override
  String get customPreviewPauseButton => 'Pausar';

  @override
  String get customPreviewResumeButton => 'Reanudar';

  @override
  String get customPreviewCancelButton => 'Cancelar';

  @override
  String get customPreviewPausedLabel => 'Subida pausada';

  @override
  String get customPreviewCancelConfirmTitle => '¿Cancelar la subida?';

  @override
  String get customPreviewCancelConfirmMessage =>
      'Si cancela ahora se perderán los archivos ya subidos y la plantilla no se guardará. ¿Desea continuar?';

  @override
  String get customPreviewCancelConfirmKeep => 'Seguir subiendo';

  @override
  String get customPreviewCancelConfirmCancel => 'Sí, cancelar';

  @override
  String get customPreviewCancelledToast => 'Subida cancelada.';

  @override
  String get customItemAddImageSubLabel => 'jpg, png, webp · máx. 20 MB';

  @override
  String get customItemAddAudioSubLabel =>
      'mp3, wav, m4a, aac, ogg · máx. 30 MB';

  @override
  String get customItemAddVideoSubLabel => 'mp4, mov, webm, avi · máx. 3 GB';

  @override
  String errorUnsupportedImageFormat(String formats) {
    return 'Formato de imagen no permitido. Formatos aceptados: $formats.';
  }

  @override
  String errorUnsupportedAudioFormat(String formats) {
    return 'Formato de audio no permitido. Formatos aceptados: $formats.';
  }

  @override
  String errorUnsupportedVideoFormat(String formats) {
    return 'Formato de vídeo no permitido. Formatos aceptados: $formats.';
  }

  @override
  String get assessmentsListTitle => 'Evaluaciones diagnósticas';

  @override
  String get assessmentsListNewButton => 'Nueva Evaluación';

  @override
  String get assessmentsListEmpty =>
      'Este paciente no tiene evaluaciones registradas todavía.';

  @override
  String get assessmentsListLoadError =>
      'No se han podido cargar las evaluaciones.';

  @override
  String get assessmentTypeInitial => 'Evaluación inicial';

  @override
  String assessmentTypeReassessmentWithNumber(int number) {
    return 'Reevaluación nº $number';
  }

  @override
  String get assessmentStatusDraft => 'Estado: borrador';

  @override
  String get assessmentStatusInProgress => 'Estado: en curso';

  @override
  String get assessmentStatusClosed => 'Estado: cerrada';

  @override
  String get assessmentStatusArchived => 'Estado: archivada';

  @override
  String get assessmentCardOpen => 'Abrir';

  @override
  String get assessmentCardContinue => 'Continuar';

  @override
  String get assessmentCardDiscard => 'Descartar';

  @override
  String get assessmentDiscardConfirmTitle => 'Descartar borrador';

  @override
  String get assessmentDiscardConfirmMessage =>
      'Se eliminará esta evaluación en borrador. Esta acción no se puede deshacer.';

  @override
  String get assessmentDiscardConfirmCancel => 'Cancelar';

  @override
  String get assessmentDiscardConfirmAccept => 'Sí, descartar';

  @override
  String get assessmentDiscardError =>
      'No se ha podido descartar el borrador. Inténtalo de nuevo.';

  @override
  String get assessmentStartTitle => 'Nueva Evaluación';

  @override
  String get assessmentStartLoadError =>
      'No se ha podido comprobar el estado de las evaluaciones del paciente.';

  @override
  String get assessmentStartRetry => 'Reintentar';

  @override
  String get assessmentStartSummaryNone =>
      'Este paciente todavía no tiene ninguna evaluación registrada.';

  @override
  String get assessmentStartSummaryInitialOnly =>
      'Este paciente ya tiene su evaluación inicial creada.';

  @override
  String assessmentStartSummaryInitialAndReassessments(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Este paciente ya tiene su evaluación inicial y $count reevaluaciones.',
      one:
          'Este paciente ya tiene su evaluación inicial y $count reevaluación.',
    );
    return '$_temp0';
  }

  @override
  String get assessmentStartFirstTitle => 'Primera evaluación';

  @override
  String get assessmentStartFirstDescription =>
      'Esta es la evaluación inicial del paciente. Todos los campos arrancarán vacíos para rellenarlos desde cero.';

  @override
  String get assessmentStartFirstButton => 'Crear Evaluación';

  @override
  String get assessmentStartFirstDisabledTooltip =>
      'Este paciente ya tiene su evaluación inicial creada. Crea una reevaluación en su lugar.';

  @override
  String get assessmentStartReassessmentTitle => 'Reevaluación';

  @override
  String get assessmentStartReassessmentDescription =>
      'Los antecedentes familiares, de desarrollo y médicos se copian de la evaluación inicial. Podrás editarlos durante la reevaluación para reflejar el progreso del paciente.';

  @override
  String get assessmentStartReassessmentButton => 'Reevaluar';

  @override
  String get assessmentStartReassessmentDisabledTooltip =>
      'Antes de poder reevaluar hay que crear la evaluación inicial del paciente.';

  @override
  String get assessmentStartSessionError =>
      'No hay un usuario en sesión válido. Vuelve a iniciar sesión e inténtalo de nuevo.';

  @override
  String get assessmentStartCreateError =>
      'No se ha podido crear la evaluación. Inténtalo de nuevo.';

  @override
  String assessmentStartCreatedConfirmation(String id) {
    return 'Evaluación creada correctamente (id: $id).';
  }

  @override
  String get assessmentWizardPlaceholder =>
      'La pantalla de edición de la evaluación se activará en la siguiente entrega del sprint.';

  @override
  String get assessmentCardDraftBadge => 'BORRADOR';

  @override
  String get assessmentsListSortAscendingTooltip =>
      'Ordenar las reevaluaciones de la más antigua a la más reciente';

  @override
  String get assessmentsListSortDescendingTooltip =>
      'Ordenar las reevaluaciones de la más reciente a la más antigua';

  @override
  String get patientDetailAssessmentsButton => 'Evaluaciones diagnósticas';

  @override
  String get assessmentBlockAdministrative => 'Administrativo';

  @override
  String get assessmentBlockAnamnesis => 'Anamnesis';

  @override
  String get assessmentBlockExploredAreas => 'Áreas exploradas';

  @override
  String get assessmentBlockAppliedTests => 'Pruebas aplicadas';

  @override
  String get assessmentBlockDiagnosticPlan => 'Plan diagnóstico';

  @override
  String get assessmentWizardPrevious => 'Anterior';

  @override
  String get assessmentWizardNext => 'Siguiente';

  @override
  String get assessmentWizardClose => 'Cerrar';

  @override
  String assessmentWizardStepProgress(int current, int total) {
    return 'Paso $current de $total';
  }

  @override
  String get assessmentWizardBlockPlaceholder =>
      'Este bloque todavía no está disponible. Se desarrollará en los próximos sprints.';

  @override
  String get saveStatusSaving => 'Guardando…';

  @override
  String get saveStatusSaved => 'Guardado';

  @override
  String get saveStatusError => 'Error al guardar';

  @override
  String get saveStatusRetry => 'Reintentar';

  @override
  String get anamnesisBlockCommon => 'Datos comunes';

  @override
  String get anamnesisBlockCommonSubtitle =>
      'Motivo de consulta, antecedentes y datos generales';

  @override
  String get anamnesisBlockChild => 'Bloque infantil';

  @override
  String get anamnesisBlockChildSubtitle =>
      'Historia perinatal, desarrollo e hitos del lenguaje';

  @override
  String get anamnesisBlockAdult => 'Bloque adulto';

  @override
  String get anamnesisBlockAdultSubtitle =>
      'Historia educativa y laboral, antecedentes y hábitos';

  @override
  String get anamnesisFinalNotes => 'Notas finales';

  @override
  String get anamnesisFinalNotesSubtitle =>
      'Observaciones del logopeda al cierre del bloque';

  @override
  String get anamnesisNarrative => 'Narrativa libre';

  @override
  String anamnesisSummaryAgeYears(int years) {
    String _temp0 = intl.Intl.pluralLogic(
      years,
      locale: localeName,
      other: '$years años',
      one: '1 año',
    );
    return '$_temp0';
  }

  @override
  String get anamnesisSummaryAgeUnknown => 'edad no registrada';

  @override
  String get anamnesisSummaryActiveBlocks => 'Bloques activos';

  @override
  String get anamnesisToggleChildBlock => 'Activar bloque infantil';

  @override
  String get anamnesisToggleAdultBlock => 'Activar bloque adulto';

  @override
  String get anamnesisDropdownUnspecified => 'Sin especificar';

  @override
  String get anamnesisValueUnknown => 'Se desconoce';

  @override
  String get anamnesisCommonReason => 'Motivo de consulta';

  @override
  String get anamnesisCommonReferringProfessional => 'Profesional derivante';

  @override
  String get anamnesisCommonMedicalDiagnoses => 'Diagnósticos médicos';

  @override
  String get anamnesisCommonCurrentMedications => 'Medicación actual';

  @override
  String get anamnesisCommonFamilyHistory => 'Antecedentes familiares';

  @override
  String get anamnesisCommonMotherTongue => 'Lengua materna';

  @override
  String get anamnesisCommonLaterality => 'Lateralidad';

  @override
  String get anamnesisCommonPreviousTherapy => 'Terapia logopédica previa';

  @override
  String get anamnesisCommonPreviousAssessments => 'Evaluaciones previas';

  @override
  String get anamnesisCommonAdditionalInfo => 'Información adicional relevante';

  @override
  String get anamnesisChildPregnancyWeeks => 'Semanas de gestación al nacer';

  @override
  String get anamnesisChildDeliveryType => 'Tipo de parto';

  @override
  String get anamnesisChildPerinatalComplications =>
      'Complicaciones perinatales';

  @override
  String get anamnesisChildBirthWeight => 'Peso al nacer (gramos)';

  @override
  String get anamnesisChildBreastfeeding => 'Duración de la lactancia';

  @override
  String get anamnesisChildFeedingDifficulties =>
      'Dificultades de alimentación';

  @override
  String get anamnesisChildFirstWordsMonths => 'Primeras palabras (meses)';

  @override
  String get anamnesisChildFirstSentencesMonths => 'Primeras frases (meses)';

  @override
  String get anamnesisChildMotorMilestones => 'Hitos motores';

  @override
  String get anamnesisChildLanguageMilestones => 'Hitos del lenguaje';

  @override
  String get anamnesisChildSocialDevelopment => 'Desarrollo social';

  @override
  String get anamnesisChildSleepPatterns => 'Patrones de sueño';

  @override
  String get anamnesisChildCurrentSchooling => 'Escolarización actual';

  @override
  String get anamnesisChildSchoolSupport => 'Apoyo escolar';

  @override
  String get anamnesisChildAcademicPerformance => 'Rendimiento académico';

  @override
  String get anamnesisChildBehavioralConcerns => 'Preocupaciones conductuales';

  @override
  String get anamnesisChildPediatricConditions => 'Condiciones pediátricas';

  @override
  String get anamnesisChildEarInfections => 'Infecciones de oído previas';

  @override
  String get anamnesisAdultEducationLevel => 'Nivel educativo';

  @override
  String get anamnesisAdultCurrentOccupation => 'Ocupación actual';

  @override
  String get anamnesisAdultVocalDemands => 'Demandas vocales en el trabajo';

  @override
  String get anamnesisAdultLivingArrangement => 'Situación de convivencia';

  @override
  String get anamnesisAdultSocialSupport => 'Apoyo social';

  @override
  String get anamnesisAdultNeurologicalHistory => 'Antecedentes neurológicos';

  @override
  String get anamnesisAdultStrokeTbi => 'Historia de ictus o TCE';

  @override
  String get anamnesisAdultCognitiveComplaints => 'Quejas cognitivas';

  @override
  String get anamnesisAdultVoiceHistory => 'Historia de voz';

  @override
  String get anamnesisAdultSwallowingHistory => 'Historia de deglución';

  @override
  String get anamnesisAdultHearingHistory => 'Historia auditiva';

  @override
  String get anamnesisAdultSmokingHabits => 'Hábitos de tabaco';

  @override
  String get anamnesisAdultAlcoholHabits => 'Hábitos de alcohol';

  @override
  String get anamnesisAdultHydrationHabits => 'Hábitos de hidratación';

  @override
  String get anamnesisAdultSleepPatterns => 'Patrones de sueño';

  @override
  String get anamnesisAdultPreviousSurgeries => 'Cirugías previas';

  @override
  String get anamnesisAdultOccupationalExposures => 'Exposiciones laborales';

  @override
  String get anamnesisDeliveryVaginal => 'Vaginal';

  @override
  String get anamnesisDeliveryCesarean => 'Cesárea';

  @override
  String get anamnesisDeliveryInstrumental => 'Instrumental';

  @override
  String get anamnesisEducationNone => 'Sin estudios';

  @override
  String get anamnesisEducationPrimary => 'Primaria';

  @override
  String get anamnesisEducationSecondary => 'Secundaria';

  @override
  String get anamnesisEducationHighSchool => 'Bachillerato';

  @override
  String get anamnesisEducationVocational => 'Formación profesional';

  @override
  String get anamnesisEducationBachelor => 'Grado universitario';

  @override
  String get anamnesisEducationMaster => 'Máster';

  @override
  String get anamnesisEducationDoctorate => 'Doctorado';

  @override
  String get anamnesisLivingWithParents => 'Con padres o familia de origen';

  @override
  String get anamnesisLivingWithPartner => 'Con pareja';

  @override
  String get anamnesisLivingWithPartnerAndChildren => 'Con pareja e hijos';

  @override
  String get anamnesisLivingWithChildren => 'Con hijos';

  @override
  String get anamnesisLivingAlone => 'Solo/a';

  @override
  String get anamnesisLivingResidence => 'En residencia o centro';

  @override
  String get anamnesisLivingOther => 'Otra';

  @override
  String get anamnesisLateralityRight => 'Diestro';

  @override
  String get anamnesisLateralityLeft => 'Zurdo';

  @override
  String get anamnesisLateralityAmbidextrous => 'Ambidiestro';

  @override
  String get anamnesisMotherTongueSpanish => 'Español';

  @override
  String get anamnesisMotherTongueEnglish => 'Inglés';

  @override
  String get anamnesisMotherTongueCatalan => 'Catalán';

  @override
  String get anamnesisMotherTongueGalician => 'Gallego';

  @override
  String get anamnesisMotherTongueBasque => 'Euskera';

  @override
  String get anamnesisMotherTongueOther => 'Otra';

  @override
  String get severitySelectorUnspecified => 'Sin especificar';

  @override
  String get severityNormal => 'Normal';

  @override
  String get severityMild => 'Leve';

  @override
  String get severityModerate => 'Moderada';

  @override
  String get severitySevere => 'Grave';

  @override
  String get severityProfound => 'Muy grave';

  @override
  String get exploredAreaStatusActive => 'Activa';

  @override
  String get exploredAreaStatusNotAssessed => 'No evaluada';

  @override
  String get exploredAreaSpeech => 'Habla';

  @override
  String get exploredAreaLanguageComprehension => 'Lenguaje comprensivo';

  @override
  String get exploredAreaLanguageExpression => 'Lenguaje expresivo';

  @override
  String get exploredAreaReadingWriting => 'Lectoescritura';

  @override
  String get exploredAreaVoice => 'Voz';

  @override
  String get exploredAreaSwallowing => 'Deglución';

  @override
  String get exploredAreaHearing => 'Audición';

  @override
  String get exploredAreaPragmatics => 'Pragmática';

  @override
  String exploredAreasSummary(int active, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      active,
      locale: localeName,
      other: '$active áreas activas de $total',
      one: '1 área activa de $total',
      zero: 'Ninguna área activa de $total',
    );
    return '$_temp0';
  }

  @override
  String get exploredAreaDetailCancel => 'Cancelar';

  @override
  String get exploredAreaDetailSave => 'Guardar';

  @override
  String get exploredAreaDetailEnabledLabel => 'Área activa';

  @override
  String get exploredAreaDetailEnabledSubtitle =>
      'Marca esta área como evaluada en esta sesión';

  @override
  String get exploredAreaDetailSeverityLabel => 'Severidad clínica';

  @override
  String get exploredAreaDetailStructuredFindings => 'Hallazgos estructurados';

  @override
  String get exploredAreaDetailNarrative => 'Narrativa libre';

  @override
  String get exploredAreaDetailFollowUp => 'Seguimiento';

  @override
  String get exploredAreaDetailRequiresFollowUp =>
      'Requiere derivación especializada';

  @override
  String get exploredAreaDetailFollowUpNotes => 'Notas de derivación';

  @override
  String get exploredAreaDetailEvidence => 'Evidencias multimedia';

  @override
  String get exploredAreaDetailEvidencePlaceholder =>
      'La subida de evidencias se implementará en el Sprint 3.';

  @override
  String get exploredAreaDetailNotAssessedReasonLabel =>
      'Motivo de no evaluación';

  @override
  String get exploredAreaDetailNotAssessedReasonUnspecified =>
      'Sin especificar';

  @override
  String get exploredAreaDetailNotAssessedDetails => 'Detalles adicionales';

  @override
  String get notAssessedPatientRefused => 'El paciente no quiso o no colaboró';

  @override
  String get notAssessedTimeConstraints => 'Falta de tiempo en la sesión';

  @override
  String get notAssessedNotApplicable => 'No aplica al caso';

  @override
  String get notAssessedRequiresEquipment =>
      'Requiere equipamiento no disponible';

  @override
  String get notAssessedOther => 'Otro motivo';

  @override
  String get speechImpairedPhonemes =>
      'Fonemas alterados (separados por comas)';

  @override
  String get speechPhonologicalProcesses =>
      'Procesos fonológicos (separados por comas)';

  @override
  String get speechDisfluencyTypes =>
      'Tipos de disfluencia (separados por comas)';

  @override
  String get speechIntelligibilityPercent => 'Inteligibilidad estimada (%)';

  @override
  String get langComprehensionVocabulary => 'Comprensión de vocabulario';

  @override
  String get langComprehensionSimpleInstructions =>
      'Comprensión de órdenes simples';

  @override
  String get langComprehensionComplexInstructions =>
      'Comprensión de órdenes complejas';

  @override
  String get langComprehensionDiscourse => 'Comprensión de discurso';

  @override
  String get langExpressionVocabulary => 'Vocabulario expresivo';

  @override
  String get langExpressionMorphosyntax => 'Morfosintaxis';

  @override
  String get langExpressionSentences => 'Construcción de frases';

  @override
  String get langExpressionNarrative => 'Discurso narrativo';

  @override
  String get langExpressionWordRetrieval => 'Dificultades de acceso léxico';

  @override
  String get readingWritingDecoding => 'Decodificación';

  @override
  String get readingWritingComprehension => 'Comprensión lectora';

  @override
  String get readingWritingSpontaneous => 'Escritura espontánea';

  @override
  String get readingWritingDictation => 'Escritura al dictado';

  @override
  String get readingWritingDifficulties => 'Dificultades detectadas';

  @override
  String get voiceQuality => 'Calidad vocal';

  @override
  String get voicePitch => 'Tono';

  @override
  String get voiceLoudness => 'Intensidad';

  @override
  String get voiceResonance => 'Resonancia';

  @override
  String get voiceBreathing => 'Patrón respiratorio';

  @override
  String get voiceHygiene => 'Hábitos de higiene vocal';

  @override
  String get swallowingOralPhase => 'Fase oral';

  @override
  String get swallowingPharyngealPhase => 'Fase faríngea';

  @override
  String get swallowingEsophagealPhase => 'Fase esofágica';

  @override
  String get swallowingAspirationSigns => 'Signos de aspiración';

  @override
  String get swallowingProblematicConsistencies =>
      'Consistencias problemáticas (separadas por comas)';

  @override
  String get hearingScreening => 'Resultado del screening';

  @override
  String get hearingAidUse => 'Uso de audífonos o implantes';

  @override
  String get hearingAudiometry => 'Antecedentes de audiometría';

  @override
  String get hearingOtolaryngology => 'Antecedentes ORL';

  @override
  String get pragmaticsTurnTaking => 'Turnos conversacionales';

  @override
  String get pragmaticsEyeContact => 'Contacto ocular';

  @override
  String get pragmaticsTopicMaintenance => 'Mantenimiento del tema';

  @override
  String get pragmaticsNonLiteral => 'Lenguaje no literal';

  @override
  String get pragmaticsContextAdjustment => 'Adecuación al contexto';

  @override
  String get exploredAreaDetailDiscard => 'Descartar cambios';

  @override
  String get exploredAreaDetailUnsavedChanges => 'Tienes cambios sin guardar';

  @override
  String get exploredAreaDetailDiscardConfirmTitle => 'Descartar cambios';

  @override
  String get exploredAreaDetailDiscardConfirmMessage =>
      'Vas a perder los cambios que hiciste en esta área. ¿Quieres continuar?';

  @override
  String get exploredAreaDetailDiscardConfirmCancel => 'Seguir editando';

  @override
  String get exploredAreaDetailDiscardConfirmAccept => 'Descartar';

  @override
  String get exploredAreaDetailClearTooltip =>
      'Borrar todos los datos de esta área';

  @override
  String get exploredAreaDetailClearConfirmTitle => 'Borrar datos del área';

  @override
  String get exploredAreaDetailClearConfirmMessage =>
      'Vas a borrar todos los datos clínicos registrados en esta área. Esta acción no se puede deshacer.';

  @override
  String get exploredAreaDetailClearConfirmCancel => 'Cancelar';

  @override
  String get exploredAreaDetailClearConfirmAccept => 'Borrar';

  @override
  String get numericFieldOnlyDigits => 'Este campo solo acepta números';

  @override
  String get exploredAreaDetailDiscardTooltip =>
      'Descartar todos los cambios hechos en esta área';

  @override
  String get exploredAreaDetailDiscardNothingTooltip => 'Cerrar esta pantalla';

  @override
  String get exploredAreaDetailSaveTooltip =>
      'Guardar los cambios en esta área';

  @override
  String get exploredAreaDetailSaveDisabledTooltip =>
      'Haz algún cambio para poder guardar';

  @override
  String numericFieldMaxValue(int max) {
    return 'El valor máximo permitido es $max';
  }
}
