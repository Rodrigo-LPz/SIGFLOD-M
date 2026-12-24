import 'anamnesis_enums.dart';

// Bloque infantil de anamnesis, visible solo cuando el paciente es menor de 18 anos (calculo
// automatico desde birthDate) o cuando el logopeda lo activa manualmente para un caso adulto
// con historia infantil relevante. Recoge historia perinatal, desarrollo motor y lenguaje, y
// datos escolares. Todos los campos son opcionales.
class AnamnesisChild {
  final int? pregnancyWeeksAtBirth;
  final BirthDeliveryType? deliveryType;
  final String? perinatalComplications;
  final int? birthWeightGrams;
  final String? breastfeedingDuration;
  final String? feedingDifficulties;
  final int? firstWordsMonthsAgo;
  final int? firstSentencesMonthsAgo;
  final String? motorMilestones;
  final String? languageMilestones;
  final String? socialDevelopment;
  final String? sleepPatterns;
  final String? currentSchoolingStage;
  final String? schoolSupport;
  final String? academicPerformance;
  final String? behavioralConcerns;
  final String? pediatricConditions;
  final String? previousEarInfections;
  final String? narrative;

  const AnamnesisChild({
    this.pregnancyWeeksAtBirth,
    this.deliveryType,
    this.perinatalComplications,
    this.birthWeightGrams,
    this.breastfeedingDuration,
    this.feedingDifficulties,
    this.firstWordsMonthsAgo,
    this.firstSentencesMonthsAgo,
    this.motorMilestones,
    this.languageMilestones,
    this.socialDevelopment,
    this.sleepPatterns,
    this.currentSchoolingStage,
    this.schoolSupport,
    this.academicPerformance,
    this.behavioralConcerns,
    this.pediatricConditions,
    this.previousEarInfections,
    this.narrative,
  });

  AnamnesisChild copyWith({
    int? pregnancyWeeksAtBirth,
    BirthDeliveryType? deliveryType,
    String? perinatalComplications,
    int? birthWeightGrams,
    String? breastfeedingDuration,
    String? feedingDifficulties,
    int? firstWordsMonthsAgo,
    int? firstSentencesMonthsAgo,
    String? motorMilestones,
    String? languageMilestones,
    String? socialDevelopment,
    String? sleepPatterns,
    String? currentSchoolingStage,
    String? schoolSupport,
    String? academicPerformance,
    String? behavioralConcerns,
    String? pediatricConditions,
    String? previousEarInfections,
    String? narrative,
  }) {
    return AnamnesisChild(
      pregnancyWeeksAtBirth:
          pregnancyWeeksAtBirth ?? this.pregnancyWeeksAtBirth,
      deliveryType: deliveryType ?? this.deliveryType,
      perinatalComplications:
          perinatalComplications ?? this.perinatalComplications,
      birthWeightGrams: birthWeightGrams ?? this.birthWeightGrams,
      breastfeedingDuration:
          breastfeedingDuration ?? this.breastfeedingDuration,
      feedingDifficulties: feedingDifficulties ?? this.feedingDifficulties,
      firstWordsMonthsAgo: firstWordsMonthsAgo ?? this.firstWordsMonthsAgo,
      firstSentencesMonthsAgo:
          firstSentencesMonthsAgo ?? this.firstSentencesMonthsAgo,
      motorMilestones: motorMilestones ?? this.motorMilestones,
      languageMilestones: languageMilestones ?? this.languageMilestones,
      socialDevelopment: socialDevelopment ?? this.socialDevelopment,
      sleepPatterns: sleepPatterns ?? this.sleepPatterns,
      currentSchoolingStage:
          currentSchoolingStage ?? this.currentSchoolingStage,
      schoolSupport: schoolSupport ?? this.schoolSupport,
      academicPerformance: academicPerformance ?? this.academicPerformance,
      behavioralConcerns: behavioralConcerns ?? this.behavioralConcerns,
      pediatricConditions: pediatricConditions ?? this.pediatricConditions,
      previousEarInfections:
          previousEarInfections ?? this.previousEarInfections,
      narrative: narrative ?? this.narrative,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'pregnancyWeeksAtBirth': pregnancyWeeksAtBirth,
      'deliveryType': deliveryType != null
          ? AnamnesisEnumsMapper.deliveryCode(deliveryType!)
          : null,
      'perinatalComplications': perinatalComplications,
      'birthWeightGrams': birthWeightGrams,
      'breastfeedingDuration': breastfeedingDuration,
      'feedingDifficulties': feedingDifficulties,
      'firstWordsMonthsAgo': firstWordsMonthsAgo,
      'firstSentencesMonthsAgo': firstSentencesMonthsAgo,
      'motorMilestones': motorMilestones,
      'languageMilestones': languageMilestones,
      'socialDevelopment': socialDevelopment,
      'sleepPatterns': sleepPatterns,
      'currentSchoolingStage': currentSchoolingStage,
      'schoolSupport': schoolSupport,
      'academicPerformance': academicPerformance,
      'behavioralConcerns': behavioralConcerns,
      'pediatricConditions': pediatricConditions,
      'previousEarInfections': previousEarInfections,
      'narrative': narrative,
    };
  }

  factory AnamnesisChild.fromMap(Map<String, dynamic> map) {
    return AnamnesisChild(
      pregnancyWeeksAtBirth: map['pregnancyWeeksAtBirth'] as int?,
      deliveryType: AnamnesisEnumsMapper.deliveryFromCode(
        map['deliveryType'] as String?,
      ),
      perinatalComplications: map['perinatalComplications'] as String?,
      birthWeightGrams: map['birthWeightGrams'] as int?,
      breastfeedingDuration: map['breastfeedingDuration'] as String?,
      feedingDifficulties: map['feedingDifficulties'] as String?,
      firstWordsMonthsAgo: map['firstWordsMonthsAgo'] as int?,
      firstSentencesMonthsAgo: map['firstSentencesMonthsAgo'] as int?,
      motorMilestones: map['motorMilestones'] as String?,
      languageMilestones: map['languageMilestones'] as String?,
      socialDevelopment: map['socialDevelopment'] as String?,
      sleepPatterns: map['sleepPatterns'] as String?,
      currentSchoolingStage: map['currentSchoolingStage'] as String?,
      schoolSupport: map['schoolSupport'] as String?,
      academicPerformance: map['academicPerformance'] as String?,
      behavioralConcerns: map['behavioralConcerns'] as String?,
      pediatricConditions: map['pediatricConditions'] as String?,
      previousEarInfections: map['previousEarInfections'] as String?,
      narrative: map['narrative'] as String?,
    );
  }
}
