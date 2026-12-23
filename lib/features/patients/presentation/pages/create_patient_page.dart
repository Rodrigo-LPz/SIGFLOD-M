import 'package:flutter/material.dart';
import 'package:country_flags/country_flags.dart';

import '../../../../config/theme/app_spacing.dart';
import '../../../../config/theme/app_text_styles.dart';
import '../../../../core/utils/input_formatters.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../shared/widgets/app_button.dart';
import '../../../../shared/widgets/app_card.dart';
import '../../../../shared/widgets/app_text_field.dart';
import '../../../../shared/widgets/gender_icon.dart';
import '../../../../shared/widgets/language_selector.dart';
import '../../domain/models/patient_enums.dart';
import '../../domain/models/patient_model.dart';

// Limites de longitud aplicados a los campos de texto del formulario.
const int _kNameMaxLength = 40;
const int _kSurnameMaxLength = 40;
const int _kSchoolMaxLength = 80;
const int _kSchoolCustomTypeMaxLength = 20;
const int _kProfessionMaxLength = 60;
const int _kDiagnosisMaxLength = 500;
const int _kObservationsMaxLength = 700;
const int _kPhoneOwnerDetailMaxLength = 20;

const int _kMaxPhoneContacts = 5;

// Representa el estado editable de un unico telefono de contacto dentro del
// formulario, con sus propios controladores y claves para localizarlo en el
// arbol de widgets a la hora de hacer scroll automatico al primer error.
class _PhoneContactDraft {
  final TextEditingController numberController;
  final TextEditingController ownerDetailController;
  PhoneOwner? owner;

  // Errores inline asociados a esta fila concreta de telefono. Se limpian al
  // teclear o seleccionar un nuevo valor, para que la correccion sea inmediata.
  String? numberError;
  String? ownerError;
  String? ownerDetailError;

  // Clave global del contenedor de la fila, usada para hacer scroll a el si
  // es el primer campo con error del formulario al pulsar "Guardar".
  final GlobalKey rowKey = GlobalKey();

  _PhoneContactDraft({
    String initialNumber = '',
    String initialOwnerDetail = '',
    this.owner,
  }) : numberController = TextEditingController(
         text: SpanishMobilePhoneFormatter.formatInitialNumber(initialNumber),
       ),
       ownerDetailController = TextEditingController(text: initialOwnerDetail);

  void dispose() {
    numberController.dispose();
    ownerDetailController.dispose();
  }
}

// Pantalla de alta y edicion de pacientes.
class CreatePatientPage extends StatefulWidget {
  final PatientModel? initialPatient;

  const CreatePatientPage({super.key, this.initialPatient});

  @override
  State<CreatePatientPage> createState() => _CreatePatientPageState();
}

class _CreatePatientPageState extends State<CreatePatientPage> {
  // Controladores de los campos de texto del formulario.
  late final TextEditingController _nameController;
  late final TextEditingController _surnameController;
  late final TextEditingController _diagnosisController;
  late final TextEditingController _observationsController;
  late final TextEditingController _schoolOrJobController;
  late final TextEditingController _schoolTypeOtherController;

  // Clave global del scroll para animar hasta el primer campo con error.
  final ScrollController _scrollController = ScrollController();

  // Claves globales de cada bloque del formulario, para el scroll automatico.
  final GlobalKey _nameFieldKey = GlobalKey();
  final GlobalKey _surnameFieldKey = GlobalKey();
  final GlobalKey _birthDateFieldKey = GlobalKey();
  final GlobalKey _genderFieldKey = GlobalKey();
  final GlobalKey _schoolFieldKey = GlobalKey();
  final GlobalKey _schoolCustomTypeFieldKey = GlobalKey();
  final GlobalKey _diagnosisFieldKey = GlobalKey();

  DateTime? _birthDate;
  Gender? _gender;
  late List<_PhoneContactDraft> _phoneDrafts;
  late SchoolType _schoolType;

  // Errores inline a nivel de formulario (los de los telefonos viven en su
  // propio borrador para que cada fila lleve los suyos).
  String? _nameError;
  String? _surnameError;
  String? _birthDateError;
  String? _genderError;
  String? _schoolError;
  String? _schoolCustomTypeError;
  String? _diagnosisError;

  bool get _isEditing => widget.initialPatient != null;

  @override
  void initState() {
    super.initState();

    _nameController = TextEditingController(
      text: widget.initialPatient?.name ?? '',
    );
    _surnameController = TextEditingController(
      text: widget.initialPatient?.surname ?? '',
    );
    _diagnosisController = TextEditingController(
      text: widget.initialPatient?.diagnosis ?? '',
    );
    _observationsController = TextEditingController(
      text: widget.initialPatient?.observations ?? '',
    );
    _schoolOrJobController = TextEditingController(
      text: widget.initialPatient?.schoolOrJob ?? '',
    );
    _schoolTypeOtherController = TextEditingController(
      text: widget.initialPatient?.schoolCustomType ?? '',
    );

    // Al teclear en cualquier campo de texto, se limpia su error inline para
    // que el usuario reciba retroalimentacion inmediata de la correccion.
    _nameController.addListener(
      () => _clearErrorIfSet(() => _nameError, (v) => _nameError = v),
    );
    _surnameController.addListener(
      () => _clearErrorIfSet(() => _surnameError, (v) => _surnameError = v),
    );
    _diagnosisController.addListener(
      () => _clearErrorIfSet(() => _diagnosisError, (v) => _diagnosisError = v),
    );
    _schoolOrJobController.addListener(
      () => _clearErrorIfSet(() => _schoolError, (v) => _schoolError = v),
    );
    _schoolTypeOtherController.addListener(
      () => _clearErrorIfSet(
        () => _schoolCustomTypeError,
        (v) => _schoolCustomTypeError = v,
      ),
    );

    _birthDate = _parseBirthDate(widget.initialPatient?.birthDate);
    _gender = widget.initialPatient?.gender;
    _schoolType = widget.initialPatient?.schoolType ?? SchoolType.ceip;

    final existingContacts = widget.initialPatient?.phoneContacts;
    if (existingContacts != null && existingContacts.isNotEmpty) {
      _phoneDrafts = existingContacts
          .map(
            (c) => _PhoneContactDraft(
              initialNumber: c.number,
              initialOwnerDetail: c.ownerDetail ?? '',
              owner: c.owner,
            ),
          )
          .toList();
    } else {
      _phoneDrafts = [_PhoneContactDraft()];
    }
    for (final draft in _phoneDrafts) {
      _attachPhoneDraftListeners(draft);
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _surnameController.dispose();
    _diagnosisController.dispose();
    _observationsController.dispose();
    _schoolOrJobController.dispose();
    _schoolTypeOtherController.dispose();
    for (final draft in _phoneDrafts) {
      draft.dispose();
    }
    _scrollController.dispose();
    super.dispose();
  }

  // Engancha a un borrador de telefono los listeners que limpian sus errores.
  void _attachPhoneDraftListeners(_PhoneContactDraft draft) {
    draft.numberController.addListener(() {
      if (draft.numberError != null) {
        setState(() => draft.numberError = null);
      }
    });
    draft.ownerDetailController.addListener(() {
      if (draft.ownerDetailError != null) {
        setState(() => draft.ownerDetailError = null);
      }
    });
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

  DateTime? _parseBirthDate(String? raw) {
    if (raw == null || raw.trim().isEmpty) return null;
    final parts = raw.split('/');
    if (parts.length != 3) return null;
    final day = int.tryParse(parts[0]);
    final month = int.tryParse(parts[1]);
    final year = int.tryParse(parts[2]);
    if (day == null || month == null || year == null) return null;
    try {
      return DateTime(year, month, day);
    } catch (_) {
      return null;
    }
  }

  String _formatDate(DateTime date) {
    final d = date.day.toString().padLeft(2, '0');
    final m = date.month.toString().padLeft(2, '0');
    final y = date.year.toString();
    return '$d/$m/$y';
  }

  int? get _currentAge {
    final birth = _birthDate;
    if (birth == null) return null;
    final now = DateTime.now();
    var years = now.year - birth.year;
    final hasNotHadBirthdayYet =
        now.month < birth.month ||
        (now.month == birth.month && now.day < birth.day);
    if (hasNotHadBirthdayYet) years--;
    return years;
  }

  bool get _isMinor {
    final age = _currentAge;
    if (age == null) return true;
    return age < 16;
  }

  Future<void> _pickBirthDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _birthDate ?? DateTime(now.year - 10),
      firstDate: DateTime(now.year - 120),
      lastDate: now,
    );

    if (picked != null) {
      setState(() {
        _birthDate = picked;
        _birthDateError = null;
      });
    }
  }

  void _showExamineComingSoon() {
    final t = AppLocalizations.of(context)!;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(t.examineComingSoon)));
  }

  // Muestra el aviso de que la importacion de documentos para el diagnostico
  // o las observaciones todavia no esta disponible. Es un placeholder a la
  // espera de implementar la carga real desde dispositivo o desde servicios
  // externos de informes clinicos.
  void _showImportComingSoon() {
    final t = AppLocalizations.of(context)!;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(t.importFeatureComingSoon)));
  }

  void _addPhoneDraft() {
    final t = AppLocalizations.of(context)!;
    if (_phoneDrafts.length >= _kMaxPhoneContacts) {
      _showSnack(t.errorMaxPhonesReached);
      return;
    }
    setState(() {
      final draft = _PhoneContactDraft();
      _attachPhoneDraftListeners(draft);
      _phoneDrafts.add(draft);
    });
  }

  void _removePhoneDraft(int index) {
    if (_phoneDrafts.length <= 1) return;
    setState(() {
      final removed = _phoneDrafts.removeAt(index);
      removed.dispose();
    });
  }

  // Lanza un SnackBar breve con el mensaje recibido (usado para avisos que no
  // son de un campo concreto, como "has llegado al maximo de telefonos").
  void _showSnack(String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  // Hace scroll automatico hasta el primer GlobalKey que tenga un error activo,
  // para que el logopeda vea sin pensar donde esta la primera cosa a corregir.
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

  // Valida los campos y construye el modelo del paciente a devolver. Reune
  // todos los errores de una pasada, los marca inline y, si hay alguno, hace
  // scroll al primero y muestra un SnackBar generico pidiendo revision.
  void _savePatient() {
    final t = AppLocalizations.of(context)!;

    final name = _nameController.text.trim();
    final surname = _surnameController.text.trim();
    final diagnosis = _diagnosisController.text.trim();
    final schoolOrJob = _schoolOrJobController.text.trim();
    final schoolCustomType = _schoolTypeOtherController.text.trim();
    final observations = _observationsController.text.trim();

    String? nameError;
    String? surnameError;
    String? birthDateError;
    String? genderError;
    String? schoolError;
    String? schoolCustomTypeError;
    String? diagnosisError;

    if (name.isEmpty) {
      nameError = t.errorNameRequired;
    }
    if (surname.isEmpty) {
      surnameError = t.errorSurnameRequired;
    }
    if (_birthDate == null) {
      birthDateError = t.errorBirthDateRequired;
    }
    if (_gender == null) {
      genderError = t.errorGenderRequired;
    }

    // Comprueba el campo de centro escolar y el "Especifica el tipo" asociado.
    if (_isMinor &&
        schoolOrJob.isNotEmpty &&
        !AppInputFormatters.startsWithLetterOrDigit(schoolOrJob)) {
      schoolError = t.errorFieldMustStartWithLetterOrDigit;
    }
    if (_isMinor && schoolOrJob.isNotEmpty && _schoolType == SchoolType.other) {
      if (schoolCustomType.isEmpty) {
        schoolCustomTypeError = t.errorSchoolCustomTypeRequired;
      } else if (!AppInputFormatters.startsWithLetterOrDigit(
        schoolCustomType,
      )) {
        schoolCustomTypeError = t.errorFieldMustStartWithLetterOrDigit;
      }
    }

    if (diagnosis.isEmpty) {
      diagnosisError = t.errorDiagnosisRequired;
    } else if (!AppInputFormatters.startsWithLetterOrDigit(diagnosis)) {
      diagnosisError = t.errorFieldMustStartWithLetterOrDigit;
    }

    // Comprueba la lista de telefonos recorriendo cada borrador por orden.
    final phoneContacts = <PhoneContact>[];
    final seenNumbers = <String>{};
    bool anyPhoneError = false;
    for (final draft in _phoneDrafts) {
      final number = SpanishMobilePhoneFormatter.stripSpaces(
        draft.numberController.text.trim(),
      );
      final ownerDetail = draft.ownerDetailController.text.trim();
      final owner = draft.owner;

      String? numberError;
      String? ownerError;
      String? ownerDetailError;

      if (number.isEmpty) {
        numberError = t.errorPhoneRequired;
      } else if (number.length != 9) {
        numberError = t.errorPhoneInvalidLength;
      } else if (number[0] != '6' && number[0] != '7') {
        numberError = t.errorPhoneInvalidPrefix;
      } else if (!seenNumbers.add(number)) {
        numberError = t.errorDuplicatePhone;
      }

      if (owner == null) {
        ownerError = t.errorPhoneOwnerRequired;
      } else if (owner == PhoneOwner.otherRelative) {
        if (ownerDetail.isEmpty) {
          ownerDetailError = t.errorPhoneOwnerDetailRequired;
        } else if (!AppInputFormatters.startsWithLetterOrDigit(ownerDetail)) {
          ownerDetailError = t.errorFieldMustStartWithLetterOrDigit;
        }
      }

      draft.numberError = numberError;
      draft.ownerError = ownerError;
      draft.ownerDetailError = ownerDetailError;

      if (numberError != null ||
          ownerError != null ||
          ownerDetailError != null) {
        anyPhoneError = true;
      }

      if (numberError == null &&
          ownerError == null &&
          ownerDetailError == null) {
        phoneContacts.add(
          PhoneContact(
            number: number,
            owner: owner!,
            ownerDetail: owner == PhoneOwner.otherRelative ? ownerDetail : null,
          ),
        );
      }
    }

    final hasAnyError =
        nameError != null ||
        surnameError != null ||
        birthDateError != null ||
        genderError != null ||
        schoolError != null ||
        schoolCustomTypeError != null ||
        diagnosisError != null ||
        anyPhoneError;

    if (hasAnyError) {
      setState(() {
        _nameError = nameError;
        _surnameError = surnameError;
        _birthDateError = birthDateError;
        _genderError = genderError;
        _schoolError = schoolError;
        _schoolCustomTypeError = schoolCustomTypeError;
        _diagnosisError = diagnosisError;
      });

      // Construye la lista de anchors en el orden del formulario para hacer
      // scroll al primer error encontrado, independientemente del tipo.
      final anchors = <GlobalKey>[];
      if (nameError != null) anchors.add(_nameFieldKey);
      if (surnameError != null) anchors.add(_surnameFieldKey);
      if (birthDateError != null) anchors.add(_birthDateFieldKey);
      if (genderError != null) anchors.add(_genderFieldKey);
      if (schoolError != null) anchors.add(_schoolFieldKey);
      if (schoolCustomTypeError != null) {
        anchors.add(_schoolCustomTypeFieldKey);
      }
      for (final draft in _phoneDrafts) {
        if (draft.numberError != null ||
            draft.ownerError != null ||
            draft.ownerDetailError != null) {
          anchors.add(draft.rowKey);
        }
      }
      if (diagnosisError != null) anchors.add(_diagnosisFieldKey);

      _scrollToFirstError(anchors);
      _showSnack(t.errorReviewHighlightedFields);
      return;
    }

    final SchoolType? storedSchoolType = _isMinor && schoolOrJob.isNotEmpty
        ? _schoolType
        : null;
    final String? storedSchoolCustomType =
        storedSchoolType == SchoolType.other && schoolCustomType.isNotEmpty
        ? schoolCustomType
        : null;

    final patient = PatientModel(
      id:
          widget.initialPatient?.id ??
          DateTime.now().millisecondsSinceEpoch.toString(),
      name: name,
      surname: surname,
      birthDate: _formatDate(_birthDate!),
      diagnosis: diagnosis,
      observations: observations,
      photoUrl: widget.initialPatient?.photoUrl,
      gender: _gender,
      phoneContacts: phoneContacts,
      schoolOrJob: schoolOrJob.isEmpty ? null : schoolOrJob,
      schoolType: storedSchoolType,
      schoolCustomType: storedSchoolCustomType,
    );

    Navigator.pop(context, patient);
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text(_isEditing ? t.editPatientTitle : t.registerPatientTitle),
        centerTitle: true,
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: AppSpacing.md),
            child: Center(child: LanguageSelector()),
          ),
        ],
      ),
      body: SingleChildScrollView(
        controller: _scrollController,
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(t.basicInfoSection, style: AppTextStyles.title),
            const SizedBox(height: AppSpacing.md),

            Container(
              key: _nameFieldKey,
              child: AppTextField(
                label: t.firstNameLabel,
                controller: _nameController,
                maxLength: _kNameMaxLength,
                errorText: _nameError,
                inputFormatters: [
                  AppInputFormatters.nameFormatter(
                    context: context,
                    errorMessage: t.errorInvalidNameChar,
                    maxLength: _kNameMaxLength,
                    invalidStartMessage: t.errorFieldMustStartWithLetterOrDigit,
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.md),

            Container(
              key: _surnameFieldKey,
              child: AppTextField(
                label: t.surnameLabel,
                controller: _surnameController,
                maxLength: _kSurnameMaxLength,
                errorText: _surnameError,
                inputFormatters: [
                  AppInputFormatters.nameFormatter(
                    context: context,
                    errorMessage: t.errorInvalidNameChar,
                    maxLength: _kSurnameMaxLength,
                    invalidStartMessage: t.errorFieldMustStartWithLetterOrDigit,
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.md),

            // Selector visual de la fecha de nacimiento del paciente.
            _buildBirthDateField(t),
            const SizedBox(height: AppSpacing.md),

            // Selector del genero del paciente.
            _buildGenderDropdown(t),
            const SizedBox(height: AppSpacing.md),

            // Campo mixto de centro escolar o profesion segun la edad.
            _buildSchoolOrProfessionField(t),
            const SizedBox(height: AppSpacing.xl),

            // Seccion de telefonos de contacto, con lista dinamica y boton
            // para anadir nuevas filas hasta el maximo permitido.
            Text(t.phoneSectionTitle, style: AppTextStyles.title),
            const SizedBox(height: AppSpacing.md),

            for (var i = 0; i < _phoneDrafts.length; i++) ...[
              _buildPhoneRow(t, i),
              const SizedBox(height: AppSpacing.md),
            ],

            Align(
              alignment: Alignment.centerLeft,
              child: OutlinedButton.icon(
                onPressed: _phoneDrafts.length >= _kMaxPhoneContacts
                    ? null
                    : _addPhoneDraft,
                icon: const Icon(Icons.add),
                label: Text(t.addPhoneButton),
              ),
            ),
            const SizedBox(height: AppSpacing.xl),

            Text(t.clinicalInfoSection, style: AppTextStyles.title),
            const SizedBox(height: AppSpacing.md),

            Container(
              key: _diagnosisFieldKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  AppTextField(
                    label: t.diagnosisLabelField,
                    controller: _diagnosisController,
                    minLines: 3,
                    maxLines: null,
                    maxLength: _kDiagnosisMaxLength,
                    errorText: _diagnosisError,
                    inputFormatters: [
                      AppInputFormatters.clinicalTextFormatter(
                        context: context,
                        errorMessage: t.errorInvalidFreeTextChar,
                        maxLength: _kDiagnosisMaxLength,
                        maxLengthMessage: t.errorFieldMaxLengthReached,
                        invalidStartMessage:
                            t.errorFieldMustStartWithLetterOrDigit,
                      ),
                    ],
                  ),
                  // Acciones auxiliares del diagnostico: lanzar el examen y
                  // adjuntar un informe evaluativo previo. Se situan debajo
                  // del campo, alineadas a la derecha, para no estrechar el
                  // area de escritura ni empujar el contador de caracteres.
                  const SizedBox(height: AppSpacing.sm),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      OutlinedButton.icon(
                        onPressed: _showExamineComingSoon,
                        icon: const Icon(Icons.science_outlined),
                        label: Text(t.examineButton),
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      OutlinedButton.icon(
                        onPressed: _showImportComingSoon,
                        icon: const Icon(Icons.upload_file_outlined),
                        label: Text(t.importDiagnosisButton),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.md),

            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                AppTextField(
                  label: t.observationsLabelField,
                  controller: _observationsController,
                  minLines: 4,
                  maxLines: null,
                  maxLength: _kObservationsMaxLength,
                  inputFormatters: [
                    AppInputFormatters.clinicalTextFormatter(
                      context: context,
                      errorMessage: t.errorInvalidFreeTextChar,
                      maxLength: _kObservationsMaxLength,
                      maxLengthMessage: t.errorFieldMaxLengthReached,
                      invalidStartMessage:
                          t.errorFieldMustStartWithLetterOrDigit,
                    ),
                  ],
                ),
                // Accion auxiliar de observaciones: adjuntar un informe de
                // seguimiento previo del paciente. Se situa debajo del campo,
                // alineada a la derecha, siguiendo el mismo patron visual
                // que las acciones del diagnostico inicial.
                const SizedBox(height: AppSpacing.sm),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    OutlinedButton.icon(
                      onPressed: _showImportComingSoon,
                      icon: const Icon(Icons.upload_file_outlined),
                      label: Text(t.importObservationsButton),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.xxl),

            AppButton(
              label: _isEditing ? t.saveChanges : t.savePatient,
              onPressed: _savePatient,
            ),
          ],
        ),
      ),
    );
  }

  // Construye el selector de fecha de nacimiento envuelto en un AppCard. Si
  // tiene un error inline asociado, se dibuja con borde rojo y se muestra el
  // mensaje debajo con el color de error del tema para que destaque de un
  // vistazo, igual que los AppTextField ordinarios.
  Widget _buildBirthDateField(AppLocalizations t) {
    final hasError = _birthDateError != null;

    return Column(
      key: _birthDateFieldKey,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          decoration: hasError
              ? BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: Theme.of(context).colorScheme.error,
                  ),
                )
              : null,
          child: AppCard(
            child: ListTile(
              leading: const Icon(Icons.calendar_month),
              title: Text(t.birthDateLabelField, style: AppTextStyles.body),
              subtitle: Text(
                _birthDate == null ? t.birthDateHint : _formatDate(_birthDate!),
                style: AppTextStyles.bodySecondary,
              ),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: _pickBirthDate,
            ),
          ),
        ),
        if (hasError)
          Padding(
            padding: const EdgeInsets.only(top: 6, left: AppSpacing.sm),
            child: Text(
              _birthDateError!,
              style: TextStyle(
                color: Theme.of(context).colorScheme.error,
                fontSize: 12,
              ),
            ),
          ),
      ],
    );
  }

  // Construye la fila selectora del genero del paciente, con el mismo
  // aspecto visual que las demas filas modales del formulario (por ejemplo,
  // "Fecha de nacimiento"). Al pulsar se abre una hoja inferior con las
  // opciones disponibles, igual que el selector de origen de la foto en la
  // ficha del paciente. Cuando hay error inline asociado, la tarjeta dibuja
  // su borde en rojo y el mensaje se muestra debajo, en coherencia con el
  // resto de campos del formulario.
  Widget _buildGenderDropdown(AppLocalizations t) {
    final hasError = _genderError != null;
    final errorColor = Theme.of(context).colorScheme.error;
    final selected = _gender;

    // Texto secundario de la fila: muestra el genero seleccionado o, si aun
    // no hay eleccion, un hint que invita a abrir el selector modal.
    final subtitle = selected == null
        ? t.genderHintSelect
        : selected.localized(context);

    return Container(
      key: _genderFieldKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppCard(
            borderColor: hasError ? errorColor : null,
            child: ListTile(
              leading: GenderIcon(size: 24, color: selected?.ringColor),
              title: Text(t.genderLabel, style: AppTextStyles.body),
              subtitle: Text(subtitle, style: AppTextStyles.bodySecondary),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () => _openGenderPicker(t),
            ),
          ),
          if (hasError)
            Padding(
              padding: const EdgeInsets.only(left: AppSpacing.md, top: 2),
              child: Text(
                _genderError!,
                style: TextStyle(color: errorColor, fontSize: 12),
              ),
            ),
        ],
      ),
    );
  }

  // Abre la hoja inferior modal con las opciones de genero disponibles. Al
  // seleccionar una opcion se actualiza el estado del formulario, se limpia
  // el error inline y se cierra la hoja. Si el usuario descarta la hoja sin
  // elegir nada, el estado anterior queda intacto.
  Future<void> _openGenderPicker(AppLocalizations t) async {
    final result = await showModalBottomSheet<Gender>(
      context: context,
      showDragHandle: true,
      builder: (sheetContext) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.lg,
                  AppSpacing.xs,
                  AppSpacing.lg,
                  AppSpacing.sm,
                ),
                child: Text(t.genderSheetTitle, style: AppTextStyles.title),
              ),
              for (final gender in Gender.values)
                ListTile(
                  leading: Icon(
                    gender == Gender.male ? Icons.man : Icons.woman,
                    color: gender.ringColor,
                    size: 28,
                  ),
                  title: Text(gender.localized(context)),
                  trailing: _gender == gender
                      ? Icon(
                          Icons.check,
                          color: Theme.of(context).colorScheme.primary,
                        )
                      : null,
                  onTap: () => Navigator.pop(sheetContext, gender),
                ),
              const SizedBox(height: AppSpacing.sm),
            ],
          ),
        );
      },
    );

    if (result != null) {
      setState(() {
        _gender = result;
        _genderError = null;
      });
    }
  }

  Widget _buildSchoolOrProfessionField(AppLocalizations t) {
    if (!_isMinor) {
      return Container(
        key: _schoolFieldKey,
        child: AppTextField(
          label: t.professionLabel,
          hint: t.professionHint,
          controller: _schoolOrJobController,
          maxLength: _kProfessionMaxLength,
          errorText: _schoolError,
          inputFormatters: [
            AppInputFormatters.freeTextFormatter(
              context: context,
              errorMessage: t.errorInvalidFreeTextChar,
              maxLength: _kProfessionMaxLength,
              invalidStartMessage: t.errorFieldMustStartWithLetterOrDigit,
            ),
          ],
        ),
      );
    }

    final isOther = _schoolType == SchoolType.other;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: 140,
              child: AppCard(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.md,
                  vertical: AppSpacing.xs,
                ),
                child: DropdownButtonFormField<SchoolType>(
                  initialValue: _schoolType,
                  decoration: InputDecoration(
                    labelText: t.schoolTypeLabel,
                    border: InputBorder.none,
                  ),
                  items: SchoolType.values.map((type) {
                    return DropdownMenuItem<SchoolType>(
                      value: type,
                      child: Text(type.localized(context)),
                    );
                  }).toList(),
                  onChanged: (value) {
                    if (value == null) return;
                    setState(() {
                      _schoolType = value;
                      if (value != SchoolType.other) {
                        _schoolCustomTypeError = null;
                      }
                    });
                  },
                ),
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: Container(
                key: _schoolFieldKey,
                child: AppTextField(
                  label: t.schoolLabel,
                  hint: t.schoolHint,
                  controller: _schoolOrJobController,
                  maxLength: _kSchoolMaxLength,
                  errorText: _schoolError,
                  inputFormatters: [
                    AppInputFormatters.freeTextFormatter(
                      context: context,
                      errorMessage: t.errorInvalidFreeTextChar,
                      maxLength: _kSchoolMaxLength,
                      invalidStartMessage:
                          t.errorFieldMustStartWithLetterOrDigit,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
        if (isOther) ...[
          const SizedBox(height: AppSpacing.md),
          Container(
            key: _schoolCustomTypeFieldKey,
            child: AppTextField(
              label: t.schoolTypeOtherSpecifyLabel,
              hint: t.schoolTypeOtherSpecifyHint,
              controller: _schoolTypeOtherController,
              maxLength: _kSchoolCustomTypeMaxLength,
              errorText: _schoolCustomTypeError,
              inputFormatters: [
                AppInputFormatters.freeTextFormatter(
                  context: context,
                  errorMessage: t.errorInvalidFreeTextChar,
                  maxLength: _kSchoolCustomTypeMaxLength,
                  invalidStartMessage: t.errorFieldMustStartWithLetterOrDigit,
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildPhoneRow(AppLocalizations t, int index) {
    final draft = _phoneDrafts[index];
    final canRemove = _phoneDrafts.length > 1;
    final isOther = draft.owner == PhoneOwner.otherRelative;
    final ownerHasError = draft.ownerError != null;

    return AppCard(
      key: draft.rowKey,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.sm,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: isOther ? 3 : 4,
            child: AppTextField(
              label: t.phoneNumberLabel,
              hint: t.phoneNumberHint,
              controller: draft.numberController,
              keyboardType: TextInputType.phone,
              maxLength: 12,
              // Prefijo visual fijo: bandera del pais y codigo "+34" siempre
              // visibles, incluso cuando el campo esta vacio y sin foco. Se
              // implementa como prefixIcon (widget) en lugar de prefixText
              // porque el prefixText nativo de Flutter solo aparece al ganar
              // foco, lo que resulta inconsistente cuando el usuario llega a
              // una ficha vacia y no ve el formato esperado.
              prefixIcon: const _SpanishPhonePrefix(),
              errorText: draft.numberError,
              inputFormatters: [
                AppInputFormatters.phoneSpanishNumberFormatter(
                  context: context,
                  invalidCharMessage: t.errorInvalidPhoneChar,
                  invalidPrefixMessage: t.errorPhoneInvalidPrefix,
                  maxLengthMessage: t.errorPhoneMaxLengthReached,
                ),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            flex: isOther ? 3 : 4,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  t.phoneOwnerLabel,
                  style: ownerHasError
                      ? AppTextStyles.label.copyWith(
                          color: Theme.of(context).colorScheme.error,
                        )
                      : AppTextStyles.label,
                ),
                const SizedBox(height: 6),
                DropdownButtonFormField<PhoneOwner>(
                  initialValue: draft.owner,
                  isExpanded: true,
                  decoration: InputDecoration(
                    errorText: draft.ownerError,
                    // Mismo contentPadding que AppTextField para que el valor
                    // seleccionado quede visualmente a la misma altura que el
                    // texto de los campos vecinos del formulario.
                    contentPadding: const EdgeInsets.only(top: 12, bottom: 2),
                  ),
                  items: PhoneOwner.values.map((owner) {
                    return DropdownMenuItem<PhoneOwner>(
                      value: owner,
                      child: Text(owner.localized(context)),
                    );
                  }).toList(),
                  onChanged: (value) {
                    setState(() {
                      draft.owner = value;
                      draft.ownerError = null;
                      if (value != PhoneOwner.otherRelative) {
                        draft.ownerDetailError = null;
                      }
                    });
                  },
                ),
              ],
            ),
          ),
          if (isOther) ...[
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              flex: 3,
              child: AppTextField(
                label: t.phoneOwnerOtherRelativeSpecifyLabel,
                hint: t.phoneOwnerOtherRelativeSpecifyHint,
                controller: draft.ownerDetailController,
                maxLength: _kPhoneOwnerDetailMaxLength,
                errorText: draft.ownerDetailError,
                inputFormatters: [
                  AppInputFormatters.freeTextFormatter(
                    context: context,
                    errorMessage: t.errorInvalidFreeTextChar,
                    maxLength: _kPhoneOwnerDetailMaxLength,
                    invalidStartMessage: t.errorFieldMustStartWithLetterOrDigit,
                  ),
                ],
              ),
            ),
          ],
          const SizedBox(width: AppSpacing.sm),
          Padding(
            padding: const EdgeInsets.only(top: 28),
            child: IconButton(
              tooltip: t.removePhoneTooltip,
              onPressed: canRemove ? () => _removePhoneDraft(index) : null,
              icon: const Icon(Icons.delete_outline),
              color: Colors.red,
            ),
          ),
        ],
      ),
    );
  }
}

// Prefijo visual del campo de telefono, compuesto por la bandera de Espana
// (reutilizando el paquete country_flags ya presente en el proyecto para el
// selector de idioma) y el codigo de pais "+34". Se muestra siempre dentro
// del TextField como prefixIcon, incluso cuando el campo esta vacio y sin
// foco, para que el usuario sepa en todo momento el formato esperado del
// numero de telefono. El conjunto se envuelve en un SizedBox con la altura
// aproximada de una linea del TextField y un Row con alineacion vertical al
// centro, para garantizar que la bandera y el "+34" queden siempre a la
// misma altura visual que el placeholder y que el texto que el usuario
// teclea, sin depender de las lineas de base calculadas por Flutter, que
// con elementos graficos mezclados con texto a veces producen una escalera
// visual indeseada.
class _SpanishPhonePrefix extends StatelessWidget {
  const _SpanishPhonePrefix();

  @override
  Widget build(BuildContext context) {
    // Se usa Transform.translate con un offset vertical concreto para bajar
    // el conjunto bandera+"+34" hasta la misma altura que el texto tecleado
    // en el campo. El offset Y positivo desplaza el contenido hacia abajo
    // respecto a su posicion natural, y es la forma mas directa y predecible
    // de controlar la alineacion fina con el texto del TextField, por encima
    // de otros enfoques basados en padding que Flutter puede recentrar de
    // formas contraintuitivas al variar el alto efectivo del widget.
    return Padding(
      padding: const EdgeInsets.only(left: 4, right: 8),
      child: Transform.translate(
        offset: const Offset(0, 0),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            CountryFlag.fromCountryCode(
              'ES',
              theme: const ImageTheme(
                width: 22,
                height: 16,
                shape: RoundedRectangle(3),
              ),
            ),
            const SizedBox(width: 6),
            const Text('+34'),
          ],
        ),
      ),
    );
  }
}
