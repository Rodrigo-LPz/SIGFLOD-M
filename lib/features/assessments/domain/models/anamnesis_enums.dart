// Enums cerrados de los campos estructurados de la anamnesis. Cada uno expone un mapper con
// code() y fromCode() para persistir en Firestore de forma estable, de modo que un refactor
// futuro del nombre del valor Dart no rompa los documentos ya guardados. El codigo es un
// string snake_case descriptivo, independiente del nombre del enum.

// Tipo de parto del paciente, dentro del bloque infantil de anamnesis.
enum BirthDeliveryType { vaginal, cesarean, instrumental, unknown }

// Nivel educativo alcanzado (bloque adulto) o escolarizacion actual (bloque infantil cuando
// aplique). Ordenados de menor a mayor nivel para poder compararse si hace falta.
enum EducationLevel {
  none,
  primary,
  secondary,
  highSchool,
  vocational,
  bachelor,
  master,
  doctorate,
  unknown,
}

// Situacion de convivencia habitual del paciente, relevante para el apoyo social que reciba.
enum LivingArrangement {
  withParents,
  withPartner,
  withPartnerAndChildren,
  withChildren,
  alone,
  residence,
  other,
  unknown,
}

// Lateralidad manual del paciente, dato relevante en patologias neurologicas.
enum Laterality { rightHanded, leftHanded, ambidextrous, unknown }

// Lengua materna predominante del paciente, para marcar entorno linguistico de referencia.
enum MotherTongue {
  spanish,
  english,
  catalan,
  galician,
  basque,
  other,
  unknown,
}

// Mapper centralizado entre valores de enum y codigos string. Se usa un switch en ambos
// sentidos para que anadir un valor nuevo rompa en tiempo de compilacion si falta mapearlo.
class AnamnesisEnumsMapper {
  const AnamnesisEnumsMapper._();

  static String deliveryCode(BirthDeliveryType value) {
    switch (value) {
      case BirthDeliveryType.vaginal:
        return 'vaginal';
      case BirthDeliveryType.cesarean:
        return 'cesarean';
      case BirthDeliveryType.instrumental:
        return 'instrumental';
      case BirthDeliveryType.unknown:
        return 'unknown';
    }
  }

  static BirthDeliveryType? deliveryFromCode(String? code) {
    switch (code) {
      case 'vaginal':
        return BirthDeliveryType.vaginal;
      case 'cesarean':
        return BirthDeliveryType.cesarean;
      case 'instrumental':
        return BirthDeliveryType.instrumental;
      case 'unknown':
        return BirthDeliveryType.unknown;
      default:
        return null;
    }
  }

  static String educationCode(EducationLevel value) {
    switch (value) {
      case EducationLevel.none:
        return 'none';
      case EducationLevel.primary:
        return 'primary';
      case EducationLevel.secondary:
        return 'secondary';
      case EducationLevel.highSchool:
        return 'high_school';
      case EducationLevel.vocational:
        return 'vocational';
      case EducationLevel.bachelor:
        return 'bachelor';
      case EducationLevel.master:
        return 'master';
      case EducationLevel.doctorate:
        return 'doctorate';
      case EducationLevel.unknown:
        return 'unknown';
    }
  }

  static EducationLevel? educationFromCode(String? code) {
    switch (code) {
      case 'none':
        return EducationLevel.none;
      case 'primary':
        return EducationLevel.primary;
      case 'secondary':
        return EducationLevel.secondary;
      case 'high_school':
        return EducationLevel.highSchool;
      case 'vocational':
        return EducationLevel.vocational;
      case 'bachelor':
        return EducationLevel.bachelor;
      case 'master':
        return EducationLevel.master;
      case 'doctorate':
        return EducationLevel.doctorate;
      case 'unknown':
        return EducationLevel.unknown;
      default:
        return null;
    }
  }

  static String livingCode(LivingArrangement value) {
    switch (value) {
      case LivingArrangement.withParents:
        return 'with_parents';
      case LivingArrangement.withPartner:
        return 'with_partner';
      case LivingArrangement.withPartnerAndChildren:
        return 'with_partner_and_children';
      case LivingArrangement.withChildren:
        return 'with_children';
      case LivingArrangement.alone:
        return 'alone';
      case LivingArrangement.residence:
        return 'residence';
      case LivingArrangement.other:
        return 'other';
      case LivingArrangement.unknown:
        return 'unknown';
    }
  }

  static LivingArrangement? livingFromCode(String? code) {
    switch (code) {
      case 'with_parents':
        return LivingArrangement.withParents;
      case 'with_partner':
        return LivingArrangement.withPartner;
      case 'with_partner_and_children':
        return LivingArrangement.withPartnerAndChildren;
      case 'with_children':
        return LivingArrangement.withChildren;
      case 'alone':
        return LivingArrangement.alone;
      case 'residence':
        return LivingArrangement.residence;
      case 'other':
        return LivingArrangement.other;
      case 'unknown':
        return LivingArrangement.unknown;
      default:
        return null;
    }
  }

  static String lateralityCode(Laterality value) {
    switch (value) {
      case Laterality.rightHanded:
        return 'right_handed';
      case Laterality.leftHanded:
        return 'left_handed';
      case Laterality.ambidextrous:
        return 'ambidextrous';
      case Laterality.unknown:
        return 'unknown';
    }
  }

  static Laterality? lateralityFromCode(String? code) {
    switch (code) {
      case 'right_handed':
        return Laterality.rightHanded;
      case 'left_handed':
        return Laterality.leftHanded;
      case 'ambidextrous':
        return Laterality.ambidextrous;
      case 'unknown':
        return Laterality.unknown;
      default:
        return null;
    }
  }

  static String motherTongueCode(MotherTongue value) {
    switch (value) {
      case MotherTongue.spanish:
        return 'spanish';
      case MotherTongue.english:
        return 'english';
      case MotherTongue.catalan:
        return 'catalan';
      case MotherTongue.galician:
        return 'galician';
      case MotherTongue.basque:
        return 'basque';
      case MotherTongue.other:
        return 'other';
      case MotherTongue.unknown:
        return 'unknown';
    }
  }

  static MotherTongue? motherTongueFromCode(String? code) {
    switch (code) {
      case 'spanish':
        return MotherTongue.spanish;
      case 'english':
        return MotherTongue.english;
      case 'catalan':
        return MotherTongue.catalan;
      case 'galician':
        return MotherTongue.galician;
      case 'basque':
        return MotherTongue.basque;
      case 'other':
        return MotherTongue.other;
      case 'unknown':
        return MotherTongue.unknown;
      default:
        return null;
    }
  }
}
