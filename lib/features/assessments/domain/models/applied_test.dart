// Representa una prueba estandarizada aplicada durante una evaluacion diagnostica. El contenido
// completo de este modelo se desarrolla en el Sprint 3; por ahora existe como esqueleto minimo
// para que AssessmentModel pueda referenciarlo.
class AppliedTest {
  final String id;
  final String testCatalogId;
  final String testNameSnapshot;

  const AppliedTest({
    required this.id,
    required this.testCatalogId,
    required this.testNameSnapshot,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'testCatalogId': testCatalogId,
      'testNameSnapshot': testNameSnapshot,
    };
  }

  factory AppliedTest.fromMap(Map<String, dynamic> map) {
    return AppliedTest(
      id: (map['id'] ?? '') as String,
      testCatalogId: (map['testCatalogId'] ?? '') as String,
      testNameSnapshot: (map['testNameSnapshot'] ?? '') as String,
    );
  }
}
