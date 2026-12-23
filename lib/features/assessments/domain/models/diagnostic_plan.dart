// Agrupa la impresion diagnostica y el plan de intervencion propuesto al cerrar la evaluacion.
// El contenido completo de este modelo se desarrolla en el Sprint 3; por ahora existe como
// esqueleto minimo para que AssessmentModel pueda referenciarlo.
class DiagnosticPlan {
  final String clinicalImpression;
  final String diagnosticOrientation;
  final List<String> interventionGoals;
  final List<String> suggestedTemplateIds;
  final List<String> requiresInterdisciplinaryReferrals;

  const DiagnosticPlan({
    this.clinicalImpression = '',
    this.diagnosticOrientation = '',
    this.interventionGoals = const [],
    this.suggestedTemplateIds = const [],
    this.requiresInterdisciplinaryReferrals = const [],
  });

  Map<String, dynamic> toMap() {
    return {
      'clinicalImpression': clinicalImpression,
      'diagnosticOrientation': diagnosticOrientation,
      'interventionGoals': interventionGoals,
      'suggestedTemplateIds': suggestedTemplateIds,
      'requiresInterdisciplinaryReferrals': requiresInterdisciplinaryReferrals,
    };
  }

  factory DiagnosticPlan.fromMap(Map<String, dynamic> map) {
    return DiagnosticPlan(
      clinicalImpression: (map['clinicalImpression'] ?? '') as String,
      diagnosticOrientation: (map['diagnosticOrientation'] ?? '') as String,
      interventionGoals: List<String>.from(
        map['interventionGoals'] ?? const [],
      ),
      suggestedTemplateIds: List<String>.from(
        map['suggestedTemplateIds'] ?? const [],
      ),
      requiresInterdisciplinaryReferrals: List<String>.from(
        map['requiresInterdisciplinaryReferrals'] ?? const [],
      ),
    );
  }
}
