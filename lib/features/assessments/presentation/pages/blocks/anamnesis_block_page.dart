import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../../config/theme/app_spacing.dart';
import '../../../../../config/theme/app_text_styles.dart';
import '../../../../../l10n/app_localizations.dart';
import '../../../../../shared/widgets/accordion_section.dart';
import '../../../../patients/domain/models/patient_model.dart';
import '../../../domain/models/anamnesis_adult.dart';
import '../../../domain/models/anamnesis_child.dart';
import '../../../domain/models/anamnesis_common.dart';
import '../../../domain/models/anamnesis_data.dart';
import '../../../domain/models/anamnesis_enums.dart';
import '../../../domain/models/assessment_model.dart';

// Bloque 2 del wizard de evaluacion diagnostica: anamnesis en 3 subbloques (comun siempre
// visible, infantil y adulto condicionales por edad). Muestra el formulario completo pero sin
// persistencia en esta tanda; la T4 anadira auto-guardado con debounce a traves del repository.
class AnamnesisBlockPage extends StatefulWidget {
  final PatientModel patient;
  final AssessmentModel assessment;
  final ValueChanged<AssessmentModel>? onAssessmentChanged;

  const AnamnesisBlockPage({
    super.key,
    required this.patient,
    required this.assessment,
    this.onAssessmentChanged,
  });

  @override
  State<AnamnesisBlockPage> createState() => _AnamnesisBlockPageState();
}

class _AnamnesisBlockPageState extends State<AnamnesisBlockPage> {
  // Estado local completo de la anamnesis que se esta editando. Se inicializa a partir de la
  // evaluacion cargada y se actualiza con cada cambio. En la T4 pasara a sincronizarse con
  // Firestore mediante el servicio de auto-guardado.
  late AnamnesisData _data;

  // Edad del paciente calculada una sola vez al abrir el bloque, usada para decidir que
  // bloques (infantil o adulto) arrancan activos y para mostrarla en el resumen superior.
  late int? _patientAgeYears;

  @override
  void initState() {
    super.initState();
    _patientAgeYears = widget.patient.age;
    _data = _resolveInitialData();
  }

  // Devuelve el estado inicial de anamnesis para esta sesion de edicion. Si la evaluacion ya
  // trae datos los conserva; si viene vacia, inicializa con los flags de bloque segun edad y
  // arranca common vacio, para que el logopeda empiece a rellenar inmediatamente.
  AnamnesisData _resolveInitialData() {
    final existing = widget.assessment.anamnesis;
    final hasAnyFlag = existing.childBlockEnabled || existing.adultBlockEnabled;
    if (hasAnyFlag) return existing;

    final age = _patientAgeYears;
    final childActive = age != null && age < 18;
    final adultActive = age == null || age >= 18;

    return existing.copyWith(
      childBlockEnabled: childActive,
      adultBlockEnabled: adultActive,
      child: childActive ? const AnamnesisChild() : null,
      adult: adultActive ? const AnamnesisAdult() : null,
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _buildSummary(t),
          const SizedBox(height: AppSpacing.md),
          _buildCommonSection(t),
          const SizedBox(height: AppSpacing.sm),
          _buildBlockToggles(t),
          const SizedBox(height: AppSpacing.sm),
          if (_data.childBlockEnabled) _buildChildSection(t),
          if (_data.childBlockEnabled) const SizedBox(height: AppSpacing.sm),
          if (_data.adultBlockEnabled) _buildAdultSection(t),
          if (_data.adultBlockEnabled) const SizedBox(height: AppSpacing.sm),
          _buildFinalNotesSection(t),
        ],
      ),
    );
  }

  // Resumen superior con nombre del paciente, edad calculada y bloques activos para contexto
  // rapido del logopeda al entrar en el bloque.
  Widget _buildSummary(AppLocalizations t) {
    final ageLabel = _patientAgeYears == null
        ? t.anamnesisSummaryAgeUnknown
        : t.anamnesisSummaryAgeYears(_patientAgeYears!);
    final activeBlocks = <String>[
      t.anamnesisBlockCommon,
      if (_data.childBlockEnabled) t.anamnesisBlockChild,
      if (_data.adultBlockEnabled) t.anamnesisBlockAdult,
    ].join(' · ');

    return Container(
      padding: const EdgeInsets.all(AppSpacing.sm),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '${widget.patient.name} ${widget.patient.surname} · $ageLabel',
            style: AppTextStyles.body.copyWith(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 2),
          Text(
            '${t.anamnesisSummaryActiveBlocks}: $activeBlocks',
            style: AppTextStyles.bodySecondary,
          ),
        ],
      ),
    );
  }

  // Fila con los dos switches para activar o desactivar manualmente los bloques infantil y
  // adulto, independientemente de la edad calculada. Se muestra entre el bloque comun y los
  // condicionales para que el logopeda decida antes de empezar a rellenar. Cada switch va
  // pegado a su etiqueta para evitar la confusion visual que generaba separarlos mucho con
  // Expanded. Al desactivar un bloque los datos NO se borran: solo se oculta la UI, de forma
  // que si el logopeda se arrepiente puede reactivar el bloque sin perder nada escrito.
  Widget _buildBlockToggles(AppLocalizations t) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
      child: Row(
        children: [
          _BlockToggle(
            label: t.anamnesisToggleChildBlock,
            value: _data.childBlockEnabled,
            onChanged: (value) {
              setState(() {
                _data = _data.copyWith(childBlockEnabled: value);
              });
              _notifyChange();
            },
          ),
          const SizedBox(width: AppSpacing.xl),
          _BlockToggle(
            label: t.anamnesisToggleAdultBlock,
            value: _data.adultBlockEnabled,
            onChanged: (value) {
              setState(() {
                _data = _data.copyWith(adultBlockEnabled: value);
              });
              _notifyChange();
            },
          ),
        ],
      ),
    );
  }

  // Seccion del bloque comun. Arranca expandida porque es el primero que se rellena en toda
  // anamnesis y asi la primera interaccion no requiere abrir nada.
  Widget _buildCommonSection(AppLocalizations t) {
    final common = _data.common;
    return AccordionSection(
      title: t.anamnesisBlockCommon,
      subtitle: t.anamnesisBlockCommonSubtitle,
      initiallyExpanded: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _multilineField(
            label: t.anamnesisCommonReason,
            initialValue: common.reasonForConsultation,
            onChanged: (v) =>
                _updateCommon(common.copyWith(reasonForConsultation: v)),
          ),
          const SizedBox(height: AppSpacing.sm),
          _textField(
            label: t.anamnesisCommonReferringProfessional,
            initialValue: common.referringProfessional,
            onChanged: (v) =>
                _updateCommon(common.copyWith(referringProfessional: v)),
          ),
          const SizedBox(height: AppSpacing.sm),
          _multilineField(
            label: t.anamnesisCommonMedicalDiagnoses,
            initialValue: common.medicalDiagnoses,
            onChanged: (v) =>
                _updateCommon(common.copyWith(medicalDiagnoses: v)),
          ),
          const SizedBox(height: AppSpacing.sm),
          _multilineField(
            label: t.anamnesisCommonCurrentMedications,
            initialValue: common.currentMedications,
            onChanged: (v) =>
                _updateCommon(common.copyWith(currentMedications: v)),
          ),
          const SizedBox(height: AppSpacing.sm),
          _multilineField(
            label: t.anamnesisCommonFamilyHistory,
            initialValue: common.familyHistory,
            onChanged: (v) => _updateCommon(common.copyWith(familyHistory: v)),
          ),
          const SizedBox(height: AppSpacing.sm),
          _enumDropdown<MotherTongue>(
            label: t.anamnesisCommonMotherTongue,
            value: common.motherTongue,
            values: MotherTongue.values,
            labelFor: (e) => _motherTongueLabel(t, e),
            onChanged: (v) => _updateCommon(common.copyWith(motherTongue: v)),
          ),
          const SizedBox(height: AppSpacing.sm),
          _enumDropdown<Laterality>(
            label: t.anamnesisCommonLaterality,
            value: common.laterality,
            values: Laterality.values,
            labelFor: (e) => _lateralityLabel(t, e),
            onChanged: (v) => _updateCommon(common.copyWith(laterality: v)),
          ),
          const SizedBox(height: AppSpacing.sm),
          _multilineField(
            label: t.anamnesisCommonPreviousTherapy,
            initialValue: common.previousSpeechTherapy,
            onChanged: (v) =>
                _updateCommon(common.copyWith(previousSpeechTherapy: v)),
          ),
          const SizedBox(height: AppSpacing.sm),
          _multilineField(
            label: t.anamnesisCommonPreviousAssessments,
            initialValue: common.previousAssessments,
            onChanged: (v) =>
                _updateCommon(common.copyWith(previousAssessments: v)),
          ),
          const SizedBox(height: AppSpacing.sm),
          _multilineField(
            label: t.anamnesisCommonAdditionalInfo,
            initialValue: common.additionalRelevantInfo,
            onChanged: (v) =>
                _updateCommon(common.copyWith(additionalRelevantInfo: v)),
          ),
          const SizedBox(height: AppSpacing.sm),
          _multilineField(
            label: t.anamnesisNarrative,
            initialValue: common.narrative,
            onChanged: (v) => _updateCommon(common.copyWith(narrative: v)),
          ),
        ],
      ),
    );
  }

  // Seccion del bloque infantil. Solo se renderiza cuando childBlockEnabled es true.
  Widget _buildChildSection(AppLocalizations t) {
    final child = _data.child ?? const AnamnesisChild();
    return AccordionSection(
      title: t.anamnesisBlockChild,
      subtitle: t.anamnesisBlockChildSubtitle,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _numberField(
            label: t.anamnesisChildPregnancyWeeks,
            initialValue: child.pregnancyWeeksAtBirth,
            onChanged: (v) =>
                _updateChild(child.copyWith(pregnancyWeeksAtBirth: v)),
          ),
          const SizedBox(height: AppSpacing.sm),
          _enumDropdown<BirthDeliveryType>(
            label: t.anamnesisChildDeliveryType,
            value: child.deliveryType,
            values: BirthDeliveryType.values,
            labelFor: (e) => _deliveryTypeLabel(t, e),
            onChanged: (v) => _updateChild(child.copyWith(deliveryType: v)),
          ),
          const SizedBox(height: AppSpacing.sm),
          _multilineField(
            label: t.anamnesisChildPerinatalComplications,
            initialValue: child.perinatalComplications,
            onChanged: (v) =>
                _updateChild(child.copyWith(perinatalComplications: v)),
          ),
          const SizedBox(height: AppSpacing.sm),
          _numberField(
            label: t.anamnesisChildBirthWeight,
            initialValue: child.birthWeightGrams,
            onChanged: (v) => _updateChild(child.copyWith(birthWeightGrams: v)),
          ),
          const SizedBox(height: AppSpacing.sm),
          _textField(
            label: t.anamnesisChildBreastfeeding,
            initialValue: child.breastfeedingDuration,
            onChanged: (v) =>
                _updateChild(child.copyWith(breastfeedingDuration: v)),
          ),
          const SizedBox(height: AppSpacing.sm),
          _multilineField(
            label: t.anamnesisChildFeedingDifficulties,
            initialValue: child.feedingDifficulties,
            onChanged: (v) =>
                _updateChild(child.copyWith(feedingDifficulties: v)),
          ),
          const SizedBox(height: AppSpacing.sm),
          _numberField(
            label: t.anamnesisChildFirstWordsMonths,
            initialValue: child.firstWordsMonthsAgo,
            onChanged: (v) =>
                _updateChild(child.copyWith(firstWordsMonthsAgo: v)),
          ),
          const SizedBox(height: AppSpacing.sm),
          _numberField(
            label: t.anamnesisChildFirstSentencesMonths,
            initialValue: child.firstSentencesMonthsAgo,
            onChanged: (v) =>
                _updateChild(child.copyWith(firstSentencesMonthsAgo: v)),
          ),
          const SizedBox(height: AppSpacing.sm),
          _multilineField(
            label: t.anamnesisChildMotorMilestones,
            initialValue: child.motorMilestones,
            onChanged: (v) => _updateChild(child.copyWith(motorMilestones: v)),
          ),
          const SizedBox(height: AppSpacing.sm),
          _multilineField(
            label: t.anamnesisChildLanguageMilestones,
            initialValue: child.languageMilestones,
            onChanged: (v) =>
                _updateChild(child.copyWith(languageMilestones: v)),
          ),
          const SizedBox(height: AppSpacing.sm),
          _multilineField(
            label: t.anamnesisChildSocialDevelopment,
            initialValue: child.socialDevelopment,
            onChanged: (v) =>
                _updateChild(child.copyWith(socialDevelopment: v)),
          ),
          const SizedBox(height: AppSpacing.sm),
          _multilineField(
            label: t.anamnesisChildSleepPatterns,
            initialValue: child.sleepPatterns,
            onChanged: (v) => _updateChild(child.copyWith(sleepPatterns: v)),
          ),
          const SizedBox(height: AppSpacing.sm),
          _textField(
            label: t.anamnesisChildCurrentSchooling,
            initialValue: child.currentSchoolingStage,
            onChanged: (v) =>
                _updateChild(child.copyWith(currentSchoolingStage: v)),
          ),
          const SizedBox(height: AppSpacing.sm),
          _multilineField(
            label: t.anamnesisChildSchoolSupport,
            initialValue: child.schoolSupport,
            onChanged: (v) => _updateChild(child.copyWith(schoolSupport: v)),
          ),
          const SizedBox(height: AppSpacing.sm),
          _multilineField(
            label: t.anamnesisChildAcademicPerformance,
            initialValue: child.academicPerformance,
            onChanged: (v) =>
                _updateChild(child.copyWith(academicPerformance: v)),
          ),
          const SizedBox(height: AppSpacing.sm),
          _multilineField(
            label: t.anamnesisChildBehavioralConcerns,
            initialValue: child.behavioralConcerns,
            onChanged: (v) =>
                _updateChild(child.copyWith(behavioralConcerns: v)),
          ),
          const SizedBox(height: AppSpacing.sm),
          _multilineField(
            label: t.anamnesisChildPediatricConditions,
            initialValue: child.pediatricConditions,
            onChanged: (v) =>
                _updateChild(child.copyWith(pediatricConditions: v)),
          ),
          const SizedBox(height: AppSpacing.sm),
          _multilineField(
            label: t.anamnesisChildEarInfections,
            initialValue: child.previousEarInfections,
            onChanged: (v) =>
                _updateChild(child.copyWith(previousEarInfections: v)),
          ),
          const SizedBox(height: AppSpacing.sm),
          _multilineField(
            label: t.anamnesisNarrative,
            initialValue: child.narrative,
            onChanged: (v) => _updateChild(child.copyWith(narrative: v)),
          ),
        ],
      ),
    );
  }

  // Seccion del bloque adulto. Solo se renderiza cuando adultBlockEnabled es true.
  Widget _buildAdultSection(AppLocalizations t) {
    final adult = _data.adult ?? const AnamnesisAdult();
    return AccordionSection(
      title: t.anamnesisBlockAdult,
      subtitle: t.anamnesisBlockAdultSubtitle,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _enumDropdown<EducationLevel>(
            label: t.anamnesisAdultEducationLevel,
            value: adult.educationLevel,
            values: EducationLevel.values,
            labelFor: (e) => _educationLevelLabel(t, e),
            onChanged: (v) => _updateAdult(adult.copyWith(educationLevel: v)),
          ),
          const SizedBox(height: AppSpacing.sm),
          _textField(
            label: t.anamnesisAdultCurrentOccupation,
            initialValue: adult.currentOccupation,
            onChanged: (v) =>
                _updateAdult(adult.copyWith(currentOccupation: v)),
          ),
          const SizedBox(height: AppSpacing.sm),
          _multilineField(
            label: t.anamnesisAdultVocalDemands,
            initialValue: adult.vocalDemandsAtWork,
            onChanged: (v) =>
                _updateAdult(adult.copyWith(vocalDemandsAtWork: v)),
          ),
          const SizedBox(height: AppSpacing.sm),
          _enumDropdown<LivingArrangement>(
            label: t.anamnesisAdultLivingArrangement,
            value: adult.livingArrangement,
            values: LivingArrangement.values,
            labelFor: (e) => _livingArrangementLabel(t, e),
            onChanged: (v) =>
                _updateAdult(adult.copyWith(livingArrangement: v)),
          ),
          const SizedBox(height: AppSpacing.sm),
          _multilineField(
            label: t.anamnesisAdultSocialSupport,
            initialValue: adult.socialSupport,
            onChanged: (v) => _updateAdult(adult.copyWith(socialSupport: v)),
          ),
          const SizedBox(height: AppSpacing.sm),
          _multilineField(
            label: t.anamnesisAdultNeurologicalHistory,
            initialValue: adult.neurologicalHistory,
            onChanged: (v) =>
                _updateAdult(adult.copyWith(neurologicalHistory: v)),
          ),
          const SizedBox(height: AppSpacing.sm),
          _multilineField(
            label: t.anamnesisAdultStrokeTbi,
            initialValue: adult.strokeOrTbiHistory,
            onChanged: (v) =>
                _updateAdult(adult.copyWith(strokeOrTbiHistory: v)),
          ),
          const SizedBox(height: AppSpacing.sm),
          _multilineField(
            label: t.anamnesisAdultCognitiveComplaints,
            initialValue: adult.cognitiveComplaints,
            onChanged: (v) =>
                _updateAdult(adult.copyWith(cognitiveComplaints: v)),
          ),
          const SizedBox(height: AppSpacing.sm),
          _multilineField(
            label: t.anamnesisAdultVoiceHistory,
            initialValue: adult.voiceHistory,
            onChanged: (v) => _updateAdult(adult.copyWith(voiceHistory: v)),
          ),
          const SizedBox(height: AppSpacing.sm),
          _multilineField(
            label: t.anamnesisAdultSwallowingHistory,
            initialValue: adult.swallowingHistory,
            onChanged: (v) =>
                _updateAdult(adult.copyWith(swallowingHistory: v)),
          ),
          const SizedBox(height: AppSpacing.sm),
          _multilineField(
            label: t.anamnesisAdultHearingHistory,
            initialValue: adult.hearingHistory,
            onChanged: (v) => _updateAdult(adult.copyWith(hearingHistory: v)),
          ),
          const SizedBox(height: AppSpacing.sm),
          _textField(
            label: t.anamnesisAdultSmokingHabits,
            initialValue: adult.smokingHabits,
            onChanged: (v) => _updateAdult(adult.copyWith(smokingHabits: v)),
          ),
          const SizedBox(height: AppSpacing.sm),
          _textField(
            label: t.anamnesisAdultAlcoholHabits,
            initialValue: adult.alcoholHabits,
            onChanged: (v) => _updateAdult(adult.copyWith(alcoholHabits: v)),
          ),
          const SizedBox(height: AppSpacing.sm),
          _textField(
            label: t.anamnesisAdultHydrationHabits,
            initialValue: adult.hydrationHabits,
            onChanged: (v) => _updateAdult(adult.copyWith(hydrationHabits: v)),
          ),
          const SizedBox(height: AppSpacing.sm),
          _multilineField(
            label: t.anamnesisAdultSleepPatterns,
            initialValue: adult.sleepPatterns,
            onChanged: (v) => _updateAdult(adult.copyWith(sleepPatterns: v)),
          ),
          const SizedBox(height: AppSpacing.sm),
          _multilineField(
            label: t.anamnesisAdultPreviousSurgeries,
            initialValue: adult.previousSurgeries,
            onChanged: (v) =>
                _updateAdult(adult.copyWith(previousSurgeries: v)),
          ),
          const SizedBox(height: AppSpacing.sm),
          _multilineField(
            label: t.anamnesisAdultOccupationalExposures,
            initialValue: adult.occupationalExposures,
            onChanged: (v) =>
                _updateAdult(adult.copyWith(occupationalExposures: v)),
          ),
          const SizedBox(height: AppSpacing.sm),
          _multilineField(
            label: t.anamnesisNarrative,
            initialValue: adult.narrative,
            onChanged: (v) => _updateAdult(adult.copyWith(narrative: v)),
          ),
        ],
      ),
    );
  }

  // Seccion de cierre con notas finales del logopeda. Es un unico campo multilinea y queda al
  // final del formulario como campo transversal.
  Widget _buildFinalNotesSection(AppLocalizations t) {
    return AccordionSection(
      title: t.anamnesisFinalNotes,
      subtitle: t.anamnesisFinalNotesSubtitle,
      child: _multilineField(
        label: t.anamnesisFinalNotes,
        initialValue: _data.finalNotes,
        onChanged: (v) {
          setState(() => _data = _data.copyWith(finalNotes: v));
          _notifyChange();
        },
      ),
    );
  }

  // Actualiza el bloque comun manteniendo el resto de la anamnesis intacto.
  void _updateCommon(AnamnesisCommon next) {
    setState(() => _data = _data.copyWith(common: next));
    _notifyChange();
  }

  // Actualiza el bloque infantil manteniendo el resto de la anamnesis intacto.
  void _updateChild(AnamnesisChild next) {
    setState(() => _data = _data.copyWith(child: next));
    _notifyChange();
  }

  // Actualiza el bloque adulto manteniendo el resto de la anamnesis intacto.
  void _updateAdult(AnamnesisAdult next) {
    setState(() => _data = _data.copyWith(adult: next));
    _notifyChange();
  }

  // Campo de texto de una sola linea, usado para datos cortos como profesion o escolarizacion.
  Widget _textField({
    required String label,
    required String? initialValue,
    required ValueChanged<String?> onChanged,
  }) {
    return TextFormField(
      initialValue: initialValue ?? '',
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
      ),
      onChanged: (v) => onChanged(v.isEmpty ? null : v),
    );
  }

  // Campo de texto multilinea con minimo 3 lineas y crecimiento automatico, para narrativos y
  // descripciones largas.
  Widget _multilineField({
    required String label,
    required String? initialValue,
    required ValueChanged<String?> onChanged,
  }) {
    return TextFormField(
      initialValue: initialValue ?? '',
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
      ),
      minLines: 3,
      maxLines: null,
      keyboardType: TextInputType.multiline,
      onChanged: (v) => onChanged(v.isEmpty ? null : v),
    );
  }

  // Campo numerico que solo acepta enteros no negativos, para edades en meses o pesos en
  // gramos. Rechaza cualquier caracter no digito y avisa al usuario con un SnackBar discreto
  // cuando intenta meter una letra, para mantener la misma experiencia de feedback que el
  // resto de formularios del programa.
  Widget _numberField({
    required String label,
    required int? initialValue,
    required ValueChanged<int?> onChanged,
  }) {
    return TextFormField(
      initialValue: initialValue?.toString() ?? '',
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
      ),
      keyboardType: TextInputType.number,
      inputFormatters: [
        _RejectNonDigitsFormatter(onRejected: _notifyNumericOnly),
      ],
      onChanged: (v) => onChanged(int.tryParse(v)),
    );
  }

  // Marca de la ultima vez que se mostro el aviso de "solo numeros", para no inundar la
  // pantalla con SnackBars si el usuario mantiene pulsada una letra o pega un texto largo.
  DateTime? _lastNumericWarningAt;

  // Muestra un SnackBar breve avisando de que el campo solo acepta numeros, con throttle de
  // dos segundos para evitar repeticion molesta.
  void _notifyNumericOnly() {
    final now = DateTime.now();
    final last = _lastNumericWarningAt;
    if (last != null && now.difference(last) < const Duration(seconds: 2)) {
      return;
    }
    _lastNumericWarningAt = now;

    if (!mounted) return;
    final messenger = ScaffoldMessenger.of(context);
    messenger.removeCurrentSnackBar();
    messenger.showSnackBar(
      SnackBar(
        content: Text(AppLocalizations.of(context)!.numericFieldOnlyDigits),
        duration: const Duration(milliseconds: 1600),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  // Dropdown generico para enums, con opcion "Sin especificar" al principio que mapea a null.
  Widget _enumDropdown<T>({
    required String label,
    required T? value,
    required List<T> values,
    required String Function(T) labelFor,
    required ValueChanged<T?> onChanged,
  }) {
    final t = AppLocalizations.of(context)!;
    return DropdownButtonFormField<T>(
      initialValue: value,
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
      ),
      items: [
        DropdownMenuItem<T>(
          value: null,
          child: Text(t.anamnesisDropdownUnspecified),
        ),
        for (final e in values)
          DropdownMenuItem<T>(value: e, child: Text(labelFor(e))),
      ],
      onChanged: onChanged,
    );
  }

  // Etiqueta traducida de tipo de parto.
  String _deliveryTypeLabel(AppLocalizations t, BirthDeliveryType value) {
    switch (value) {
      case BirthDeliveryType.vaginal:
        return t.anamnesisDeliveryVaginal;
      case BirthDeliveryType.cesarean:
        return t.anamnesisDeliveryCesarean;
      case BirthDeliveryType.instrumental:
        return t.anamnesisDeliveryInstrumental;
      case BirthDeliveryType.unknown:
        return t.anamnesisValueUnknown;
    }
  }

  // Etiqueta traducida de nivel educativo.
  String _educationLevelLabel(AppLocalizations t, EducationLevel value) {
    switch (value) {
      case EducationLevel.none:
        return t.anamnesisEducationNone;
      case EducationLevel.primary:
        return t.anamnesisEducationPrimary;
      case EducationLevel.secondary:
        return t.anamnesisEducationSecondary;
      case EducationLevel.highSchool:
        return t.anamnesisEducationHighSchool;
      case EducationLevel.vocational:
        return t.anamnesisEducationVocational;
      case EducationLevel.bachelor:
        return t.anamnesisEducationBachelor;
      case EducationLevel.master:
        return t.anamnesisEducationMaster;
      case EducationLevel.doctorate:
        return t.anamnesisEducationDoctorate;
      case EducationLevel.unknown:
        return t.anamnesisValueUnknown;
    }
  }

  // Etiqueta traducida de convivencia.
  String _livingArrangementLabel(AppLocalizations t, LivingArrangement value) {
    switch (value) {
      case LivingArrangement.withParents:
        return t.anamnesisLivingWithParents;
      case LivingArrangement.withPartner:
        return t.anamnesisLivingWithPartner;
      case LivingArrangement.withPartnerAndChildren:
        return t.anamnesisLivingWithPartnerAndChildren;
      case LivingArrangement.withChildren:
        return t.anamnesisLivingWithChildren;
      case LivingArrangement.alone:
        return t.anamnesisLivingAlone;
      case LivingArrangement.residence:
        return t.anamnesisLivingResidence;
      case LivingArrangement.other:
        return t.anamnesisLivingOther;
      case LivingArrangement.unknown:
        return t.anamnesisValueUnknown;
    }
  }

  // Etiqueta traducida de lateralidad.
  String _lateralityLabel(AppLocalizations t, Laterality value) {
    switch (value) {
      case Laterality.rightHanded:
        return t.anamnesisLateralityRight;
      case Laterality.leftHanded:
        return t.anamnesisLateralityLeft;
      case Laterality.ambidextrous:
        return t.anamnesisLateralityAmbidextrous;
      case Laterality.unknown:
        return t.anamnesisValueUnknown;
    }
  }

  // Etiqueta traducida de lengua materna.
  String _motherTongueLabel(AppLocalizations t, MotherTongue value) {
    switch (value) {
      case MotherTongue.spanish:
        return t.anamnesisMotherTongueSpanish;
      case MotherTongue.english:
        return t.anamnesisMotherTongueEnglish;
      case MotherTongue.catalan:
        return t.anamnesisMotherTongueCatalan;
      case MotherTongue.galician:
        return t.anamnesisMotherTongueGalician;
      case MotherTongue.basque:
        return t.anamnesisMotherTongueBasque;
      case MotherTongue.other:
        return t.anamnesisMotherTongueOther;
      case MotherTongue.unknown:
        return t.anamnesisValueUnknown;
    }
  }

  // Centraliza las notificaciones de cambio hacia arriba: toma el ultimo _data, lo pega en el
  // AssessmentModel y se lo pasa al wizard, que a su vez lo entrega al auto-guardado.
  void _notifyChange() {
    final updated = widget.assessment.copyWith(anamnesis: _data);
    widget.onAssessmentChanged?.call(updated);
  }
}

// Fila compacta con etiqueta y switch pegados, usada por el toggle de activacion de bloques
// infantil y adulto en la cabecera de la anamnesis. Separado de SwitchListTile para evitar
// que el control se estire al ancho completo cuando se coloca dentro de un Expanded.
class _BlockToggle extends StatelessWidget {
  final String label;
  final bool value;
  final ValueChanged<bool> onChanged;

  const _BlockToggle({
    required this.label,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => onChanged(!value),
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.xs,
          vertical: 4,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(label, style: AppTextStyles.body),
            const SizedBox(width: AppSpacing.sm),
            Switch(value: value, onChanged: onChanged),
          ],
        ),
      ),
    );
  }
}

// TextInputFormatter personalizado que rechaza caracteres no numericos pero invoca un callback
// cuando lo hace, para que la UI pueda avisar al usuario con un SnackBar discreto en vez de
// descartar en silencio.
class _RejectNonDigitsFormatter extends TextInputFormatter {
  final VoidCallback onRejected;

  _RejectNonDigitsFormatter({required this.onRejected});

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final filtered = newValue.text.replaceAll(RegExp(r'[^0-9]'), '');
    if (filtered == newValue.text) return newValue;
    onRejected();
    return TextEditingValue(
      text: filtered,
      selection: TextSelection.collapsed(
        offset: filtered.length.clamp(0, filtered.length),
      ),
    );
  }
}
