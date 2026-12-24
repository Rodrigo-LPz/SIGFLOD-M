import 'assessment_enums.dart';
import 'explored_area_base.dart';
import 'explored_area_enums.dart';

// Area explorada: habla. Centrada en articulacion fonetica, fluidez verbal e inteligibilidad
// del lenguaje oral. Reune hallazgos estructurados tipicos como fonemas alterados, procesos
// fonologicos, tipos de disfluencia y una estimacion de inteligibilidad porcentual.
class SpeechArea extends ExploredAreaBase {
  final List<String> impairedPhonemes;
  final List<String> phonologicalProcesses;
  final List<String> disfluencyTypes;
  final int? intelligibilityPercent;

  const SpeechArea({
    super.enabled,
    super.notAssessedReason,
    super.notAssessedDetails,
    super.narrative,
    super.severity,
    super.requiresSpecializedFollowUp,
    super.followUpNotes,
    super.evidenceAttachmentIds,
    this.impairedPhonemes = const [],
    this.phonologicalProcesses = const [],
    this.disfluencyTypes = const [],
    this.intelligibilityPercent,
  });

  SpeechArea copyWith({
    bool? enabled,
    NotAssessedReason? notAssessedReason,
    String? notAssessedDetails,
    String? narrative,
    AssessmentSeverity? severity,
    bool? requiresSpecializedFollowUp,
    String? followUpNotes,
    List<String>? evidenceAttachmentIds,
    List<String>? impairedPhonemes,
    List<String>? phonologicalProcesses,
    List<String>? disfluencyTypes,
    int? intelligibilityPercent,
  }) {
    return SpeechArea(
      enabled: enabled ?? this.enabled,
      notAssessedReason: notAssessedReason ?? this.notAssessedReason,
      notAssessedDetails: notAssessedDetails ?? this.notAssessedDetails,
      narrative: narrative ?? this.narrative,
      severity: severity ?? this.severity,
      requiresSpecializedFollowUp:
          requiresSpecializedFollowUp ?? this.requiresSpecializedFollowUp,
      followUpNotes: followUpNotes ?? this.followUpNotes,
      evidenceAttachmentIds:
          evidenceAttachmentIds ?? this.evidenceAttachmentIds,
      impairedPhonemes: impairedPhonemes ?? this.impairedPhonemes,
      phonologicalProcesses:
          phonologicalProcesses ?? this.phonologicalProcesses,
      disfluencyTypes: disfluencyTypes ?? this.disfluencyTypes,
      intelligibilityPercent:
          intelligibilityPercent ?? this.intelligibilityPercent,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      ...baseToMap(),
      'impairedPhonemes': impairedPhonemes,
      'phonologicalProcesses': phonologicalProcesses,
      'disfluencyTypes': disfluencyTypes,
      'intelligibilityPercent': intelligibilityPercent,
    };
  }

  factory SpeechArea.fromMap(Map<String, dynamic> map) {
    return SpeechArea(
      enabled: ExploredAreaBaseParser.enabled(map),
      notAssessedReason: ExploredAreaBaseParser.notAssessedReason(map),
      notAssessedDetails: ExploredAreaBaseParser.notAssessedDetails(map),
      narrative: ExploredAreaBaseParser.narrative(map),
      severity: ExploredAreaBaseParser.severity(map),
      requiresSpecializedFollowUp:
          ExploredAreaBaseParser.requiresSpecializedFollowUp(map),
      followUpNotes: ExploredAreaBaseParser.followUpNotes(map),
      evidenceAttachmentIds: ExploredAreaBaseParser.evidenceAttachmentIds(map),
      impairedPhonemes:
          (map['impairedPhonemes'] as List?)?.cast<String>() ?? const [],
      phonologicalProcesses:
          (map['phonologicalProcesses'] as List?)?.cast<String>() ?? const [],
      disfluencyTypes:
          (map['disfluencyTypes'] as List?)?.cast<String>() ?? const [],
      intelligibilityPercent: map['intelligibilityPercent'] as int?,
    );
  }
}

// Area explorada: lenguaje comprensivo. Evalua la comprension auditiva del paciente, desde
// palabras aisladas hasta ordenes complejas y discurso.
class LanguageComprehensionArea extends ExploredAreaBase {
  final String? vocabularyComprehension;
  final String? simpleInstructionComprehension;
  final String? complexInstructionComprehension;
  final String? discourseComprehension;

  const LanguageComprehensionArea({
    super.enabled,
    super.notAssessedReason,
    super.notAssessedDetails,
    super.narrative,
    super.severity,
    super.requiresSpecializedFollowUp,
    super.followUpNotes,
    super.evidenceAttachmentIds,
    this.vocabularyComprehension,
    this.simpleInstructionComprehension,
    this.complexInstructionComprehension,
    this.discourseComprehension,
  });

  LanguageComprehensionArea copyWith({
    bool? enabled,
    NotAssessedReason? notAssessedReason,
    String? notAssessedDetails,
    String? narrative,
    AssessmentSeverity? severity,
    bool? requiresSpecializedFollowUp,
    String? followUpNotes,
    List<String>? evidenceAttachmentIds,
    String? vocabularyComprehension,
    String? simpleInstructionComprehension,
    String? complexInstructionComprehension,
    String? discourseComprehension,
  }) {
    return LanguageComprehensionArea(
      enabled: enabled ?? this.enabled,
      notAssessedReason: notAssessedReason ?? this.notAssessedReason,
      notAssessedDetails: notAssessedDetails ?? this.notAssessedDetails,
      narrative: narrative ?? this.narrative,
      severity: severity ?? this.severity,
      requiresSpecializedFollowUp:
          requiresSpecializedFollowUp ?? this.requiresSpecializedFollowUp,
      followUpNotes: followUpNotes ?? this.followUpNotes,
      evidenceAttachmentIds:
          evidenceAttachmentIds ?? this.evidenceAttachmentIds,
      vocabularyComprehension:
          vocabularyComprehension ?? this.vocabularyComprehension,
      simpleInstructionComprehension:
          simpleInstructionComprehension ?? this.simpleInstructionComprehension,
      complexInstructionComprehension:
          complexInstructionComprehension ??
          this.complexInstructionComprehension,
      discourseComprehension:
          discourseComprehension ?? this.discourseComprehension,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      ...baseToMap(),
      'vocabularyComprehension': vocabularyComprehension,
      'simpleInstructionComprehension': simpleInstructionComprehension,
      'complexInstructionComprehension': complexInstructionComprehension,
      'discourseComprehension': discourseComprehension,
    };
  }

  factory LanguageComprehensionArea.fromMap(Map<String, dynamic> map) {
    return LanguageComprehensionArea(
      enabled: ExploredAreaBaseParser.enabled(map),
      notAssessedReason: ExploredAreaBaseParser.notAssessedReason(map),
      notAssessedDetails: ExploredAreaBaseParser.notAssessedDetails(map),
      narrative: ExploredAreaBaseParser.narrative(map),
      severity: ExploredAreaBaseParser.severity(map),
      requiresSpecializedFollowUp:
          ExploredAreaBaseParser.requiresSpecializedFollowUp(map),
      followUpNotes: ExploredAreaBaseParser.followUpNotes(map),
      evidenceAttachmentIds: ExploredAreaBaseParser.evidenceAttachmentIds(map),
      vocabularyComprehension: map['vocabularyComprehension'] as String?,
      simpleInstructionComprehension:
          map['simpleInstructionComprehension'] as String?,
      complexInstructionComprehension:
          map['complexInstructionComprehension'] as String?,
      discourseComprehension: map['discourseComprehension'] as String?,
    );
  }
}

// Area explorada: lenguaje expresivo. Evalua la produccion verbal del paciente, desde
// vocabulario y morfosintaxis hasta construccion de frases y discurso narrativo.
class LanguageExpressionArea extends ExploredAreaBase {
  final String? expressiveVocabulary;
  final String? morphosyntax;
  final String? sentenceConstruction;
  final String? narrativeDiscourse;
  final String? wordRetrievalDifficulties;

  const LanguageExpressionArea({
    super.enabled,
    super.notAssessedReason,
    super.notAssessedDetails,
    super.narrative,
    super.severity,
    super.requiresSpecializedFollowUp,
    super.followUpNotes,
    super.evidenceAttachmentIds,
    this.expressiveVocabulary,
    this.morphosyntax,
    this.sentenceConstruction,
    this.narrativeDiscourse,
    this.wordRetrievalDifficulties,
  });

  LanguageExpressionArea copyWith({
    bool? enabled,
    NotAssessedReason? notAssessedReason,
    String? notAssessedDetails,
    String? narrative,
    AssessmentSeverity? severity,
    bool? requiresSpecializedFollowUp,
    String? followUpNotes,
    List<String>? evidenceAttachmentIds,
    String? expressiveVocabulary,
    String? morphosyntax,
    String? sentenceConstruction,
    String? narrativeDiscourse,
    String? wordRetrievalDifficulties,
  }) {
    return LanguageExpressionArea(
      enabled: enabled ?? this.enabled,
      notAssessedReason: notAssessedReason ?? this.notAssessedReason,
      notAssessedDetails: notAssessedDetails ?? this.notAssessedDetails,
      narrative: narrative ?? this.narrative,
      severity: severity ?? this.severity,
      requiresSpecializedFollowUp:
          requiresSpecializedFollowUp ?? this.requiresSpecializedFollowUp,
      followUpNotes: followUpNotes ?? this.followUpNotes,
      evidenceAttachmentIds:
          evidenceAttachmentIds ?? this.evidenceAttachmentIds,
      expressiveVocabulary: expressiveVocabulary ?? this.expressiveVocabulary,
      morphosyntax: morphosyntax ?? this.morphosyntax,
      sentenceConstruction: sentenceConstruction ?? this.sentenceConstruction,
      narrativeDiscourse: narrativeDiscourse ?? this.narrativeDiscourse,
      wordRetrievalDifficulties:
          wordRetrievalDifficulties ?? this.wordRetrievalDifficulties,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      ...baseToMap(),
      'expressiveVocabulary': expressiveVocabulary,
      'morphosyntax': morphosyntax,
      'sentenceConstruction': sentenceConstruction,
      'narrativeDiscourse': narrativeDiscourse,
      'wordRetrievalDifficulties': wordRetrievalDifficulties,
    };
  }

  factory LanguageExpressionArea.fromMap(Map<String, dynamic> map) {
    return LanguageExpressionArea(
      enabled: ExploredAreaBaseParser.enabled(map),
      notAssessedReason: ExploredAreaBaseParser.notAssessedReason(map),
      notAssessedDetails: ExploredAreaBaseParser.notAssessedDetails(map),
      narrative: ExploredAreaBaseParser.narrative(map),
      severity: ExploredAreaBaseParser.severity(map),
      requiresSpecializedFollowUp:
          ExploredAreaBaseParser.requiresSpecializedFollowUp(map),
      followUpNotes: ExploredAreaBaseParser.followUpNotes(map),
      evidenceAttachmentIds: ExploredAreaBaseParser.evidenceAttachmentIds(map),
      expressiveVocabulary: map['expressiveVocabulary'] as String?,
      morphosyntax: map['morphosyntax'] as String?,
      sentenceConstruction: map['sentenceConstruction'] as String?,
      narrativeDiscourse: map['narrativeDiscourse'] as String?,
      wordRetrievalDifficulties: map['wordRetrievalDifficulties'] as String?,
    );
  }
}

// Area explorada: lectoescritura. Evalua lectura decodificadora y comprensiva, escritura
// espontanea y al dictado, y disortografias o disgrafias detectadas.
class ReadingWritingArea extends ExploredAreaBase {
  final String? decodingSkills;
  final String? readingComprehension;
  final String? spontaneousWriting;
  final String? dictationWriting;
  final String? detectedDifficulties;

  const ReadingWritingArea({
    super.enabled,
    super.notAssessedReason,
    super.notAssessedDetails,
    super.narrative,
    super.severity,
    super.requiresSpecializedFollowUp,
    super.followUpNotes,
    super.evidenceAttachmentIds,
    this.decodingSkills,
    this.readingComprehension,
    this.spontaneousWriting,
    this.dictationWriting,
    this.detectedDifficulties,
  });

  ReadingWritingArea copyWith({
    bool? enabled,
    NotAssessedReason? notAssessedReason,
    String? notAssessedDetails,
    String? narrative,
    AssessmentSeverity? severity,
    bool? requiresSpecializedFollowUp,
    String? followUpNotes,
    List<String>? evidenceAttachmentIds,
    String? decodingSkills,
    String? readingComprehension,
    String? spontaneousWriting,
    String? dictationWriting,
    String? detectedDifficulties,
  }) {
    return ReadingWritingArea(
      enabled: enabled ?? this.enabled,
      notAssessedReason: notAssessedReason ?? this.notAssessedReason,
      notAssessedDetails: notAssessedDetails ?? this.notAssessedDetails,
      narrative: narrative ?? this.narrative,
      severity: severity ?? this.severity,
      requiresSpecializedFollowUp:
          requiresSpecializedFollowUp ?? this.requiresSpecializedFollowUp,
      followUpNotes: followUpNotes ?? this.followUpNotes,
      evidenceAttachmentIds:
          evidenceAttachmentIds ?? this.evidenceAttachmentIds,
      decodingSkills: decodingSkills ?? this.decodingSkills,
      readingComprehension: readingComprehension ?? this.readingComprehension,
      spontaneousWriting: spontaneousWriting ?? this.spontaneousWriting,
      dictationWriting: dictationWriting ?? this.dictationWriting,
      detectedDifficulties: detectedDifficulties ?? this.detectedDifficulties,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      ...baseToMap(),
      'decodingSkills': decodingSkills,
      'readingComprehension': readingComprehension,
      'spontaneousWriting': spontaneousWriting,
      'dictationWriting': dictationWriting,
      'detectedDifficulties': detectedDifficulties,
    };
  }

  factory ReadingWritingArea.fromMap(Map<String, dynamic> map) {
    return ReadingWritingArea(
      enabled: ExploredAreaBaseParser.enabled(map),
      notAssessedReason: ExploredAreaBaseParser.notAssessedReason(map),
      notAssessedDetails: ExploredAreaBaseParser.notAssessedDetails(map),
      narrative: ExploredAreaBaseParser.narrative(map),
      severity: ExploredAreaBaseParser.severity(map),
      requiresSpecializedFollowUp:
          ExploredAreaBaseParser.requiresSpecializedFollowUp(map),
      followUpNotes: ExploredAreaBaseParser.followUpNotes(map),
      evidenceAttachmentIds: ExploredAreaBaseParser.evidenceAttachmentIds(map),
      decodingSkills: map['decodingSkills'] as String?,
      readingComprehension: map['readingComprehension'] as String?,
      spontaneousWriting: map['spontaneousWriting'] as String?,
      dictationWriting: map['dictationWriting'] as String?,
      detectedDifficulties: map['detectedDifficulties'] as String?,
    );
  }
}

// Area explorada: voz. Evalua parametros de voz, patrones respiratorios y habitos de higiene
// vocal relevantes para patologias vocales.
class VoiceArea extends ExploredAreaBase {
  final String? vocalQuality;
  final String? pitch;
  final String? loudness;
  final String? resonance;
  final String? breathingPattern;
  final String? vocalHygieneHabits;

  const VoiceArea({
    super.enabled,
    super.notAssessedReason,
    super.notAssessedDetails,
    super.narrative,
    super.severity,
    super.requiresSpecializedFollowUp,
    super.followUpNotes,
    super.evidenceAttachmentIds,
    this.vocalQuality,
    this.pitch,
    this.loudness,
    this.resonance,
    this.breathingPattern,
    this.vocalHygieneHabits,
  });

  VoiceArea copyWith({
    bool? enabled,
    NotAssessedReason? notAssessedReason,
    String? notAssessedDetails,
    String? narrative,
    AssessmentSeverity? severity,
    bool? requiresSpecializedFollowUp,
    String? followUpNotes,
    List<String>? evidenceAttachmentIds,
    String? vocalQuality,
    String? pitch,
    String? loudness,
    String? resonance,
    String? breathingPattern,
    String? vocalHygieneHabits,
  }) {
    return VoiceArea(
      enabled: enabled ?? this.enabled,
      notAssessedReason: notAssessedReason ?? this.notAssessedReason,
      notAssessedDetails: notAssessedDetails ?? this.notAssessedDetails,
      narrative: narrative ?? this.narrative,
      severity: severity ?? this.severity,
      requiresSpecializedFollowUp:
          requiresSpecializedFollowUp ?? this.requiresSpecializedFollowUp,
      followUpNotes: followUpNotes ?? this.followUpNotes,
      evidenceAttachmentIds:
          evidenceAttachmentIds ?? this.evidenceAttachmentIds,
      vocalQuality: vocalQuality ?? this.vocalQuality,
      pitch: pitch ?? this.pitch,
      loudness: loudness ?? this.loudness,
      resonance: resonance ?? this.resonance,
      breathingPattern: breathingPattern ?? this.breathingPattern,
      vocalHygieneHabits: vocalHygieneHabits ?? this.vocalHygieneHabits,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      ...baseToMap(),
      'vocalQuality': vocalQuality,
      'pitch': pitch,
      'loudness': loudness,
      'resonance': resonance,
      'breathingPattern': breathingPattern,
      'vocalHygieneHabits': vocalHygieneHabits,
    };
  }

  factory VoiceArea.fromMap(Map<String, dynamic> map) {
    return VoiceArea(
      enabled: ExploredAreaBaseParser.enabled(map),
      notAssessedReason: ExploredAreaBaseParser.notAssessedReason(map),
      notAssessedDetails: ExploredAreaBaseParser.notAssessedDetails(map),
      narrative: ExploredAreaBaseParser.narrative(map),
      severity: ExploredAreaBaseParser.severity(map),
      requiresSpecializedFollowUp:
          ExploredAreaBaseParser.requiresSpecializedFollowUp(map),
      followUpNotes: ExploredAreaBaseParser.followUpNotes(map),
      evidenceAttachmentIds: ExploredAreaBaseParser.evidenceAttachmentIds(map),
      vocalQuality: map['vocalQuality'] as String?,
      pitch: map['pitch'] as String?,
      loudness: map['loudness'] as String?,
      resonance: map['resonance'] as String?,
      breathingPattern: map['breathingPattern'] as String?,
      vocalHygieneHabits: map['vocalHygieneHabits'] as String?,
    );
  }
}

// Area explorada: deglucion. Evalua fases oral, faringea y esofagica, signos de aspiracion y
// consistencias en las que se detectan problemas, orientada a trastornos de la deglucion.
class SwallowingArea extends ExploredAreaBase {
  final String? oralPhase;
  final String? pharyngealPhase;
  final String? esophagealPhase;
  final String? aspirationSigns;
  final List<String> problematicConsistencies;

  const SwallowingArea({
    super.enabled,
    super.notAssessedReason,
    super.notAssessedDetails,
    super.narrative,
    super.severity,
    super.requiresSpecializedFollowUp,
    super.followUpNotes,
    super.evidenceAttachmentIds,
    this.oralPhase,
    this.pharyngealPhase,
    this.esophagealPhase,
    this.aspirationSigns,
    this.problematicConsistencies = const [],
  });

  SwallowingArea copyWith({
    bool? enabled,
    NotAssessedReason? notAssessedReason,
    String? notAssessedDetails,
    String? narrative,
    AssessmentSeverity? severity,
    bool? requiresSpecializedFollowUp,
    String? followUpNotes,
    List<String>? evidenceAttachmentIds,
    String? oralPhase,
    String? pharyngealPhase,
    String? esophagealPhase,
    String? aspirationSigns,
    List<String>? problematicConsistencies,
  }) {
    return SwallowingArea(
      enabled: enabled ?? this.enabled,
      notAssessedReason: notAssessedReason ?? this.notAssessedReason,
      notAssessedDetails: notAssessedDetails ?? this.notAssessedDetails,
      narrative: narrative ?? this.narrative,
      severity: severity ?? this.severity,
      requiresSpecializedFollowUp:
          requiresSpecializedFollowUp ?? this.requiresSpecializedFollowUp,
      followUpNotes: followUpNotes ?? this.followUpNotes,
      evidenceAttachmentIds:
          evidenceAttachmentIds ?? this.evidenceAttachmentIds,
      oralPhase: oralPhase ?? this.oralPhase,
      pharyngealPhase: pharyngealPhase ?? this.pharyngealPhase,
      esophagealPhase: esophagealPhase ?? this.esophagealPhase,
      aspirationSigns: aspirationSigns ?? this.aspirationSigns,
      problematicConsistencies:
          problematicConsistencies ?? this.problematicConsistencies,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      ...baseToMap(),
      'oralPhase': oralPhase,
      'pharyngealPhase': pharyngealPhase,
      'esophagealPhase': esophagealPhase,
      'aspirationSigns': aspirationSigns,
      'problematicConsistencies': problematicConsistencies,
    };
  }

  factory SwallowingArea.fromMap(Map<String, dynamic> map) {
    return SwallowingArea(
      enabled: ExploredAreaBaseParser.enabled(map),
      notAssessedReason: ExploredAreaBaseParser.notAssessedReason(map),
      notAssessedDetails: ExploredAreaBaseParser.notAssessedDetails(map),
      narrative: ExploredAreaBaseParser.narrative(map),
      severity: ExploredAreaBaseParser.severity(map),
      requiresSpecializedFollowUp:
          ExploredAreaBaseParser.requiresSpecializedFollowUp(map),
      followUpNotes: ExploredAreaBaseParser.followUpNotes(map),
      evidenceAttachmentIds: ExploredAreaBaseParser.evidenceAttachmentIds(map),
      oralPhase: map['oralPhase'] as String?,
      pharyngealPhase: map['pharyngealPhase'] as String?,
      esophagealPhase: map['esophagealPhase'] as String?,
      aspirationSigns: map['aspirationSigns'] as String?,
      problematicConsistencies:
          (map['problematicConsistencies'] as List?)?.cast<String>() ??
          const [],
    );
  }
}

// Area explorada: audicion. Captura screening auditivo basico realizado por el logopeda, uso
// de ayudas y antecedentes de audiometria o ORL aportados por el paciente.
class HearingArea extends ExploredAreaBase {
  final String? screeningResult;
  final String? hearingAidUse;
  final String? audiometryHistory;
  final String? otolaryngologyHistory;

  const HearingArea({
    super.enabled,
    super.notAssessedReason,
    super.notAssessedDetails,
    super.narrative,
    super.severity,
    super.requiresSpecializedFollowUp,
    super.followUpNotes,
    super.evidenceAttachmentIds,
    this.screeningResult,
    this.hearingAidUse,
    this.audiometryHistory,
    this.otolaryngologyHistory,
  });

  HearingArea copyWith({
    bool? enabled,
    NotAssessedReason? notAssessedReason,
    String? notAssessedDetails,
    String? narrative,
    AssessmentSeverity? severity,
    bool? requiresSpecializedFollowUp,
    String? followUpNotes,
    List<String>? evidenceAttachmentIds,
    String? screeningResult,
    String? hearingAidUse,
    String? audiometryHistory,
    String? otolaryngologyHistory,
  }) {
    return HearingArea(
      enabled: enabled ?? this.enabled,
      notAssessedReason: notAssessedReason ?? this.notAssessedReason,
      notAssessedDetails: notAssessedDetails ?? this.notAssessedDetails,
      narrative: narrative ?? this.narrative,
      severity: severity ?? this.severity,
      requiresSpecializedFollowUp:
          requiresSpecializedFollowUp ?? this.requiresSpecializedFollowUp,
      followUpNotes: followUpNotes ?? this.followUpNotes,
      evidenceAttachmentIds:
          evidenceAttachmentIds ?? this.evidenceAttachmentIds,
      screeningResult: screeningResult ?? this.screeningResult,
      hearingAidUse: hearingAidUse ?? this.hearingAidUse,
      audiometryHistory: audiometryHistory ?? this.audiometryHistory,
      otolaryngologyHistory:
          otolaryngologyHistory ?? this.otolaryngologyHistory,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      ...baseToMap(),
      'screeningResult': screeningResult,
      'hearingAidUse': hearingAidUse,
      'audiometryHistory': audiometryHistory,
      'otolaryngologyHistory': otolaryngologyHistory,
    };
  }

  factory HearingArea.fromMap(Map<String, dynamic> map) {
    return HearingArea(
      enabled: ExploredAreaBaseParser.enabled(map),
      notAssessedReason: ExploredAreaBaseParser.notAssessedReason(map),
      notAssessedDetails: ExploredAreaBaseParser.notAssessedDetails(map),
      narrative: ExploredAreaBaseParser.narrative(map),
      severity: ExploredAreaBaseParser.severity(map),
      requiresSpecializedFollowUp:
          ExploredAreaBaseParser.requiresSpecializedFollowUp(map),
      followUpNotes: ExploredAreaBaseParser.followUpNotes(map),
      evidenceAttachmentIds: ExploredAreaBaseParser.evidenceAttachmentIds(map),
      screeningResult: map['screeningResult'] as String?,
      hearingAidUse: map['hearingAidUse'] as String?,
      audiometryHistory: map['audiometryHistory'] as String?,
      otolaryngologyHistory: map['otolaryngologyHistory'] as String?,
    );
  }
}

// Area explorada: pragmatica. Evalua uso social del lenguaje: turnos, contacto ocular,
// comprension no literal (ironia, metafora), adecuacion al contexto.
class PragmaticsArea extends ExploredAreaBase {
  final String? turnTaking;
  final String? eyeContact;
  final String? topicMaintenance;
  final String? nonLiteralLanguage;
  final String? contextAdjustment;

  const PragmaticsArea({
    super.enabled,
    super.notAssessedReason,
    super.notAssessedDetails,
    super.narrative,
    super.severity,
    super.requiresSpecializedFollowUp,
    super.followUpNotes,
    super.evidenceAttachmentIds,
    this.turnTaking,
    this.eyeContact,
    this.topicMaintenance,
    this.nonLiteralLanguage,
    this.contextAdjustment,
  });

  PragmaticsArea copyWith({
    bool? enabled,
    NotAssessedReason? notAssessedReason,
    String? notAssessedDetails,
    String? narrative,
    AssessmentSeverity? severity,
    bool? requiresSpecializedFollowUp,
    String? followUpNotes,
    List<String>? evidenceAttachmentIds,
    String? turnTaking,
    String? eyeContact,
    String? topicMaintenance,
    String? nonLiteralLanguage,
    String? contextAdjustment,
  }) {
    return PragmaticsArea(
      enabled: enabled ?? this.enabled,
      notAssessedReason: notAssessedReason ?? this.notAssessedReason,
      notAssessedDetails: notAssessedDetails ?? this.notAssessedDetails,
      narrative: narrative ?? this.narrative,
      severity: severity ?? this.severity,
      requiresSpecializedFollowUp:
          requiresSpecializedFollowUp ?? this.requiresSpecializedFollowUp,
      followUpNotes: followUpNotes ?? this.followUpNotes,
      evidenceAttachmentIds:
          evidenceAttachmentIds ?? this.evidenceAttachmentIds,
      turnTaking: turnTaking ?? this.turnTaking,
      eyeContact: eyeContact ?? this.eyeContact,
      topicMaintenance: topicMaintenance ?? this.topicMaintenance,
      nonLiteralLanguage: nonLiteralLanguage ?? this.nonLiteralLanguage,
      contextAdjustment: contextAdjustment ?? this.contextAdjustment,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      ...baseToMap(),
      'turnTaking': turnTaking,
      'eyeContact': eyeContact,
      'topicMaintenance': topicMaintenance,
      'nonLiteralLanguage': nonLiteralLanguage,
      'contextAdjustment': contextAdjustment,
    };
  }

  factory PragmaticsArea.fromMap(Map<String, dynamic> map) {
    return PragmaticsArea(
      enabled: ExploredAreaBaseParser.enabled(map),
      notAssessedReason: ExploredAreaBaseParser.notAssessedReason(map),
      notAssessedDetails: ExploredAreaBaseParser.notAssessedDetails(map),
      narrative: ExploredAreaBaseParser.narrative(map),
      severity: ExploredAreaBaseParser.severity(map),
      requiresSpecializedFollowUp:
          ExploredAreaBaseParser.requiresSpecializedFollowUp(map),
      followUpNotes: ExploredAreaBaseParser.followUpNotes(map),
      evidenceAttachmentIds: ExploredAreaBaseParser.evidenceAttachmentIds(map),
      turnTaking: map['turnTaking'] as String?,
      eyeContact: map['eyeContact'] as String?,
      topicMaintenance: map['topicMaintenance'] as String?,
      nonLiteralLanguage: map['nonLiteralLanguage'] as String?,
      contextAdjustment: map['contextAdjustment'] as String?,
    );
  }
}
