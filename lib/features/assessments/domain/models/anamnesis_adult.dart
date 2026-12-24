import 'anamnesis_enums.dart';

// Bloque adulto de anamnesis, visible solo cuando el paciente es mayor o igual a 18 anos
// (calculo automatico desde birthDate) o cuando el logopeda lo activa manualmente para un caso
// infantil con contexto adulto relevante. Recoge historia educativa, laboral, antecedentes
// medicos relevantes para logopedia y habitos. Todos los campos son opcionales.
class AnamnesisAdult {
  final EducationLevel? educationLevel;
  final String? currentOccupation;
  final String? vocalDemandsAtWork;
  final LivingArrangement? livingArrangement;
  final String? socialSupport;
  final String? neurologicalHistory;
  final String? strokeOrTbiHistory;
  final String? cognitiveComplaints;
  final String? voiceHistory;
  final String? swallowingHistory;
  final String? hearingHistory;
  final String? smokingHabits;
  final String? alcoholHabits;
  final String? hydrationHabits;
  final String? sleepPatterns;
  final String? previousSurgeries;
  final String? occupationalExposures;
  final String? narrative;

  const AnamnesisAdult({
    this.educationLevel,
    this.currentOccupation,
    this.vocalDemandsAtWork,
    this.livingArrangement,
    this.socialSupport,
    this.neurologicalHistory,
    this.strokeOrTbiHistory,
    this.cognitiveComplaints,
    this.voiceHistory,
    this.swallowingHistory,
    this.hearingHistory,
    this.smokingHabits,
    this.alcoholHabits,
    this.hydrationHabits,
    this.sleepPatterns,
    this.previousSurgeries,
    this.occupationalExposures,
    this.narrative,
  });

  AnamnesisAdult copyWith({
    EducationLevel? educationLevel,
    String? currentOccupation,
    String? vocalDemandsAtWork,
    LivingArrangement? livingArrangement,
    String? socialSupport,
    String? neurologicalHistory,
    String? strokeOrTbiHistory,
    String? cognitiveComplaints,
    String? voiceHistory,
    String? swallowingHistory,
    String? hearingHistory,
    String? smokingHabits,
    String? alcoholHabits,
    String? hydrationHabits,
    String? sleepPatterns,
    String? previousSurgeries,
    String? occupationalExposures,
    String? narrative,
  }) {
    return AnamnesisAdult(
      educationLevel: educationLevel ?? this.educationLevel,
      currentOccupation: currentOccupation ?? this.currentOccupation,
      vocalDemandsAtWork: vocalDemandsAtWork ?? this.vocalDemandsAtWork,
      livingArrangement: livingArrangement ?? this.livingArrangement,
      socialSupport: socialSupport ?? this.socialSupport,
      neurologicalHistory: neurologicalHistory ?? this.neurologicalHistory,
      strokeOrTbiHistory: strokeOrTbiHistory ?? this.strokeOrTbiHistory,
      cognitiveComplaints: cognitiveComplaints ?? this.cognitiveComplaints,
      voiceHistory: voiceHistory ?? this.voiceHistory,
      swallowingHistory: swallowingHistory ?? this.swallowingHistory,
      hearingHistory: hearingHistory ?? this.hearingHistory,
      smokingHabits: smokingHabits ?? this.smokingHabits,
      alcoholHabits: alcoholHabits ?? this.alcoholHabits,
      hydrationHabits: hydrationHabits ?? this.hydrationHabits,
      sleepPatterns: sleepPatterns ?? this.sleepPatterns,
      previousSurgeries: previousSurgeries ?? this.previousSurgeries,
      occupationalExposures:
          occupationalExposures ?? this.occupationalExposures,
      narrative: narrative ?? this.narrative,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'educationLevel': educationLevel != null
          ? AnamnesisEnumsMapper.educationCode(educationLevel!)
          : null,
      'currentOccupation': currentOccupation,
      'vocalDemandsAtWork': vocalDemandsAtWork,
      'livingArrangement': livingArrangement != null
          ? AnamnesisEnumsMapper.livingCode(livingArrangement!)
          : null,
      'socialSupport': socialSupport,
      'neurologicalHistory': neurologicalHistory,
      'strokeOrTbiHistory': strokeOrTbiHistory,
      'cognitiveComplaints': cognitiveComplaints,
      'voiceHistory': voiceHistory,
      'swallowingHistory': swallowingHistory,
      'hearingHistory': hearingHistory,
      'smokingHabits': smokingHabits,
      'alcoholHabits': alcoholHabits,
      'hydrationHabits': hydrationHabits,
      'sleepPatterns': sleepPatterns,
      'previousSurgeries': previousSurgeries,
      'occupationalExposures': occupationalExposures,
      'narrative': narrative,
    };
  }

  factory AnamnesisAdult.fromMap(Map<String, dynamic> map) {
    return AnamnesisAdult(
      educationLevel: AnamnesisEnumsMapper.educationFromCode(
        map['educationLevel'] as String?,
      ),
      currentOccupation: map['currentOccupation'] as String?,
      vocalDemandsAtWork: map['vocalDemandsAtWork'] as String?,
      livingArrangement: AnamnesisEnumsMapper.livingFromCode(
        map['livingArrangement'] as String?,
      ),
      socialSupport: map['socialSupport'] as String?,
      neurologicalHistory: map['neurologicalHistory'] as String?,
      strokeOrTbiHistory: map['strokeOrTbiHistory'] as String?,
      cognitiveComplaints: map['cognitiveComplaints'] as String?,
      voiceHistory: map['voiceHistory'] as String?,
      swallowingHistory: map['swallowingHistory'] as String?,
      hearingHistory: map['hearingHistory'] as String?,
      smokingHabits: map['smokingHabits'] as String?,
      alcoholHabits: map['alcoholHabits'] as String?,
      hydrationHabits: map['hydrationHabits'] as String?,
      sleepPatterns: map['sleepPatterns'] as String?,
      previousSurgeries: map['previousSurgeries'] as String?,
      occupationalExposures: map['occupationalExposures'] as String?,
      narrative: map['narrative'] as String?,
    );
  }
}
