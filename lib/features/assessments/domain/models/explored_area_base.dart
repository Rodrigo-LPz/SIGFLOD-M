import 'assessment_enums.dart';
import 'explored_area_enums.dart';

// Estructura comun compartida por las 8 areas exploradas de la evaluacion diagnostica. Agrupa
// los metadatos que no dependen del contenido clinico especifico de cada area: si el area
// esta activa, motivo si no se evaluo, narrativa libre, severidad clinica estimada, bandera
// de derivacion y lista de evidencias multimedia (los adjuntos reales se implementan en el
// Sprint 3). Cada area concreta anade su propio structuredFindings con campos clinicos.
class ExploredAreaBase {
  final bool enabled;
  final NotAssessedReason? notAssessedReason;
  final String? notAssessedDetails;
  final String? narrative;
  final AssessmentSeverity? severity;
  final bool requiresSpecializedFollowUp;
  final String? followUpNotes;
  final List<String> evidenceAttachmentIds;

  const ExploredAreaBase({
    this.enabled = false,
    this.notAssessedReason,
    this.notAssessedDetails,
    this.narrative,
    this.severity,
    this.requiresSpecializedFollowUp = false,
    this.followUpNotes,
    this.evidenceAttachmentIds = const [],
  });

  // Convierte los campos base a un mapa; cada subclase los fusiona con sus propios campos
  // antes de persistir en Firestore.
  Map<String, dynamic> baseToMap() {
    return {
      'enabled': enabled,
      'notAssessedReason': notAssessedReason != null
          ? ExploredAreaEnumsMapper.notAssessedReasonCode(notAssessedReason!)
          : null,
      'notAssessedDetails': notAssessedDetails,
      'narrative': narrative,
      'severity': severity != null
          ? AssessmentSeverityMapper.code(severity!)
          : null,
      'requiresSpecializedFollowUp': requiresSpecializedFollowUp,
      'followUpNotes': followUpNotes,
      'evidenceAttachmentIds': evidenceAttachmentIds,
    };
  }
}

// Mixin de utilidad para parsear los campos base desde un mapa; cada subclase lo usa dentro
// de su propio fromMap para no repetir la lectura de los campos comunes.
class ExploredAreaBaseParser {
  const ExploredAreaBaseParser._();

  static bool enabled(Map<String, dynamic> map) =>
      map['enabled'] as bool? ?? false;

  static NotAssessedReason? notAssessedReason(Map<String, dynamic> map) =>
      ExploredAreaEnumsMapper.notAssessedReasonFromCode(
        map['notAssessedReason'] as String?,
      );

  static String? notAssessedDetails(Map<String, dynamic> map) =>
      map['notAssessedDetails'] as String?;

  static String? narrative(Map<String, dynamic> map) =>
      map['narrative'] as String?;

  static AssessmentSeverity? severity(Map<String, dynamic> map) =>
      AssessmentSeverityMapper.fromCode(map['severity'] as String?);

  static bool requiresSpecializedFollowUp(Map<String, dynamic> map) =>
      map['requiresSpecializedFollowUp'] as bool? ?? false;

  static String? followUpNotes(Map<String, dynamic> map) =>
      map['followUpNotes'] as String?;

  static List<String> evidenceAttachmentIds(Map<String, dynamic> map) =>
      (map['evidenceAttachmentIds'] as List?)?.cast<String>() ?? const [];
}
