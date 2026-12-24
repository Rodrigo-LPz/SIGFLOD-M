// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'SIGFLOD';

  @override
  String get appSubtitle => 'SIGFLOD ⁓ Speech Therapy';

  @override
  String get developedBy => 'Developed by Rodrigo López';

  @override
  String get portalTitle => 'Management Portal';

  @override
  String get accessAs => 'Sign In As:';

  @override
  String get roleLogopeda => 'Speech Therapist';

  @override
  String get roleFamiliar => 'Family Member';

  @override
  String get createAccount => 'Create Account';

  @override
  String get createAccountFutureNotice =>
      'Account creation will be implemented in a later phase.';

  @override
  String get emailLabel => 'Email address';

  @override
  String get emailHint => 'Enter your email address...';

  @override
  String get passwordLabel => 'Password';

  @override
  String get passwordHint => 'Enter your password...';

  @override
  String get acceptTerms => 'I accept the terms of service and privacy policy.';

  @override
  String get accessButton => 'Sign in';

  @override
  String get noAccountQuestion => 'Don\'t have an account? Sign up here.';

  @override
  String get errorEmailRequired => 'Email address is required.';

  @override
  String get errorPasswordRequired => 'Password is required.';

  @override
  String get errorInvalidEmail => 'Enter a valid email address.';

  @override
  String get errorShortPassword =>
      'The password must be at least 6 characters long.';

  @override
  String get errorTermsRequired =>
      'You must accept the terms and privacy policy.';

  @override
  String get errorSessionMissing => 'The user session could not be retrieved.';

  @override
  String get errorProfileNotFound =>
      'The user profile was not found in the system.';

  @override
  String get errorRoleMismatch =>
      'The credentials do not match the selected profile.';

  @override
  String get errorUnexpected =>
      'An unexpected error occurred. Please try again.';

  @override
  String get errorUserNotFound => 'No account exists with this email address.';

  @override
  String get errorWrongPassword => 'The password entered is incorrect.';

  @override
  String get errorBadEmailFormat => 'The email address format is not valid.';

  @override
  String get errorUserDisabled => 'This account has been disabled.';

  @override
  String get errorTooManyRequests =>
      'Too many failed attempts. Please try again later.';

  @override
  String get errorInvalidCredential =>
      'Invalid credentials. Check your email and password.';

  @override
  String get errorGenericAuth => 'Authentication error. Please try again.';

  @override
  String get welcome => 'Welcome';

  @override
  String get quickAccess => 'Quick Access';

  @override
  String get myPatients => 'My Patients';

  @override
  String get templates => 'Templates';

  @override
  String get newActivity => 'New Activity';

  @override
  String get recommendedActivities => 'Recommended Activities';

  @override
  String get noTemplatesAvailable => 'No templates available yet.';

  @override
  String get latestProgress => 'Latest Progress';

  @override
  String get noActivitiesYet => 'No activities registered yet.';

  @override
  String get logoutTooltip => 'Sign out';

  @override
  String get patientsListTitle => 'Patient List';

  @override
  String get patientSelectorTitle => 'Select Patient';

  @override
  String get addPatient => 'Add Patient';

  @override
  String get searchPatient => 'Search patient';

  @override
  String get searchPatientHint => 'Search patient...';

  @override
  String get noPatientsRegistered => 'No patients registered yet.';

  @override
  String get patientFileTitle => 'Patient File';

  @override
  String get birthDateLabel => 'Date of birth';

  @override
  String get initialDiagnosisLabel => 'Initial Diagnosis';

  @override
  String get noInitialDiagnosis => 'No initial diagnosis';

  @override
  String get observationsLabel => 'Observations';

  @override
  String get noObservations => 'No observations recorded';

  @override
  String get addImage => 'Add Image';

  @override
  String get registerActivity => 'Register Activity';

  @override
  String get editPatientFile => 'Edit File';

  @override
  String get imagesFutureNotice =>
      'Image management will be implemented in a later phase.';

  @override
  String get activityHistory => 'Activity History';

  @override
  String get noActivitiesForPatient =>
      'This patient has no activities registered yet.';

  @override
  String get templatesTitle => 'Templates';

  @override
  String get templateSelectorTitle => 'Select Template';

  @override
  String get createNewActivity => 'Create/Add New Activity';

  @override
  String get availableTemplates => 'Available Templates';

  @override
  String get registerActivityTitle => 'Register Activity';

  @override
  String get patientSection => 'Patient';

  @override
  String get selectPatient => 'Select Patient';

  @override
  String get noneSelectedPatient => 'None selected';

  @override
  String get templateSection => 'Template';

  @override
  String get selectTemplate => 'Select Template';

  @override
  String get noneSelectedTemplate => 'None selected';

  @override
  String get configurationSection => 'Configuration';

  @override
  String get repetitionsLabel => 'No. of repetitions';

  @override
  String get timeLabel => 'Time (min)';

  @override
  String get guidedModeLabel => 'Guided mode';

  @override
  String get startActivity => 'Start Activity';

  @override
  String get errorSelectPatient => 'Select a patient to continue.';

  @override
  String get errorSelectTemplate => 'Select a template to continue.';

  @override
  String activityRegistered(Object name) {
    return 'Activity registered for $name.';
  }

  @override
  String get repetitionsShort => 'Repetitions';

  @override
  String get timeShort => 'Time';

  @override
  String get guidedShort => 'Guided';

  @override
  String get yesShort => 'Yes';

  @override
  String get noShort => 'No';

  @override
  String get editPatientTitle => 'Edit Patient';

  @override
  String get registerPatientTitle => 'Register Patient';

  @override
  String get basicInfoSection => 'Basic Information';

  @override
  String get clinicalInfoSection => 'Clinical Information';

  @override
  String get firstNameLabel => 'First name';

  @override
  String get surnameLabel => 'Surname';

  @override
  String get birthDateLabelField => 'Date of birth';

  @override
  String get birthDateHint => 'Select a date';

  @override
  String get diagnosisLabelField => 'Initial diagnosis';

  @override
  String get observationsLabelField => 'Observations';

  @override
  String get saveChanges => 'Save Changes';

  @override
  String get savePatient => 'Save Patient';

  @override
  String get errorPatientRequiredFields =>
      'You must fill in at least first name, surname, and date of birth.';

  @override
  String get templateTypeTitle => 'Template Type';

  @override
  String get templateTypeQuestion =>
      'What type of activity do you want to create?';

  @override
  String get templateTypeComprehension => 'Comprehension';

  @override
  String get templateTypeMotor => 'Motor';

  @override
  String get templateTypeVocabulary => 'Vocabulary';

  @override
  String get templateTypePhonemes => 'Phonemes / Pronunciation';

  @override
  String get templateTypeSequences => 'Sequences';

  @override
  String get templateTypeCustom => 'Custom';

  @override
  String templateConfigTitle(Object type) {
    return 'Template: $type';
  }

  @override
  String get basicConfigSection => 'Basic Configuration';

  @override
  String get templateNameLabel => 'Template Name';

  @override
  String get objectiveLabel => 'Objective';

  @override
  String get recommendedAgeLabel => 'Recommended Age';

  @override
  String get levelLabel => 'Level';

  @override
  String get levelInitial => 'Initial';

  @override
  String get levelMedium => 'Medium';

  @override
  String get levelAdvanced => 'Advanced';

  @override
  String get templateObservationsLabel => 'Observations';

  @override
  String get continueButton => 'Continue';

  @override
  String get errorTemplateRequiredFields =>
      'You must fill in at least name, objective, and recommended age.';

  @override
  String get wordsTitle => 'Words';

  @override
  String get noWordsYet => 'No words have been added yet.';

  @override
  String get addNewWord => 'Add new word';

  @override
  String get newWordLabel => 'Type a new word';

  @override
  String get newWordHint => 'Type a word...';

  @override
  String get addWordButton => 'Add Word';

  @override
  String get errorEmptyWord => 'You must type a word before adding it.';

  @override
  String get errorDuplicatedWord => 'That word is already in the template.';

  @override
  String get errorTemplateMissing =>
      'The base template could not be retrieved.';

  @override
  String get errorEmptyWordList =>
      'You must add at least one word to the template.';

  @override
  String get finalSettingsTitle => 'Final Settings';

  @override
  String get repetitionsSetting => 'No. of Repetitions';

  @override
  String get guidedModeSetting => 'Guided Mode';

  @override
  String get timeLimitSetting => 'Time Limit (min)';

  @override
  String get soundsSetting => 'Sounds';

  @override
  String get feedbackSetting => 'Feedback';

  @override
  String get positiveReinforcementSetting => 'Positive Reinforcement';

  @override
  String get previewButton => 'Preview';

  @override
  String get errorTemplateConfigMissing =>
      'The configured template could not be retrieved.';

  @override
  String get previewTitle => 'Preview';

  @override
  String get activityPreviewTitle => 'Activity Preview';

  @override
  String get errorPreviewTemplateMissing =>
      'The template could not be loaded for preview.';

  @override
  String get backToTemplates => 'Back to Templates';

  @override
  String get backToActivity => 'Back to Activity';

  @override
  String get typeLabel => 'Type';

  @override
  String get repeatWordsLabel => 'Repeat the words:';

  @override
  String get noWordsInTemplate => 'The template contains no words.';

  @override
  String get closePreview => 'Close Preview';

  @override
  String get saveButton => 'Save';

  @override
  String get attendanceSection => 'Attendance';

  @override
  String get attendedToggle => 'Attended';

  @override
  String get absentToggle => 'Absent';

  @override
  String get appointmentDateLabel => 'Appointment Date';

  @override
  String get appointmentDateHint => 'Select a date';

  @override
  String get appointmentScheduleLabel => 'Schedule';

  @override
  String get startTimeLabel => 'From';

  @override
  String get endTimeLabel => 'To';

  @override
  String get selectTimeHint => 'Select time';

  @override
  String get registerAbsence => 'Register Absence';

  @override
  String absenceRegistered(Object name) {
    return 'Absence registered for $name.';
  }

  @override
  String get errorMissingAppointmentDate => 'Select the appointment date.';

  @override
  String get errorMissingStartTime => 'Select the start time.';

  @override
  String get errorMissingEndTime => 'Select the end time.';

  @override
  String get errorInvalidSchedule =>
      'The start time must be earlier than the end time.';

  @override
  String get absentBadge => 'Absence';

  @override
  String get attendedBadge => 'Attendance';

  @override
  String get exportFullReport => 'Export Full Report';

  @override
  String get exportRangeReport => 'Export Report by Date';

  @override
  String get rangeReportTitle => 'Report by Date';

  @override
  String get rangeStartLabel => 'From';

  @override
  String get rangeEndLabel => 'To';

  @override
  String get rangePickHint => 'Select a date';

  @override
  String get generateReport => 'Generate Report';

  @override
  String get errorMissingRangeStart => 'Select the start date.';

  @override
  String get errorMissingRangeEnd => 'Select the end date.';

  @override
  String get errorInvalidRange =>
      'The start date must be earlier than or equal to the end date.';

  @override
  String get errorNoActivitiesInRange =>
      'No activities recorded in the selected range.';

  @override
  String get noPatientsFound => 'No patients match the search.';

  @override
  String get errorInvalidNameChar =>
      'Only letters, spaces, hyphens, and apostrophes are allowed.';

  @override
  String get errorInvalidTemplateNameChar =>
      'Only letters, numbers, spaces, hyphens, and underscores are allowed.';

  @override
  String get errorInvalidAgeChar =>
      'Only numbers and hyphens are allowed to indicate the range.';

  @override
  String get errorInvalidAgeFormat =>
      'Enter a valid age (between 0 and 99 years) or an allowed range (e.g. 5-8). No more than 2 digits are allowed per number before and after the hyphen.';

  @override
  String get recommendedAgeHint => 'E.g.: 5-8';

  @override
  String get deletePatient => 'Delete Patient';

  @override
  String get deleteTemplate => 'Delete Template';

  @override
  String get confirmDeletePatientTitle => 'Delete patient?';

  @override
  String get confirmDeletePatientMessage =>
      'This will delete the patient and all their recorded activities. This action cannot be undone.';

  @override
  String get confirmDeleteTemplateTitle => 'Delete template?';

  @override
  String get confirmDeleteTemplateMessage =>
      'This will delete the template, but the activities of patients who used it will remain in their history. This action cannot be undone.';

  @override
  String get cancelAction => 'Cancel';

  @override
  String get confirmAction => 'Delete';

  @override
  String get patientDeleted => 'Patient deleted successfully.';

  @override
  String get templateDeleted => 'Template deleted successfully.';

  @override
  String get editTemplateTitle => 'Edit Template';

  @override
  String get editTemplate => 'Edit Template';

  @override
  String get createAccountTitle => 'Create Account';

  @override
  String get createAccountSubtitle => 'Access for family members';

  @override
  String get firstNameRegisterLabel => 'First name';

  @override
  String get firstNameRegisterHint => 'Enter your first name...';

  @override
  String get firstSurnameLabel => 'First surname';

  @override
  String get firstSurnameHint => 'Enter your first surname...';

  @override
  String get secondSurnameLabel => 'Second surname';

  @override
  String get secondSurnameHint => 'Enter your second surname...';

  @override
  String get confirmPasswordLabel => 'Confirm password';

  @override
  String get confirmPasswordHint => 'Enter your password again...';

  @override
  String get invitationCodeLabel => 'Patient invitation code';

  @override
  String get invitationCodeHint => 'E.g.: A3X9-B2K7';

  @override
  String get registerButton => 'Register';

  @override
  String get alreadyHaveAccount => 'Already have an account? Sign in.';

  @override
  String get errorAllFieldsRequired => 'All fields are required.';

  @override
  String get errorPasswordMismatch => 'Passwords do not match.';

  @override
  String get errorEmailInUse =>
      'An account already exists with this email address.';

  @override
  String get errorWeakPassword => 'The password is too weak.';

  @override
  String get errorInvitationNotFound =>
      'The invitation code is invalid or has already been used.';

  @override
  String get errorInvitationFormat =>
      'The code must follow the format AAAA-AAAA (letters and digits).';

  @override
  String get errorPatientNotFound =>
      'The patient linked to the invitation does not exist.';

  @override
  String get registrationSuccessTitle => 'Account created successfully';

  @override
  String get registrationSuccessMessage =>
      'We have sent you a verification email. Please open it to activate your account before signing in.';

  @override
  String get continueAction => 'Continue';

  @override
  String get emailNotVerifiedTitle => 'Verify your email address';

  @override
  String get emailNotVerifiedMessage =>
      'Before continuing, please open the link we sent to your email and try again.';

  @override
  String get resendVerification => 'Resend Verification Email';

  @override
  String get verificationSent => 'Verification email resent.';

  @override
  String get checkAgainButton => 'I Have Verified';

  @override
  String get generateInvitationCode => 'Generate Invitation Code';

  @override
  String get invitationCodeGeneratedTitle => 'Code Generated';

  @override
  String get invitationCodeGeneratedMessage =>
      'Hand this code to the family member so they can register. It can only be used once.';

  @override
  String get copyCodeAction => 'Copy Code';

  @override
  String get codeCopiedSnack => 'Code copied to clipboard.';

  @override
  String get choosePhotoSource => 'How do you want to add the photo?';

  @override
  String get photoFromGallery => 'Choose from Gallery';

  @override
  String get photoFromCamera => 'Take a Photo';

  @override
  String get removePhoto => 'Remove Photo';

  @override
  String get changePhoto => 'Change Photo';

  @override
  String get confirmRemovePhotoTitle => 'Remove photo?';

  @override
  String get confirmRemovePhotoMessage =>
      'The patient\'s current photo will be removed. You can add another whenever you want.';

  @override
  String get photoUpdated => 'Photo updated successfully.';

  @override
  String get photoRemoved => 'Photo removed successfully.';

  @override
  String get errorPhotoUploadFailed =>
      'Failed to upload the photo. Please try again.';

  @override
  String get phonemeTypeSimple => 'Simple';

  @override
  String get phonemeTypeMultiple => 'Multiple';

  @override
  String get phonemeTypeBlend => 'Blend';

  @override
  String get phonemePositionInitial => 'Initial';

  @override
  String get phonemePositionMiddle => 'Middle';

  @override
  String get phonemePositionFinal => 'Final';

  @override
  String get phonemePositionBlend => 'Blend';

  @override
  String get motorGroupLips => 'Lips';

  @override
  String get motorGroupTongue => 'Tongue';

  @override
  String get motorGroupCheeks => 'Cheeks';

  @override
  String get motorGroupJaw => 'Jaw';

  @override
  String get motorGroupPalate => 'Palate';

  @override
  String get motorGroupBreath => 'Breath';

  @override
  String get comprehensionModalityReading => 'Reading';

  @override
  String get comprehensionModalityListening => 'Listening';

  @override
  String get vocabularyModeNaming => 'Naming';

  @override
  String get vocabularyModeRiddle => 'Riddle';

  @override
  String get vocabularyModeCategorization => 'Categorization';

  @override
  String get customItemEditorTitleNew => 'New Item';

  @override
  String get customItemEditorTitleEdit => 'Edit Item';

  @override
  String get customItemTextLabel => 'Item text';

  @override
  String get customItemTextHint => 'Enter the text the patient will see';

  @override
  String get customItemSectionImage => 'Image';

  @override
  String get customItemSectionAudio => 'Audio';

  @override
  String get customItemSectionVideo => 'Video';

  @override
  String get customItemAddImage => 'Add image';

  @override
  String get customItemChangeImage => 'Change image';

  @override
  String get customItemRemoveImage => 'Remove image';

  @override
  String get customItemAddAudio => 'Add audio';

  @override
  String get customItemChangeAudio => 'Change audio';

  @override
  String get customItemRemoveAudio => 'Remove audio';

  @override
  String get customItemAddVideo => 'Add video';

  @override
  String get customItemChangeVideo => 'Change video';

  @override
  String get customItemRemoveVideo => 'Remove video';

  @override
  String get customItemSaveButton => 'Save Item';

  @override
  String get customItemImagePreview => 'Selected image';

  @override
  String get customItemAudioPreview => 'Selected audio';

  @override
  String get customItemVideoPreview => 'Selected video';

  @override
  String get customItemErrorEmptyText => 'The item text cannot be empty.';

  @override
  String get customItemConfirmRemoveImageTitle => 'Remove image';

  @override
  String get customItemConfirmRemoveImageMessage =>
      'Are you sure you want to remove the image from this item?';

  @override
  String get customItemConfirmRemoveAudioTitle => 'Remove audio';

  @override
  String get customItemConfirmRemoveAudioMessage =>
      'Are you sure you want to remove the audio from this item?';

  @override
  String get customItemConfirmRemoveVideoTitle => 'Remove video';

  @override
  String get customItemConfirmRemoveVideoMessage =>
      'Are you sure you want to remove the video from this item?';

  @override
  String get customContentTitle => 'Template Content';

  @override
  String get customContentEmpty => 'You haven\'t added any items yet.';

  @override
  String get customContentEmptyHint =>
      'Tap the button to create the first one.';

  @override
  String get customContentAddItem => 'Add Item';

  @override
  String customContentItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '1 item',
      zero: 'No items',
    );
    return '$_temp0';
  }

  @override
  String get customContentReorderHint =>
      'Press and hold an item, then drag to reorder the list.';

  @override
  String get customContentConfirmRemoveItemTitle => 'Remove item';

  @override
  String get customContentConfirmRemoveItemMessage =>
      'Are you sure you want to remove this item from the template?';

  @override
  String get customContentErrorEmpty =>
      'You must add at least one item before continuing.';

  @override
  String get customContentContinueButton => 'Continue to settings';

  @override
  String get customItemBadgeImage => 'Image';

  @override
  String get customItemBadgeAudio => 'Audio';

  @override
  String get customItemBadgeVideo => 'Video';

  @override
  String get mediaViewerClose => 'Close';

  @override
  String get mediaViewerImageTitle => 'Image preview';

  @override
  String get mediaViewerAudioTitle => 'Audio player';

  @override
  String get mediaViewerVideoTitle => 'Video player';

  @override
  String get mediaViewerImageHint => 'Pinch to zoom in or out of the image.';

  @override
  String get mediaViewerAudioPlay => 'Play';

  @override
  String get mediaViewerAudioPause => 'Pause';

  @override
  String get mediaViewerErrorLoad =>
      'Failed to load the file. Please try again.';

  @override
  String get mediaViewerSkipBack => 'Skip back 10 seconds';

  @override
  String get mediaViewerSkipForward => 'Skip forward 10 seconds';

  @override
  String get mediaViewerSpeed => 'Playback speed';

  @override
  String mediaViewerSpeedCurrent(String speed) {
    return '${speed}x';
  }

  @override
  String get genderLabel => 'Gender';

  @override
  String get genderMale => 'Male';

  @override
  String get genderFemale => 'Female';

  @override
  String get errorGenderRequired => 'You must select a gender.';

  @override
  String get phoneSectionTitle => 'Contact Phone(s)';

  @override
  String get phoneNumberLabel => 'Phone number';

  @override
  String get phoneNumberHint => 'E.g.: 600 123 456';

  @override
  String get phoneOwnerLabel => 'Who does the phone belong to?';

  @override
  String get phoneOwnerPatient => 'Patient';

  @override
  String get phoneOwnerMother => 'Mother';

  @override
  String get phoneOwnerFather => 'Father';

  @override
  String get phoneOwnerGuardian => 'Guardian';

  @override
  String get phoneOwnerSibling => 'Sibling';

  @override
  String get phoneOwnerGrandparent => 'Grandparent';

  @override
  String get phoneOwnerOtherRelative => 'Other relative';

  @override
  String get phoneOwnerOtherRelativeSpecifyLabel =>
      'Specify the patient — contact relationship (\"Other relative\")';

  @override
  String get phoneOwnerOtherRelativeSpecifyHint => 'E.g.: Aunt, Neighbour';

  @override
  String get addPhoneButton => 'Add phone';

  @override
  String get removePhoneTooltip => 'Remove this phone';

  @override
  String get errorPhoneRequired => 'You must enter the phone number.';

  @override
  String get errorPhoneOwnerRequired =>
      'You must indicate who the phone belongs to.';

  @override
  String get errorPhoneOwnerDetailRequired =>
      'You must specify the family relationship.';

  @override
  String get errorAtLeastOnePhone =>
      'You must register at least one contact phone.';

  @override
  String get errorMaxPhonesReached =>
      'You can register up to 5 contact phones.';

  @override
  String get errorDuplicatePhone =>
      'There are duplicated phone numbers in the list.';

  @override
  String get errorReviewHighlightedFields =>
      'Please review the fields highlighted in red.';

  @override
  String get errorGenericFieldRequired => 'This field is required.';

  @override
  String get schoolLabel => 'School';

  @override
  String get schoolHint => 'School name';

  @override
  String get schoolTypeLabel => 'School type';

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
  String get schoolTypeNursery => 'Nursery';

  @override
  String get schoolTypeOther => 'Other';

  @override
  String get schoolTypeOtherSpecifyLabel => 'Specify the school type';

  @override
  String get schoolTypeOtherSpecifyHint => 'E.g.: Private school';

  @override
  String get professionLabel => 'Profession';

  @override
  String get professionHint => 'E.g.: Nurse, Medical student';

  @override
  String get errorDiagnosisRequired => 'The initial diagnosis is required.';

  @override
  String get errorNameRequired => 'First name is required.';

  @override
  String get errorSurnameRequired => 'Surname is required.';

  @override
  String get errorBirthDateRequired => 'Birth date is required.';

  @override
  String get errorPhoneInvalidLength => 'The phone number must have 9 digits.';

  @override
  String get errorPhoneInvalidPrefix =>
      'The number must start with 6 or 7 (mobile).';

  @override
  String get errorPhoneMaxLengthReached =>
      'The number can\'t be longer than 9 digits.';

  @override
  String get errorFieldTooLong =>
      'This field exceeds the maximum length allowed.';

  @override
  String get errorInvalidPhoneChar => 'The phone field only accepts digits.';

  @override
  String get errorInvalidFreeTextChar => 'Character not allowed in this field.';

  @override
  String get errorSchoolCustomTypeRequired =>
      'You must specify the school type.';

  @override
  String get errorFieldMustStartWithLetterOrDigit =>
      'The field must start with a letter or a digit.';

  @override
  String get examineButton => 'Examine patient';

  @override
  String get examineComingSoon =>
      'The diagnostic examination will be available soon.';

  @override
  String get importDiagnosisButton => 'Attach evaluation report';

  @override
  String get importObservationsButton => 'Attach follow-up report';

  @override
  String get importFeatureComingSoon =>
      'Document import will be available soon.';

  @override
  String get errorFieldMaxLengthReached =>
      'You have reached this field\'s character limit.';

  @override
  String get loginAsLogopedaBadge => 'Signing in as Speech Therapist';

  @override
  String get loginAsFamiliarBadge => 'Signing in as Family Member';

  @override
  String get errorPickStartDateFirst => 'Select the start date first.';

  @override
  String get errorPickStartTimeFirst => 'Select the start time first.';

  @override
  String errorEndTimeMustBeAfter(String startTime) {
    return 'The end time must be after $startTime.';
  }

  @override
  String patientAgeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count years old',
      one: '1 year old',
    );
    return '$_temp0';
  }

  @override
  String patientAgeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count months old',
      one: '1 month old',
    );
    return '$_temp0';
  }

  @override
  String get genderHintSelect => 'Select a gender';

  @override
  String get genderSheetTitle => 'Select the gender';

  @override
  String get customPreviewTitle => 'Template Preview';

  @override
  String get customPreviewGeneralSection => 'General Data';

  @override
  String get customPreviewContentSection => 'Content';

  @override
  String get customPreviewSettingsSection => 'Final Settings';

  @override
  String customPreviewItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '1 item',
      zero: 'No items',
    );
    return '$_temp0';
  }

  @override
  String get customPreviewFieldName => 'Name';

  @override
  String get customPreviewFieldObjective => 'Objective';

  @override
  String get customPreviewFieldAge => 'Age';

  @override
  String get customPreviewFieldLevel => 'Level';

  @override
  String get customPreviewFieldObservations => 'Observations';

  @override
  String get customPreviewFieldRepetitions => 'Repetitions';

  @override
  String get customPreviewFieldTimeLimit => 'Time limit';

  @override
  String get customPreviewFieldGuidedMode => 'Guided mode';

  @override
  String get customPreviewFieldSounds => 'Sounds';

  @override
  String get customPreviewFieldFeedback => 'Feedback';

  @override
  String get customPreviewFieldPositiveReinforcement =>
      'Positive reinforcement';

  @override
  String customPreviewMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minutes',
      one: '1 minute',
    );
    return '$_temp0';
  }

  @override
  String get customPreviewYes => 'Yes';

  @override
  String get customPreviewNo => 'No';

  @override
  String customPreviewItemNumber(int number) {
    return 'Item $number';
  }

  @override
  String get customPreviewItemNoMedia => 'No media';

  @override
  String get customPreviewObservationsEmpty => 'No observations';

  @override
  String get customPreviewSaveButton => 'Save Template';

  @override
  String get customPreviewSaving => 'Saving template…';

  @override
  String customPreviewSavingUploading(int current, int total) {
    return 'Uploading files ($current of $total)…';
  }

  @override
  String get customPreviewSavingFinalizing => 'Finalizing save…';

  @override
  String get customPreviewSuccess => 'Template saved successfully.';

  @override
  String get customPreviewErrorTitle => 'Save error';

  @override
  String get customPreviewErrorUploadMessage =>
      'One of the template files could not be uploaded. Check your connection and try again.';

  @override
  String get customPreviewErrorFirestoreMessage =>
      'The template could not be saved to the database. Check your connection and try again.';

  @override
  String get customPreviewErrorRetry => 'Retry';

  @override
  String get customPreviewErrorCancel => 'Cancel';

  @override
  String customPreviewUploadingLabel(int current, int total) {
    return 'Uploading files ($current of $total)';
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
    return 'Remaining: $remaining · Elapsed: $elapsed';
  }

  @override
  String customPreviewTimeElapsedOnlyLine(String elapsed) {
    return 'Elapsed: $elapsed';
  }

  @override
  String get customPreviewMediaImage => 'Image';

  @override
  String get customPreviewMediaAudio => 'Audio';

  @override
  String get customPreviewMediaVideo => 'Video';

  @override
  String durationSecondsShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sec',
      one: '1 sec',
    );
    return '$_temp0';
  }

  @override
  String durationMinutesSecondsShort(int minutes, int seconds) {
    return '$minutes min $seconds sec';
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
  String get heavyFileDialogTitle => 'Large file detected';

  @override
  String heavyFileDialogBodyImage(String sizeLabel) {
    return 'The image you selected weighs $sizeLabel. This will make the upload slower and make it harder for the patient to open the template. You can use it as-is, but keep in mind that the upload and later download will be slower.';
  }

  @override
  String heavyFileDialogBodyAudio(String sizeLabel) {
    return 'The audio you selected weighs $sizeLabel. This will make the upload slower and make it harder for the patient to open the template. You can use it as-is, but keep in mind that the upload and later download will be slower.';
  }

  @override
  String heavyFileDialogBodyVideo(String sizeLabel) {
    return 'The video you selected weighs $sizeLabel. This will make the upload slower and make it harder for the patient to open the template. You can use it as-is, but keep in mind that the upload and later download will be slower.';
  }

  @override
  String get heavyFileDialogRecommendationIntro =>
      'If maximum quality is not essential for this resource, and if you consider it appropriate, you can compress it (reduce its weight) with free, high-quality and reliable tools such as:';

  @override
  String heavyFileDialogRecommendationImageTools(String tool1, String tool2) {
    return 'For images: $tool1 or $tool2.';
  }

  @override
  String heavyFileDialogRecommendationAudioTools(String tool1, String tool2) {
    return 'For audio: $tool1 or $tool2.';
  }

  @override
  String heavyFileDialogRecommendationVideoTools(String tool1, String tool2) {
    return 'For video: $tool1 or $tool2.';
  }

  @override
  String get heavyFileDialogChangeFile => 'Change file';

  @override
  String get heavyFileDialogUseAnyway => 'Use anyway';

  @override
  String linkOpenFailed(String url) {
    return 'Could not open link: $url';
  }

  @override
  String get customPreviewOfflineTitle => 'No internet connection';

  @override
  String get customPreviewOfflineMessage =>
      'No internet connection detected. To save the template the device needs to be connected. Please check your WiFi or mobile data and try again.';

  @override
  String get customPreviewStallWarning =>
      'No progress detected (upload stalled). The network may be down. Please check your device\'s connection.';

  @override
  String get customPreviewPauseButton => 'Pause';

  @override
  String get customPreviewResumeButton => 'Resume';

  @override
  String get customPreviewCancelButton => 'Cancel';

  @override
  String get customPreviewPausedLabel => 'Upload paused';

  @override
  String get customPreviewCancelConfirmTitle => 'Cancel upload?';

  @override
  String get customPreviewCancelConfirmMessage =>
      'If you cancel now, the already-uploaded files will be lost and the template will not be saved. Do you want to continue?';

  @override
  String get customPreviewCancelConfirmKeep => 'Keep uploading';

  @override
  String get customPreviewCancelConfirmCancel => 'Yes, cancel';

  @override
  String get customPreviewCancelledToast => 'Upload cancelled.';

  @override
  String get customItemAddImageSubLabel => 'jpg, png, webp · max. 20 MB';

  @override
  String get customItemAddAudioSubLabel =>
      'mp3, wav, m4a, aac, ogg · max. 30 MB';

  @override
  String get customItemAddVideoSubLabel => 'mp4, mov, webm, avi · max. 3 GB';

  @override
  String errorUnsupportedImageFormat(String formats) {
    return 'Image format not allowed. Accepted formats: $formats.';
  }

  @override
  String errorUnsupportedAudioFormat(String formats) {
    return 'Audio format not allowed. Accepted formats: $formats.';
  }

  @override
  String errorUnsupportedVideoFormat(String formats) {
    return 'Video format not allowed. Accepted formats: $formats.';
  }

  @override
  String get assessmentsListTitle => 'Diagnostic assessments';

  @override
  String get assessmentsListNewButton => 'New Assessment';

  @override
  String get assessmentsListEmpty =>
      'This patient has no recorded assessments yet.';

  @override
  String get assessmentsListLoadError => 'Assessments could not be loaded.';

  @override
  String get assessmentTypeInitial => 'Initial assessment';

  @override
  String assessmentTypeReassessmentWithNumber(int number) {
    return 'Reassessment #$number';
  }

  @override
  String get assessmentStatusDraft => 'Status: draft';

  @override
  String get assessmentStatusInProgress => 'Status: in progress';

  @override
  String get assessmentStatusClosed => 'Status: closed';

  @override
  String get assessmentStatusArchived => 'Status: archived';

  @override
  String get assessmentCardOpen => 'Open';

  @override
  String get assessmentCardContinue => 'Continue';

  @override
  String get assessmentCardDiscard => 'Discard';

  @override
  String get assessmentDiscardConfirmTitle => 'Discard draft';

  @override
  String get assessmentDiscardConfirmMessage =>
      'This draft assessment will be deleted. This action cannot be undone.';

  @override
  String get assessmentDiscardConfirmCancel => 'Cancel';

  @override
  String get assessmentDiscardConfirmAccept => 'Yes, discard';

  @override
  String get assessmentDiscardError =>
      'The draft could not be discarded. Please try again.';

  @override
  String get assessmentStartTitle => 'New Assessment';

  @override
  String get assessmentStartLoadError =>
      'The patient\'s assessment status could not be checked.';

  @override
  String get assessmentStartRetry => 'Retry';

  @override
  String get assessmentStartSummaryNone =>
      'This patient has no assessments registered yet.';

  @override
  String get assessmentStartSummaryInitialOnly =>
      'This patient already has their initial assessment created.';

  @override
  String assessmentStartSummaryInitialAndReassessments(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'This patient already has their initial assessment and $count reassessments.',
      one:
          'This patient already has their initial assessment and $count reassessment.',
    );
    return '$_temp0';
  }

  @override
  String get assessmentStartFirstTitle => 'First assessment';

  @override
  String get assessmentStartFirstDescription =>
      'This is the patient\'s initial assessment. All fields will start empty to be filled from scratch.';

  @override
  String get assessmentStartFirstButton => 'Create Assessment';

  @override
  String get assessmentStartFirstDisabledTooltip =>
      'This patient already has their initial assessment created. Create a reassessment instead.';

  @override
  String get assessmentStartReassessmentTitle => 'Reassessment';

  @override
  String get assessmentStartReassessmentDescription =>
      'Family, developmental and medical history are copied from the initial assessment. You will be able to edit them during the reassessment to reflect the patient\'s progress.';

  @override
  String get assessmentStartReassessmentButton => 'Reassess';

  @override
  String get assessmentStartReassessmentDisabledTooltip =>
      'Before being able to reassess, the patient\'s initial assessment must be created first.';

  @override
  String get assessmentStartSessionError =>
      'There is no valid user session. Please sign in again and try once more.';

  @override
  String get assessmentStartCreateError =>
      'The assessment could not be created. Please try again.';

  @override
  String assessmentStartCreatedConfirmation(String id) {
    return 'Assessment created successfully (id: $id).';
  }

  @override
  String get assessmentWizardPlaceholder =>
      'The assessment edition screen will be enabled in the next sprint delivery.';

  @override
  String get assessmentCardDraftBadge => 'DRAFT';

  @override
  String get assessmentsListSortAscendingTooltip =>
      'Sort reassessments from oldest to most recent';

  @override
  String get assessmentsListSortDescendingTooltip =>
      'Sort reassessments from most recent to oldest';

  @override
  String get patientDetailAssessmentsButton => 'Diagnostic assessments';

  @override
  String get assessmentBlockAdministrative => 'Administrative';

  @override
  String get assessmentBlockAnamnesis => 'Anamnesis';

  @override
  String get assessmentBlockExploredAreas => 'Explored areas';

  @override
  String get assessmentBlockAppliedTests => 'Applied tests';

  @override
  String get assessmentBlockDiagnosticPlan => 'Diagnostic plan';

  @override
  String get assessmentWizardPrevious => 'Previous';

  @override
  String get assessmentWizardNext => 'Next';

  @override
  String get assessmentWizardClose => 'Close';

  @override
  String assessmentWizardStepProgress(int current, int total) {
    return 'Step $current of $total';
  }

  @override
  String get assessmentWizardBlockPlaceholder =>
      'This block is not available yet. It will be developed in upcoming sprints.';

  @override
  String get saveStatusSaving => 'Saving…';

  @override
  String get saveStatusSaved => 'Saved';

  @override
  String get saveStatusError => 'Save failed';

  @override
  String get saveStatusRetry => 'Retry';

  @override
  String get anamnesisBlockCommon => 'Common data';

  @override
  String get anamnesisBlockCommonSubtitle =>
      'Reason for consultation, history and general data';

  @override
  String get anamnesisBlockChild => 'Child block';

  @override
  String get anamnesisBlockChildSubtitle =>
      'Perinatal history, development and language milestones';

  @override
  String get anamnesisBlockAdult => 'Adult block';

  @override
  String get anamnesisBlockAdultSubtitle =>
      'Educational and occupational history, history and habits';

  @override
  String get anamnesisFinalNotes => 'Final notes';

  @override
  String get anamnesisFinalNotesSubtitle =>
      'Clinician observations at the end of the block';

  @override
  String get anamnesisNarrative => 'Free narrative';

  @override
  String anamnesisSummaryAgeYears(int years) {
    String _temp0 = intl.Intl.pluralLogic(
      years,
      locale: localeName,
      other: '$years years',
      one: '1 year',
    );
    return '$_temp0';
  }

  @override
  String get anamnesisSummaryAgeUnknown => 'age not recorded';

  @override
  String get anamnesisSummaryActiveBlocks => 'Active blocks';

  @override
  String get anamnesisToggleChildBlock => 'Enable child block';

  @override
  String get anamnesisToggleAdultBlock => 'Enable adult block';

  @override
  String get anamnesisDropdownUnspecified => 'Unspecified';

  @override
  String get anamnesisValueUnknown => 'Unknown';

  @override
  String get anamnesisCommonReason => 'Reason for consultation';

  @override
  String get anamnesisCommonReferringProfessional => 'Referring professional';

  @override
  String get anamnesisCommonMedicalDiagnoses => 'Medical diagnoses';

  @override
  String get anamnesisCommonCurrentMedications => 'Current medications';

  @override
  String get anamnesisCommonFamilyHistory => 'Family history';

  @override
  String get anamnesisCommonMotherTongue => 'Mother tongue';

  @override
  String get anamnesisCommonLaterality => 'Handedness';

  @override
  String get anamnesisCommonPreviousTherapy => 'Previous speech therapy';

  @override
  String get anamnesisCommonPreviousAssessments => 'Previous assessments';

  @override
  String get anamnesisCommonAdditionalInfo => 'Additional relevant information';

  @override
  String get anamnesisChildPregnancyWeeks => 'Weeks of pregnancy at birth';

  @override
  String get anamnesisChildDeliveryType => 'Delivery type';

  @override
  String get anamnesisChildPerinatalComplications => 'Perinatal complications';

  @override
  String get anamnesisChildBirthWeight => 'Birth weight (grams)';

  @override
  String get anamnesisChildBreastfeeding => 'Breastfeeding duration';

  @override
  String get anamnesisChildFeedingDifficulties => 'Feeding difficulties';

  @override
  String get anamnesisChildFirstWordsMonths => 'First words (months)';

  @override
  String get anamnesisChildFirstSentencesMonths => 'First sentences (months)';

  @override
  String get anamnesisChildMotorMilestones => 'Motor milestones';

  @override
  String get anamnesisChildLanguageMilestones => 'Language milestones';

  @override
  String get anamnesisChildSocialDevelopment => 'Social development';

  @override
  String get anamnesisChildSleepPatterns => 'Sleep patterns';

  @override
  String get anamnesisChildCurrentSchooling => 'Current schooling';

  @override
  String get anamnesisChildSchoolSupport => 'School support';

  @override
  String get anamnesisChildAcademicPerformance => 'Academic performance';

  @override
  String get anamnesisChildBehavioralConcerns => 'Behavioral concerns';

  @override
  String get anamnesisChildPediatricConditions => 'Pediatric conditions';

  @override
  String get anamnesisChildEarInfections => 'Previous ear infections';

  @override
  String get anamnesisAdultEducationLevel => 'Education level';

  @override
  String get anamnesisAdultCurrentOccupation => 'Current occupation';

  @override
  String get anamnesisAdultVocalDemands => 'Vocal demands at work';

  @override
  String get anamnesisAdultLivingArrangement => 'Living arrangement';

  @override
  String get anamnesisAdultSocialSupport => 'Social support';

  @override
  String get anamnesisAdultNeurologicalHistory => 'Neurological history';

  @override
  String get anamnesisAdultStrokeTbi => 'Stroke or TBI history';

  @override
  String get anamnesisAdultCognitiveComplaints => 'Cognitive complaints';

  @override
  String get anamnesisAdultVoiceHistory => 'Voice history';

  @override
  String get anamnesisAdultSwallowingHistory => 'Swallowing history';

  @override
  String get anamnesisAdultHearingHistory => 'Hearing history';

  @override
  String get anamnesisAdultSmokingHabits => 'Smoking habits';

  @override
  String get anamnesisAdultAlcoholHabits => 'Alcohol habits';

  @override
  String get anamnesisAdultHydrationHabits => 'Hydration habits';

  @override
  String get anamnesisAdultSleepPatterns => 'Sleep patterns';

  @override
  String get anamnesisAdultPreviousSurgeries => 'Previous surgeries';

  @override
  String get anamnesisAdultOccupationalExposures => 'Occupational exposures';

  @override
  String get anamnesisDeliveryVaginal => 'Vaginal';

  @override
  String get anamnesisDeliveryCesarean => 'Cesarean';

  @override
  String get anamnesisDeliveryInstrumental => 'Instrumental';

  @override
  String get anamnesisEducationNone => 'No formal education';

  @override
  String get anamnesisEducationPrimary => 'Primary';

  @override
  String get anamnesisEducationSecondary => 'Secondary';

  @override
  String get anamnesisEducationHighSchool => 'High school';

  @override
  String get anamnesisEducationVocational => 'Vocational training';

  @override
  String get anamnesisEducationBachelor => 'Bachelor\'s degree';

  @override
  String get anamnesisEducationMaster => 'Master\'s degree';

  @override
  String get anamnesisEducationDoctorate => 'Doctorate';

  @override
  String get anamnesisLivingWithParents => 'With parents or family of origin';

  @override
  String get anamnesisLivingWithPartner => 'With partner';

  @override
  String get anamnesisLivingWithPartnerAndChildren =>
      'With partner and children';

  @override
  String get anamnesisLivingWithChildren => 'With children';

  @override
  String get anamnesisLivingAlone => 'Alone';

  @override
  String get anamnesisLivingResidence => 'In residence or care centre';

  @override
  String get anamnesisLivingOther => 'Other';

  @override
  String get anamnesisLateralityRight => 'Right-handed';

  @override
  String get anamnesisLateralityLeft => 'Left-handed';

  @override
  String get anamnesisLateralityAmbidextrous => 'Ambidextrous';

  @override
  String get anamnesisMotherTongueSpanish => 'Spanish';

  @override
  String get anamnesisMotherTongueEnglish => 'English';

  @override
  String get anamnesisMotherTongueCatalan => 'Catalan';

  @override
  String get anamnesisMotherTongueGalician => 'Galician';

  @override
  String get anamnesisMotherTongueBasque => 'Basque';

  @override
  String get anamnesisMotherTongueOther => 'Other';

  @override
  String get severitySelectorUnspecified => 'Unspecified';

  @override
  String get severityNormal => 'Normal';

  @override
  String get severityMild => 'Mild';

  @override
  String get severityModerate => 'Moderate';

  @override
  String get severitySevere => 'Severe';

  @override
  String get severityProfound => 'Profound';

  @override
  String get exploredAreaStatusActive => 'Active';

  @override
  String get exploredAreaStatusNotAssessed => 'Not assessed';

  @override
  String get exploredAreaSpeech => 'Speech';

  @override
  String get exploredAreaLanguageComprehension => 'Receptive language';

  @override
  String get exploredAreaLanguageExpression => 'Expressive language';

  @override
  String get exploredAreaReadingWriting => 'Reading and writing';

  @override
  String get exploredAreaVoice => 'Voice';

  @override
  String get exploredAreaSwallowing => 'Swallowing';

  @override
  String get exploredAreaHearing => 'Hearing';

  @override
  String get exploredAreaPragmatics => 'Pragmatics';

  @override
  String exploredAreasSummary(int active, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      active,
      locale: localeName,
      other: '$active active areas out of $total',
      one: '1 active area out of $total',
      zero: 'No active areas out of $total',
    );
    return '$_temp0';
  }

  @override
  String get exploredAreaDetailCancel => 'Cancel';

  @override
  String get exploredAreaDetailSave => 'Save';

  @override
  String get exploredAreaDetailEnabledLabel => 'Area active';

  @override
  String get exploredAreaDetailEnabledSubtitle =>
      'Mark this area as assessed in this session';

  @override
  String get exploredAreaDetailSeverityLabel => 'Clinical severity';

  @override
  String get exploredAreaDetailStructuredFindings => 'Structured findings';

  @override
  String get exploredAreaDetailNarrative => 'Free narrative';

  @override
  String get exploredAreaDetailFollowUp => 'Follow-up';

  @override
  String get exploredAreaDetailRequiresFollowUp =>
      'Requires specialized referral';

  @override
  String get exploredAreaDetailFollowUpNotes => 'Referral notes';

  @override
  String get exploredAreaDetailEvidence => 'Multimedia evidence';

  @override
  String get exploredAreaDetailEvidencePlaceholder =>
      'Evidence uploads will be implemented in Sprint 3.';

  @override
  String get exploredAreaDetailNotAssessedReasonLabel =>
      'Reason for not assessing';

  @override
  String get exploredAreaDetailNotAssessedReasonUnspecified => 'Unspecified';

  @override
  String get exploredAreaDetailNotAssessedDetails => 'Additional details';

  @override
  String get notAssessedPatientRefused =>
      'Patient refused or did not cooperate';

  @override
  String get notAssessedTimeConstraints => 'Not enough time in the session';

  @override
  String get notAssessedNotApplicable => 'Not applicable to this case';

  @override
  String get notAssessedRequiresEquipment => 'Requires unavailable equipment';

  @override
  String get notAssessedOther => 'Other reason';

  @override
  String get speechImpairedPhonemes => 'Impaired phonemes (comma-separated)';

  @override
  String get speechPhonologicalProcesses =>
      'Phonological processes (comma-separated)';

  @override
  String get speechDisfluencyTypes => 'Disfluency types (comma-separated)';

  @override
  String get speechIntelligibilityPercent => 'Estimated intelligibility (%)';

  @override
  String get langComprehensionVocabulary => 'Vocabulary comprehension';

  @override
  String get langComprehensionSimpleInstructions =>
      'Simple instruction comprehension';

  @override
  String get langComprehensionComplexInstructions =>
      'Complex instruction comprehension';

  @override
  String get langComprehensionDiscourse => 'Discourse comprehension';

  @override
  String get langExpressionVocabulary => 'Expressive vocabulary';

  @override
  String get langExpressionMorphosyntax => 'Morphosyntax';

  @override
  String get langExpressionSentences => 'Sentence construction';

  @override
  String get langExpressionNarrative => 'Narrative discourse';

  @override
  String get langExpressionWordRetrieval => 'Word-retrieval difficulties';

  @override
  String get readingWritingDecoding => 'Decoding skills';

  @override
  String get readingWritingComprehension => 'Reading comprehension';

  @override
  String get readingWritingSpontaneous => 'Spontaneous writing';

  @override
  String get readingWritingDictation => 'Dictation writing';

  @override
  String get readingWritingDifficulties => 'Detected difficulties';

  @override
  String get voiceQuality => 'Vocal quality';

  @override
  String get voicePitch => 'Pitch';

  @override
  String get voiceLoudness => 'Loudness';

  @override
  String get voiceResonance => 'Resonance';

  @override
  String get voiceBreathing => 'Breathing pattern';

  @override
  String get voiceHygiene => 'Vocal hygiene habits';

  @override
  String get swallowingOralPhase => 'Oral phase';

  @override
  String get swallowingPharyngealPhase => 'Pharyngeal phase';

  @override
  String get swallowingEsophagealPhase => 'Esophageal phase';

  @override
  String get swallowingAspirationSigns => 'Aspiration signs';

  @override
  String get swallowingProblematicConsistencies =>
      'Problematic consistencies (comma-separated)';

  @override
  String get hearingScreening => 'Screening result';

  @override
  String get hearingAidUse => 'Hearing aids or implants use';

  @override
  String get hearingAudiometry => 'Audiometry history';

  @override
  String get hearingOtolaryngology => 'ENT history';

  @override
  String get pragmaticsTurnTaking => 'Conversational turn-taking';

  @override
  String get pragmaticsEyeContact => 'Eye contact';

  @override
  String get pragmaticsTopicMaintenance => 'Topic maintenance';

  @override
  String get pragmaticsNonLiteral => 'Non-literal language';

  @override
  String get pragmaticsContextAdjustment => 'Context adjustment';

  @override
  String get exploredAreaDetailDiscard => 'Discard changes';

  @override
  String get exploredAreaDetailUnsavedChanges => 'You have unsaved changes';

  @override
  String get exploredAreaDetailDiscardConfirmTitle => 'Discard changes';

  @override
  String get exploredAreaDetailDiscardConfirmMessage =>
      'You are about to lose the changes you made in this area. Do you want to continue?';

  @override
  String get exploredAreaDetailDiscardConfirmCancel => 'Keep editing';

  @override
  String get exploredAreaDetailDiscardConfirmAccept => 'Discard';

  @override
  String get exploredAreaDetailClearTooltip => 'Clear all data for this area';

  @override
  String get exploredAreaDetailClearConfirmTitle => 'Clear area data';

  @override
  String get exploredAreaDetailClearConfirmMessage =>
      'You are about to clear all clinical data registered in this area. This action cannot be undone.';

  @override
  String get exploredAreaDetailClearConfirmCancel => 'Cancel';

  @override
  String get exploredAreaDetailClearConfirmAccept => 'Clear';

  @override
  String get numericFieldOnlyDigits => 'This field only accepts numbers';

  @override
  String get exploredAreaDetailDiscardTooltip =>
      'Discard all changes made to this area';

  @override
  String get exploredAreaDetailDiscardNothingTooltip => 'Close this screen';

  @override
  String get exploredAreaDetailSaveTooltip => 'Save the changes to this area';

  @override
  String get exploredAreaDetailSaveDisabledTooltip =>
      'Make a change to enable saving';

  @override
  String numericFieldMaxValue(int max) {
    return 'The maximum allowed value is $max';
  }
}
