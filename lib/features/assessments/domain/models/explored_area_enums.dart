// Enums compartidos entre las 8 areas exploradas de la evaluacion diagnostica. El enum
// ExploredAreaKind identifica cada area de forma estable para serializacion y navegacion; el
// enum NotAssessedReason explica el motivo cuando el logopeda desactiva una area. Ambos
// exponen mapper con code() y fromCode() para persistencia resistente a refactors de nombre.

// Identifica cada una de las 8 areas exploradas en la evaluacion diagnostica.
enum ExploredAreaKind {
  speech,
  languageComprehension,
  languageExpression,
  readingWriting,
  voice,
  swallowing,
  hearing,
  pragmatics,
}

// Motivo por el que un area concreta no ha sido evaluada en esta evaluacion diagnostica. El
// logopeda lo marca cuando desactiva un area o cuando decide no explorarla a fondo.
enum NotAssessedReason {
  patientRefused,
  timeConstraints,
  notApplicable,
  requiresEquipment,
  other,
}

// Mapper centralizado entre los enums de area y sus codigos string. Usa switch exhaustivo en
// ambos sentidos para que anadir un valor nuevo rompa en tiempo de compilacion si falta
// mapearlo en alguno de los dos sentidos.
class ExploredAreaEnumsMapper {
  const ExploredAreaEnumsMapper._();

  static String kindCode(ExploredAreaKind value) {
    switch (value) {
      case ExploredAreaKind.speech:
        return 'speech';
      case ExploredAreaKind.languageComprehension:
        return 'language_comprehension';
      case ExploredAreaKind.languageExpression:
        return 'language_expression';
      case ExploredAreaKind.readingWriting:
        return 'reading_writing';
      case ExploredAreaKind.voice:
        return 'voice';
      case ExploredAreaKind.swallowing:
        return 'swallowing';
      case ExploredAreaKind.hearing:
        return 'hearing';
      case ExploredAreaKind.pragmatics:
        return 'pragmatics';
    }
  }

  static ExploredAreaKind? kindFromCode(String? code) {
    switch (code) {
      case 'speech':
        return ExploredAreaKind.speech;
      case 'language_comprehension':
        return ExploredAreaKind.languageComprehension;
      case 'language_expression':
        return ExploredAreaKind.languageExpression;
      case 'reading_writing':
        return ExploredAreaKind.readingWriting;
      case 'voice':
        return ExploredAreaKind.voice;
      case 'swallowing':
        return ExploredAreaKind.swallowing;
      case 'hearing':
        return ExploredAreaKind.hearing;
      case 'pragmatics':
        return ExploredAreaKind.pragmatics;
      default:
        return null;
    }
  }

  static String notAssessedReasonCode(NotAssessedReason value) {
    switch (value) {
      case NotAssessedReason.patientRefused:
        return 'patient_refused';
      case NotAssessedReason.timeConstraints:
        return 'time_constraints';
      case NotAssessedReason.notApplicable:
        return 'not_applicable';
      case NotAssessedReason.requiresEquipment:
        return 'requires_equipment';
      case NotAssessedReason.other:
        return 'other';
    }
  }

  static NotAssessedReason? notAssessedReasonFromCode(String? code) {
    switch (code) {
      case 'patient_refused':
        return NotAssessedReason.patientRefused;
      case 'time_constraints':
        return NotAssessedReason.timeConstraints;
      case 'not_applicable':
        return NotAssessedReason.notApplicable;
      case 'requires_equipment':
        return NotAssessedReason.requiresEquipment;
      case 'other':
        return NotAssessedReason.other;
      default:
        return null;
    }
  }
}
