import 'anamnesis_enums.dart';

// Bloque comun de anamnesis, siempre visible independientemente de la edad del paciente.
// Recoge motivo de consulta, derivante, antecedentes familiares y datos generales que tienen
// sentido tanto para un paciente infantil como para uno adulto. Todos los campos son opcionales
// para permitir guardar borradores parciales; la validacion de obligatoriedad vive en el
// servicio de cierre de evaluacion, no aqui.
class AnamnesisCommon {
  final String? reasonForConsultation;
  final String? referringProfessional;
  final String? medicalDiagnoses;
  final String? currentMedications;
  final String? familyHistory;
  final MotherTongue? motherTongue;
  final List<String> otherSpokenLanguages;
  final Laterality? laterality;
  final String? previousSpeechTherapy;
  final String? previousAssessments;
  final String? additionalRelevantInfo;
  final String? narrative;

  const AnamnesisCommon({
    this.reasonForConsultation,
    this.referringProfessional,
    this.medicalDiagnoses,
    this.currentMedications,
    this.familyHistory,
    this.motherTongue,
    this.otherSpokenLanguages = const [],
    this.laterality,
    this.previousSpeechTherapy,
    this.previousAssessments,
    this.additionalRelevantInfo,
    this.narrative,
  });

  AnamnesisCommon copyWith({
    String? reasonForConsultation,
    String? referringProfessional,
    String? medicalDiagnoses,
    String? currentMedications,
    String? familyHistory,
    MotherTongue? motherTongue,
    List<String>? otherSpokenLanguages,
    Laterality? laterality,
    String? previousSpeechTherapy,
    String? previousAssessments,
    String? additionalRelevantInfo,
    String? narrative,
  }) {
    return AnamnesisCommon(
      reasonForConsultation:
          reasonForConsultation ?? this.reasonForConsultation,
      referringProfessional:
          referringProfessional ?? this.referringProfessional,
      medicalDiagnoses: medicalDiagnoses ?? this.medicalDiagnoses,
      currentMedications: currentMedications ?? this.currentMedications,
      familyHistory: familyHistory ?? this.familyHistory,
      motherTongue: motherTongue ?? this.motherTongue,
      otherSpokenLanguages: otherSpokenLanguages ?? this.otherSpokenLanguages,
      laterality: laterality ?? this.laterality,
      previousSpeechTherapy:
          previousSpeechTherapy ?? this.previousSpeechTherapy,
      previousAssessments: previousAssessments ?? this.previousAssessments,
      additionalRelevantInfo:
          additionalRelevantInfo ?? this.additionalRelevantInfo,
      narrative: narrative ?? this.narrative,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'reasonForConsultation': reasonForConsultation,
      'referringProfessional': referringProfessional,
      'medicalDiagnoses': medicalDiagnoses,
      'currentMedications': currentMedications,
      'familyHistory': familyHistory,
      'motherTongue': motherTongue != null
          ? AnamnesisEnumsMapper.motherTongueCode(motherTongue!)
          : null,
      'otherSpokenLanguages': otherSpokenLanguages,
      'laterality': laterality != null
          ? AnamnesisEnumsMapper.lateralityCode(laterality!)
          : null,
      'previousSpeechTherapy': previousSpeechTherapy,
      'previousAssessments': previousAssessments,
      'additionalRelevantInfo': additionalRelevantInfo,
      'narrative': narrative,
    };
  }

  factory AnamnesisCommon.fromMap(Map<String, dynamic> map) {
    return AnamnesisCommon(
      reasonForConsultation: map['reasonForConsultation'] as String?,
      referringProfessional: map['referringProfessional'] as String?,
      medicalDiagnoses: map['medicalDiagnoses'] as String?,
      currentMedications: map['currentMedications'] as String?,
      familyHistory: map['familyHistory'] as String?,
      motherTongue: AnamnesisEnumsMapper.motherTongueFromCode(
        map['motherTongue'] as String?,
      ),
      otherSpokenLanguages:
          (map['otherSpokenLanguages'] as List?)?.cast<String>() ?? const [],
      laterality: AnamnesisEnumsMapper.lateralityFromCode(
        map['laterality'] as String?,
      ),
      previousSpeechTherapy: map['previousSpeechTherapy'] as String?,
      previousAssessments: map['previousAssessments'] as String?,
      additionalRelevantInfo: map['additionalRelevantInfo'] as String?,
      narrative: map['narrative'] as String?,
    );
  }
}
