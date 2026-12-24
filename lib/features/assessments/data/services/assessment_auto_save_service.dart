import 'dart:async';

import 'package:flutter/foundation.dart';

import '../../../../shared/widgets/save_status_indicator.dart';
import '../../domain/models/assessment_model.dart';
import '../repositories/assessment_firestore_repository.dart';

// Servicio de auto-guardado del wizard de evaluacion. Expone un ValueNotifier con el estado
// actual del guardado (idle, saving, saved, error) para que la UI pueda reflejarlo en vivo, y
// un metodo schedule() al que las paginas del wizard llaman cada vez que cambia el modelo.
// Centraliza el debounce, la cola de escritura y el manejo de errores para que las paginas no
// tengan que preocuparse por nada mas que llamar a schedule.
class AssessmentAutoSaveService {
  final AssessmentFirestoreRepository _repository;
  final Duration debounce;
  final Duration savedVisibleDuration;

  // Estado publico del indicador de guardado. La UI se suscribe a este notifier con
  // ValueListenableBuilder para refrescarse automaticamente con cada cambio.
  final ValueNotifier<SaveStatus> statusNotifier = ValueNotifier<SaveStatus>(
    SaveStatus.idle,
  );

  Timer? _debounceTimer;
  Timer? _savedBadgeTimer;
  AssessmentModel? _pendingAssessment;
  AssessmentModel? _lastSuccessfulAssessment;
  bool _writing = false;
  bool _disposed = false;

  AssessmentAutoSaveService({
    AssessmentFirestoreRepository? repository,
    this.debounce = const Duration(milliseconds: 500),
    this.savedVisibleDuration = const Duration(seconds: 2),
  }) : _repository = repository ?? AssessmentFirestoreRepository.instance;

  // Programa el guardado de la version mas reciente del modelo. Cada llamada reemplaza la
  // version pendiente y reinicia el timer de debounce, de forma que escrituras rapidas se
  // consolidan en una sola operacion contra Firestore.
  void schedule(AssessmentModel assessment) {
    if (_disposed) return;
    _pendingAssessment = assessment;
    _debounceTimer?.cancel();
    _debounceTimer = Timer(debounce, _flushIfIdle);
  }

  // Fuerza el guardado inmediato de la version pendiente, saltandose el debounce. Se usa al
  // cerrar el wizard para no perder cambios hechos justo antes de salir.
  Future<void> flushNow() async {
    _debounceTimer?.cancel();
    await _flushIfIdle();
  }

  // Reintenta la ultima escritura fallida, usando la version mas reciente del modelo que haya
  // en memoria. Llamado desde el boton "Reintentar" del SaveStatusIndicator.
  Future<void> retry() async {
    if (_pendingAssessment == null) return;
    await _flushIfIdle();
  }

  // Libera recursos cuando el wizard se destruye. Cancela timers pendientes y marca el
  // servicio como disposed para ignorar llamadas tardias.
  void dispose() {
    _disposed = true;
    _debounceTimer?.cancel();
    _savedBadgeTimer?.cancel();
    statusNotifier.dispose();
  }

  // Ejecuta una escritura contra Firestore siempre que no haya ninguna en curso ya. Si otra
  // escritura esta activa, se ignora esta llamada; cuando esa termine, si quedo algo pendiente
  // se vuelve a disparar el flujo.
  Future<void> _flushIfIdle() async {
    if (_disposed) return;
    if (_writing) return;
    final pending = _pendingAssessment;
    if (pending == null) return;
    if (_lastSuccessfulAssessment != null &&
        identical(pending, _lastSuccessfulAssessment)) {
      return;
    }

    _writing = true;
    statusNotifier.value = SaveStatus.saving;
    _savedBadgeTimer?.cancel();

    final toWrite = pending.copyWith(updatedAt: DateTime.now());

    try {
      await _repository.updateAssessment(toWrite);
      _lastSuccessfulAssessment = pending;
      if (_disposed) return;
      statusNotifier.value = SaveStatus.saved;
      _savedBadgeTimer = Timer(savedVisibleDuration, () {
        if (_disposed) return;
        if (statusNotifier.value == SaveStatus.saved) {
          statusNotifier.value = SaveStatus.idle;
        }
      });
    } catch (_) {
      if (_disposed) return;
      statusNotifier.value = SaveStatus.error;
    } finally {
      _writing = false;
      if (!_disposed && _pendingAssessment != _lastSuccessfulAssessment) {
        unawaited(_flushIfIdle());
      }
    }
  }
}
