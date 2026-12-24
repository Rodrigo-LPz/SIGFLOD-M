import 'anamnesis_data.dart';
import 'assessment_enums.dart';
import 'diagnostic_plan.dart';
import 'explored_areas_data.dart';

// Representa una evaluacion diagnostica logopedica asociada a un paciente concreto. Es el
// modelo central del feature de evaluaciones; agrupa los metadatos, los bloques de anamnesis y
// areas exploradas (desarrollados en Sprint 2), las pruebas estandarizadas aplicadas y el plan
// diagnostico (desarrollados en Sprint 3), y las salidas finales en forma de PDFs (Sprint 4).
class AssessmentModel {
  final String id;
  final String patientId;
  final String logopedaId;

  final AssessmentStatus status;
  final AssessmentType type;

  // Numero de reevaluacion (1, 2, 3...) cuando type es reassessment. Es null para la
  // evaluacion inicial.
  final int? reassessmentNumber;

  // Identificador de la evaluacion anterior sobre la que se construye esta reevaluacion. Es
  // null para la evaluacion inicial o cuando el logopeda decide empezar en blanco.
  final String? previousAssessmentId;

  // Numero estimado de sesiones que ha ocupado la evaluacion, para estadistica interna.
  final int sessionsUsed;

  // Contexto principal en el que se realiza la evaluacion.
  final AssessmentContext? assessmentContext;

  // Severidad clinica global que el logopeda asigna a esta evaluacion para triaje y resumenes.
  final AssessmentSeverity? globalSeverity;

  // Datos completos de la anamnesis (bloque comun siempre visible + bloques infantil y adulto
  // condicionales + notas finales). Se inicializa con un AnamnesisData vacio para que nunca
  // sea null y la UI pueda leer sus campos sin comprobaciones defensivas.
  final AnamnesisData anamnesis;

  // Datos completos de las 8 areas exploradas. Se inicializa con un ExploredAreasData vacio
  // (todas las areas con enabled=false) para que la UI pueda leer sus campos sin defensivas.
  final ExploredAreasData exploredAreas;

  // Plan diagnostico derivado de la evaluacion (impresion clinica, objetivos, derivaciones).
  // Es null hasta que el logopeda empieza a rellenar el bloque 5.
  final DiagnosticPlan? diagnosticPlan;

  // URLs de los informes PDF ya generados al cerrar la evaluacion. Son null hasta el cierre.
  final String? clinicalReportPdfUrl;
  final String? familyReportPdfUrl;
  final ReportLanguage? reportLanguage;

  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? closedAt;

  const AssessmentModel({
    required this.id,
    required this.patientId,
    required this.logopedaId,
    required this.status,
    required this.type,
    required this.createdAt,
    required this.updatedAt,
    this.reassessmentNumber,
    this.previousAssessmentId,
    this.sessionsUsed = 1,
    this.assessmentContext,
    this.globalSeverity,
    this.anamnesis = const AnamnesisData(),
    this.exploredAreas = const ExploredAreasData(),
    this.diagnosticPlan,
    this.clinicalReportPdfUrl,
    this.familyReportPdfUrl,
    this.reportLanguage,
    this.closedAt,
  });

  // Indica si la evaluacion sigue modificable por el logopeda.
  bool get isEditable =>
      status == AssessmentStatus.draft || status == AssessmentStatus.inProgress;

  // Indica si la evaluacion ya se ha cerrado y se considera inmutable.
  bool get isClosed => status == AssessmentStatus.closed;

  // Indica si la evaluacion es una reevaluacion.
  bool get isReassessment => type == AssessmentType.reassessment;

  // Construye una nueva copia inmutable con los campos indicados modificados.
  AssessmentModel copyWith({
    AssessmentStatus? status,
    AssessmentType? type,
    int? reassessmentNumber,
    String? previousAssessmentId,
    int? sessionsUsed,
    AssessmentContext? assessmentContext,
    AssessmentSeverity? globalSeverity,
    AnamnesisData? anamnesis,
    ExploredAreasData? exploredAreas,
    DiagnosticPlan? diagnosticPlan,
    String? clinicalReportPdfUrl,
    String? familyReportPdfUrl,
    ReportLanguage? reportLanguage,
    DateTime? updatedAt,
    DateTime? closedAt,
  }) {
    return AssessmentModel(
      id: id,
      patientId: patientId,
      logopedaId: logopedaId,
      createdAt: createdAt,
      status: status ?? this.status,
      type: type ?? this.type,
      reassessmentNumber: reassessmentNumber ?? this.reassessmentNumber,
      previousAssessmentId: previousAssessmentId ?? this.previousAssessmentId,
      sessionsUsed: sessionsUsed ?? this.sessionsUsed,
      assessmentContext: assessmentContext ?? this.assessmentContext,
      globalSeverity: globalSeverity ?? this.globalSeverity,
      anamnesis: anamnesis ?? this.anamnesis,
      exploredAreas: exploredAreas ?? this.exploredAreas,
      diagnosticPlan: diagnosticPlan ?? this.diagnosticPlan,
      clinicalReportPdfUrl: clinicalReportPdfUrl ?? this.clinicalReportPdfUrl,
      familyReportPdfUrl: familyReportPdfUrl ?? this.familyReportPdfUrl,
      reportLanguage: reportLanguage ?? this.reportLanguage,
      updatedAt: updatedAt ?? this.updatedAt,
      closedAt: closedAt ?? this.closedAt,
    );
  }

  // Convierte el modelo a un mapa apto para persistir en Firestore. Las fechas se guardan como
  // milisegundos epoch para compatibilidad entre plataformas.
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'patientId': patientId,
      'logopedaId': logopedaId,
      'status': AssessmentStatusMapper.code(status),
      'type': AssessmentTypeMapper.code(type),
      'reassessmentNumber': reassessmentNumber,
      'previousAssessmentId': previousAssessmentId,
      'sessionsUsed': sessionsUsed,
      'assessmentContext': assessmentContext == null
          ? null
          : AssessmentContextMapper.code(assessmentContext!),
      'globalSeverity': globalSeverity == null
          ? null
          : AssessmentSeverityMapper.code(globalSeverity!),
      'anamnesis': anamnesis.toMap(),
      'exploredAreas': exploredAreas.toMap(),
      'diagnosticPlan': diagnosticPlan?.toMap(),
      'clinicalReportPdfUrl': clinicalReportPdfUrl,
      'familyReportPdfUrl': familyReportPdfUrl,
      'reportLanguage': reportLanguage == null
          ? null
          : ReportLanguageMapper.code(reportLanguage!),
      'createdAt': createdAt.millisecondsSinceEpoch,
      'updatedAt': updatedAt.millisecondsSinceEpoch,
      'closedAt': closedAt?.millisecondsSinceEpoch,
    };
  }

  // Reconstruye el modelo desde un mapa leido de Firestore. La anamnesis y las areas exploradas
  // se inicializan vacias cuando no estan presentes en el documento (evaluaciones creadas antes
  // del Sprint 2).
  factory AssessmentModel.fromMap(String id, Map<String, dynamic> map) {
    final anamnesisMap = map['anamnesis'];
    final exploredMap = map['exploredAreas'];
    final planMap = map['diagnosticPlan'];
    final createdMs = (map['createdAt'] ?? 0) as int;
    final updatedMs = (map['updatedAt'] ?? createdMs) as int;
    final closedMs = map['closedAt'] as int?;

    return AssessmentModel(
      id: id,
      patientId: (map['patientId'] ?? '') as String,
      logopedaId: (map['logopedaId'] ?? '') as String,
      status:
          AssessmentStatusMapper.fromCode(map['status'] as String?) ??
          AssessmentStatus.draft,
      type:
          AssessmentTypeMapper.fromCode(map['type'] as String?) ??
          AssessmentType.initial,
      reassessmentNumber: map['reassessmentNumber'] as int?,
      previousAssessmentId: map['previousAssessmentId'] as String?,
      sessionsUsed: (map['sessionsUsed'] ?? 1) as int,
      assessmentContext: AssessmentContextMapper.fromCode(
        map['assessmentContext'] as String?,
      ),
      globalSeverity: AssessmentSeverityMapper.fromCode(
        map['globalSeverity'] as String?,
      ),
      anamnesis: anamnesisMap is Map<String, dynamic>
          ? AnamnesisData.fromMap(anamnesisMap)
          : const AnamnesisData(),
      exploredAreas: exploredMap is Map<String, dynamic>
          ? ExploredAreasData.fromMap(exploredMap)
          : const ExploredAreasData(),
      diagnosticPlan: planMap is Map<String, dynamic>
          ? DiagnosticPlan.fromMap(planMap)
          : null,
      clinicalReportPdfUrl: map['clinicalReportPdfUrl'] as String?,
      familyReportPdfUrl: map['familyReportPdfUrl'] as String?,
      reportLanguage: ReportLanguageMapper.fromCode(
        map['reportLanguage'] as String?,
      ),
      createdAt: DateTime.fromMillisecondsSinceEpoch(createdMs),
      updatedAt: DateTime.fromMillisecondsSinceEpoch(updatedMs),
      closedAt: closedMs == null
          ? null
          : DateTime.fromMillisecondsSinceEpoch(closedMs),
    );
  }
}
