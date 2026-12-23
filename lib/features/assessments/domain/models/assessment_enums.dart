// Representa el estado actual del ciclo de vida de una evaluacion diagnostica.
enum AssessmentStatus { draft, inProgress, closed, archived }

// Diferencia entre la evaluacion inicial de un paciente y sus reevaluaciones posteriores.
enum AssessmentType { initial, reassessment }

// Clasifica la severidad clinica a nivel global de la evaluacion y de cada area explorada.
enum AssessmentSeverity { normal, mild, moderate, severe, profound }

// Describe el contexto fisico o logistico en el que se ha realizado la evaluacion.
enum AssessmentContext { clinic, school, home, telehealth, other }

// Identifica el idioma en el que se han generado los informes PDF de la evaluacion.
enum ReportLanguage { es, en, both }

// Convierte el estado entre enum y la cadena estable que se persiste en Firestore.
class AssessmentStatusMapper {
  static String code(AssessmentStatus status) {
    switch (status) {
      case AssessmentStatus.draft:
        return 'draft';
      case AssessmentStatus.inProgress:
        return 'in_progress';
      case AssessmentStatus.closed:
        return 'closed';
      case AssessmentStatus.archived:
        return 'archived';
    }
  }

  static AssessmentStatus? fromCode(String? value) {
    switch (value) {
      case 'draft':
        return AssessmentStatus.draft;
      case 'in_progress':
        return AssessmentStatus.inProgress;
      case 'closed':
        return AssessmentStatus.closed;
      case 'archived':
        return AssessmentStatus.archived;
      default:
        return null;
    }
  }
}

// Convierte el tipo entre enum y la cadena estable que se persiste en Firestore.
class AssessmentTypeMapper {
  static String code(AssessmentType type) {
    switch (type) {
      case AssessmentType.initial:
        return 'initial';
      case AssessmentType.reassessment:
        return 'reassessment';
    }
  }

  static AssessmentType? fromCode(String? value) {
    switch (value) {
      case 'initial':
        return AssessmentType.initial;
      case 'reassessment':
        return AssessmentType.reassessment;
      default:
        return null;
    }
  }
}

// Convierte la severidad entre enum y la cadena estable que se persiste en Firestore.
class AssessmentSeverityMapper {
  static String code(AssessmentSeverity severity) {
    switch (severity) {
      case AssessmentSeverity.normal:
        return 'normal';
      case AssessmentSeverity.mild:
        return 'mild';
      case AssessmentSeverity.moderate:
        return 'moderate';
      case AssessmentSeverity.severe:
        return 'severe';
      case AssessmentSeverity.profound:
        return 'profound';
    }
  }

  static AssessmentSeverity? fromCode(String? value) {
    switch (value) {
      case 'normal':
        return AssessmentSeverity.normal;
      case 'mild':
        return AssessmentSeverity.mild;
      case 'moderate':
        return AssessmentSeverity.moderate;
      case 'severe':
        return AssessmentSeverity.severe;
      case 'profound':
        return AssessmentSeverity.profound;
      default:
        return null;
    }
  }
}

// Convierte el contexto entre enum y la cadena estable que se persiste en Firestore.
class AssessmentContextMapper {
  static String code(AssessmentContext context) {
    switch (context) {
      case AssessmentContext.clinic:
        return 'clinic';
      case AssessmentContext.school:
        return 'school';
      case AssessmentContext.home:
        return 'home';
      case AssessmentContext.telehealth:
        return 'telehealth';
      case AssessmentContext.other:
        return 'other';
    }
  }

  static AssessmentContext? fromCode(String? value) {
    switch (value) {
      case 'clinic':
        return AssessmentContext.clinic;
      case 'school':
        return AssessmentContext.school;
      case 'home':
        return AssessmentContext.home;
      case 'telehealth':
        return AssessmentContext.telehealth;
      case 'other':
        return AssessmentContext.other;
      default:
        return null;
    }
  }
}

// Convierte el idioma del informe entre enum y la cadena estable que se persiste en Firestore.
class ReportLanguageMapper {
  static String code(ReportLanguage language) {
    switch (language) {
      case ReportLanguage.es:
        return 'es';
      case ReportLanguage.en:
        return 'en';
      case ReportLanguage.both:
        return 'both';
    }
  }

  static ReportLanguage? fromCode(String? value) {
    switch (value) {
      case 'es':
        return ReportLanguage.es;
      case 'en':
        return ReportLanguage.en;
      case 'both':
        return ReportLanguage.both;
      default:
        return null;
    }
  }
}
