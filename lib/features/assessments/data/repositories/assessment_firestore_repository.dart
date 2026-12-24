import 'package:cloud_firestore/cloud_firestore.dart';

import '../../domain/models/assessment_enums.dart';
import '../../domain/models/assessment_model.dart';

// Gestiona todas las operaciones de evaluaciones diagnosticas contra Firestore. Las
// evaluaciones viven como subcoleccion de cada paciente en la ruta
// patients/{patientId}/assessments/{assessmentId}, por lo que todos los metodos reciben
// patientId para construir la referencia correcta en cada llamada.
class AssessmentFirestoreRepository {
  // Constructor privado — patron Singleton.
  AssessmentFirestoreRepository._();

  // Expone la instancia global reutilizable.
  static final AssessmentFirestoreRepository instance =
      AssessmentFirestoreRepository._();

  // Devuelve la referencia a la subcoleccion de evaluaciones del paciente indicado.
  CollectionReference<Map<String, dynamic>> _assessmentsOf(String patientId) {
    return FirebaseFirestore.instance
        .collection('patients')
        .doc(patientId)
        .collection('assessments');
  }

  // Crea una evaluacion nueva en estado draft para el paciente y el logopeda indicados. Devuelve
  // el documento recien creado ya con su identificador asignado por Firestore.
  Future<AssessmentModel> createDraft({
    required String patientId,
    required String logopedaId,
    required AssessmentType type,
    int? reassessmentNumber,
    String? previousAssessmentId,
  }) async {
    final now = DateTime.now();
    final docRef = _assessmentsOf(patientId).doc();

    final assessment = AssessmentModel(
      id: docRef.id,
      patientId: patientId,
      logopedaId: logopedaId,
      status: AssessmentStatus.draft,
      type: type,
      reassessmentNumber: reassessmentNumber,
      previousAssessmentId: previousAssessmentId,
      createdAt: now,
      updatedAt: now,
    );

    await docRef.set(assessment.toMap());
    return assessment;
  }

  // Recupera una evaluacion concreta por paciente e identificador de evaluacion.
  Future<AssessmentModel?> getById({
    required String patientId,
    required String assessmentId,
  }) async {
    final doc = await _assessmentsOf(patientId).doc(assessmentId).get();
    if (!doc.exists) return null;
    return AssessmentModel.fromMap(doc.id, doc.data() as Map<String, dynamic>);
  }

  // Devuelve un stream con la lista en tiempo real de las evaluaciones del paciente, ordenadas
  // de la mas reciente a la mas antigua. La interfaz puede suscribirse con un StreamBuilder.
  Stream<List<AssessmentModel>> watchByPatient(String patientId) {
    return _assessmentsOf(
      patientId,
    ).orderBy('createdAt', descending: true).snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        return AssessmentModel.fromMap(doc.id, doc.data());
      }).toList();
    });
  }

  // Devuelve un stream con el arbol de evaluaciones del paciente, agrupadas en una unica
  // evaluacion inicial (padre) y su lista de reevaluaciones (hijas). Las reevaluaciones
  // vienen ya ordenadas segun el flag ascending: ascendente por reassessmentNumber si es
  // true (1, 2, 3...), o descendente si es false (3, 2, 1...). La inicial siempre va como
  // raiz del arbol independientemente del orden; si todavia no existe, el stream emite null.
  Stream<AssessmentTree?> watchTreeByPatient(
    String patientId, {
    bool ascending = true,
  }) {
    return _assessmentsOf(patientId).snapshots().map((snapshot) {
      final all = snapshot.docs
          .map((doc) => AssessmentModel.fromMap(doc.id, doc.data()))
          .toList();

      AssessmentModel? initial;
      final reassessments = <AssessmentModel>[];
      for (final assessment in all) {
        if (assessment.type == AssessmentType.initial) {
          initial = assessment;
        } else if (assessment.type == AssessmentType.reassessment) {
          reassessments.add(assessment);
        }
      }

      if (initial == null) return null;

      reassessments.sort((a, b) {
        final numA = a.reassessmentNumber ?? 0;
        final numB = b.reassessmentNumber ?? 0;
        return ascending ? numA.compareTo(numB) : numB.compareTo(numA);
      });

      return AssessmentTree(initial: initial, reassessments: reassessments);
    });
  }

  // Elimina una evaluacion que aun sigue en estado draft. Las evaluaciones en estado
  // in_progress, closed o archived nunca se borran; las reglas de Firestore lo garantizan
  // tambien a nivel de servidor para preservar el historial clinico.
  Future<void> deleteDraft({
    required String patientId,
    required String assessmentId,
  }) async {
    await _assessmentsOf(patientId).doc(assessmentId).delete();
  }

  // Persiste una version completa del documento de evaluacion en Firestore. Se usa desde el
  // servicio de auto-guardado del wizard cada vez que el logopeda modifica un campo. Escribe
  // el documento entero (toMap) con merge true para que un documento ya cerrado por otro
  // dispositivo no se sobrescriba parcialmente. El servicio llama a este metodo con el
  // AssessmentModel ya actualizado y con updatedAt refrescado.
  Future<void> updateAssessment(AssessmentModel assessment) async {
    await _assessmentsOf(
      assessment.patientId,
    ).doc(assessment.id).set(assessment.toMap(), SetOptions(merge: true));
  }

  // Devuelve el conteo actual de evaluaciones del paciente desglosado por tipo. Lo usa la
  // pantalla de arranque de nueva evaluacion para decidir que boton habilitar: si no hay
  // ninguna inicial, solo se puede crear la inicial; si ya existe, solo se puede reevaluar.
  Future<AssessmentCounts> countByPatient(String patientId) async {
    final snapshot = await _assessmentsOf(patientId).get();
    int initialCount = 0;
    int reassessmentCount = 0;
    for (final doc in snapshot.docs) {
      final typeCode = (doc.data()['type'] ?? '') as String;
      if (typeCode == 'initial') {
        initialCount++;
      } else if (typeCode == 'reassessment') {
        reassessmentCount++;
      }
    }
    return AssessmentCounts(
      initialCount: initialCount,
      reassessmentCount: reassessmentCount,
    );
  }
}

// Resultado de contar las evaluaciones de un paciente. Separa el conteo en iniciales (debe ser
// 0 o 1 por paciente) y reevaluaciones (cualquier numero a partir de 0), para que la interfaz
// pueda decidir que acciones habilitar sin volver a consultar Firestore.
class AssessmentCounts {
  final int initialCount;
  final int reassessmentCount;

  const AssessmentCounts({
    required this.initialCount,
    required this.reassessmentCount,
  });

  // Indica si el paciente ya tiene una evaluacion inicial creada, cerrada o en borrador.
  bool get hasInitial => initialCount > 0;

  // Indica si el paciente todavia no tiene ninguna evaluacion de ningun tipo.
  bool get isEmpty => initialCount == 0 && reassessmentCount == 0;
}

// Representa el arbol de evaluaciones de un paciente, con la evaluacion inicial como raiz y
// la lista ordenada de sus reevaluaciones como hijas. Lo construye el repositorio al leer
// Firestore, para que la interfaz no tenga que agrupar ni ordenar los documentos cada vez.
class AssessmentTree {
  final AssessmentModel initial;
  final List<AssessmentModel> reassessments;

  const AssessmentTree({required this.initial, required this.reassessments});
}
