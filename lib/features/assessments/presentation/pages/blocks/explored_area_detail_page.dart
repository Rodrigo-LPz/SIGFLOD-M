import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../../config/theme/app_spacing.dart';
import '../../../../../config/theme/app_text_styles.dart';
import '../../../../../l10n/app_localizations.dart';
import '../../../../../shared/widgets/app_button.dart';
import '../../../../../shared/widgets/severity_selector.dart';
import '../../../domain/models/assessment_enums.dart';
import '../../../domain/models/explored_area_base.dart';
import '../../../domain/models/explored_area_enums.dart';
import '../../../domain/models/explored_areas.dart';

// Pantalla de detalle de una area explorada. Permite activar o desactivar el area y editar
// todos sus campos clinicos cuando esta activa. Al pulsar Guardar devuelve la version
// actualizada al bloque padre mediante Navigator.pop; al cancelar devuelve null y no se
// aplica ningun cambio.
class ExploredAreaDetailPage extends StatefulWidget {
  final ExploredAreaKind kind;
  final ExploredAreaBase area;

  const ExploredAreaDetailPage({
    super.key,
    required this.kind,
    required this.area,
  });

  @override
  State<ExploredAreaDetailPage> createState() => _ExploredAreaDetailPageState();
}

class _ExploredAreaDetailPageState extends State<ExploredAreaDetailPage> {
  // Copia local del area editable. Cada edicion la reemplaza con una version nueva (los
  // modelos son inmutables) y al final se devuelve al bloque padre.
  late ExploredAreaBase _area;

  // Snapshot inicial del area al entrar a la pantalla, usado para detectar si hay cambios
  // sin guardar al pulsar Descartar o la flecha atras del sistema.
  late ExploredAreaBase _initialArea;

  // Indica si el area actual difiere del snapshot inicial. Se recalcula tras cada edicion.
  bool get _hasUnsavedChanges => !_areasEquivalent(_area, _initialArea);

  // Compara dos areas por su mapa serializado. Es suficiente para esta UI porque el toMap
  // incluye todos los campos clinicos y de estado; evita tener que implementar operator== en
  // cada subclase de ExploredAreaBase.
  bool _areasEquivalent(ExploredAreaBase a, ExploredAreaBase b) {
    if (identical(a, b)) return true;
    if (a.runtimeType != b.runtimeType) return false;
    return _mapToString(_dynamicToMap(a)) == _mapToString(_dynamicToMap(b));
  }

  // Serializa el area invocando toMap() por reflexion dinamica, dado que ExploredAreaBase no
  // declara toMap pero todas sus subclases si.
  Map<String, dynamic> _dynamicToMap(ExploredAreaBase area) {
    return (area as dynamic).toMap() as Map<String, dynamic>;
  }

  // Convierte un mapa anidado a su representacion string determinista para compararlo.
  String _mapToString(Map<String, dynamic> map) {
    final keys = map.keys.toList()..sort();
    final buffer = StringBuffer();
    for (final key in keys) {
      buffer.write('$key=${map[key]};');
    }
    return buffer.toString();
  }

  @override
  void initState() {
    super.initState();
    _area = widget.area;
    _initialArea = widget.area;
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final isEnabled = _area.enabled;
    final hasAnyData = _hasAnyData();

    return PopScope(
      canPop: !_hasUnsavedChanges,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) return;
        final navigator = Navigator.of(context);
        final shouldDiscard = await _confirmDiscardChanges(t);
        if (shouldDiscard) navigator.pop();
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(_areaLabel(t, widget.kind)),
          actions: [
            if (hasAnyData)
              IconButton(
                icon: const Icon(Icons.delete_outline_rounded),
                tooltip: t.exploredAreaDetailClearTooltip,
                onPressed: () => _confirmClearArea(t),
              ),
          ],
        ),
        body: SafeArea(
          child: Column(
            children: [
              if (_hasUnsavedChanges)
                Container(
                  width: double.infinity,
                  color: Colors.amber.shade100,
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.md,
                    vertical: AppSpacing.xs,
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.edit_note_rounded,
                        size: 16,
                        color: Colors.amber.shade900,
                      ),
                      const SizedBox(width: AppSpacing.xs),
                      Text(
                        t.exploredAreaDetailUnsavedChanges,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: Colors.amber.shade900,
                        ),
                      ),
                    ],
                  ),
                ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _buildEnabledToggle(t, isEnabled),
                      const SizedBox(height: AppSpacing.md),
                      if (isEnabled)
                        ..._buildEnabledContent(t)
                      else
                        ..._buildDisabledContent(t),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        bottomNavigationBar: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Row(
              children: [
                AppButton(
                  label: t.exploredAreaDetailDiscard,
                  onPressed: () async {
                    final navigator = Navigator.of(context);
                    if (!_hasUnsavedChanges) {
                      navigator.pop();
                      return;
                    }
                    final shouldDiscard = await _confirmDiscardChanges(t);
                    if (shouldDiscard) navigator.pop();
                  },
                  isExpanded: false,
                ),
                const Spacer(),
                Tooltip(
                  message: _hasUnsavedChanges
                      ? ''
                      : t.exploredAreaDetailSaveDisabledTooltip,
                  child: AppButton(
                    label: t.exploredAreaDetailSave,
                    onPressed: _hasUnsavedChanges
                        ? () => Navigator.pop(context, _area)
                        : null,
                    isExpanded: false,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Comprueba si el area actual tiene algun dato clinico escrito o cualquier flag activo
  // distinto de los valores por defecto. Lo usa el boton de borrar area para aparecer solo
  // cuando hay algo real que borrar.
  bool _hasAnyData() {
    final map = _dynamicToMap(_area);
    for (final entry in map.entries) {
      final value = entry.value;
      if (value == null) continue;
      if (value is bool && value == false) continue;
      if (value is String && value.isEmpty) continue;
      if (value is List && value.isEmpty) continue;
      return true;
    }
    return false;
  }

  // Pide confirmacion al usuario antes de descartar cambios sin guardar. Devuelve true si el
  // usuario confirma, false si cancela o cierra el dialogo.
  Future<bool> _confirmDiscardChanges(AppLocalizations t) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(t.exploredAreaDetailDiscardConfirmTitle),
          content: Text(t.exploredAreaDetailDiscardConfirmMessage),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: Text(t.exploredAreaDetailDiscardConfirmCancel),
            ),
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, true),
              child: Text(t.exploredAreaDetailDiscardConfirmAccept),
            ),
          ],
        );
      },
    );
    return result ?? false;
  }

  // Pide confirmacion al usuario antes de borrar todos los datos del area. Si confirma,
  // reemplaza el area actual por una instancia vacia del mismo tipo y la devuelve inmediatamente
  // al bloque padre para persistir el borrado.
  Future<void> _confirmClearArea(AppLocalizations t) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(t.exploredAreaDetailClearConfirmTitle),
          content: Text(t.exploredAreaDetailClearConfirmMessage),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: Text(t.exploredAreaDetailClearConfirmCancel),
            ),
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, true),
              child: Text(t.exploredAreaDetailClearConfirmAccept),
            ),
          ],
        );
      },
    );

    if (confirmed != true || !mounted) return;
    Navigator.pop(context, _emptyAreaForKind(widget.kind));
  }

  // Devuelve una instancia vacia del area para el kind indicado, usada al borrar todos los
  // datos del area desde el boton de la papelera.
  ExploredAreaBase _emptyAreaForKind(ExploredAreaKind kind) {
    switch (kind) {
      case ExploredAreaKind.speech:
        return const SpeechArea();
      case ExploredAreaKind.languageComprehension:
        return const LanguageComprehensionArea();
      case ExploredAreaKind.languageExpression:
        return const LanguageExpressionArea();
      case ExploredAreaKind.readingWriting:
        return const ReadingWritingArea();
      case ExploredAreaKind.voice:
        return const VoiceArea();
      case ExploredAreaKind.swallowing:
        return const SwallowingArea();
      case ExploredAreaKind.hearing:
        return const HearingArea();
      case ExploredAreaKind.pragmatics:
        return const PragmaticsArea();
    }
  }

  // Interruptor que activa o desactiva el area. Al desactivar no se borran los datos
  // clinicos, solo se ocultan; al reactivar reaparecen.
  Widget _buildEnabledToggle(AppLocalizations t, bool isEnabled) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  t.exploredAreaDetailEnabledLabel,
                  style: AppTextStyles.body.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  t.exploredAreaDetailEnabledSubtitle,
                  style: AppTextStyles.bodySecondary,
                ),
              ],
            ),
          ),
          Switch(
            value: isEnabled,
            onChanged: (value) {
              setState(() => _area = _copyBase(enabled: value));
            },
          ),
        ],
      ),
    );
  }

  // Secciones a mostrar cuando el area esta activa: severidad, campos estructurados
  // especificos del area, narrativa, derivacion, evidencias (placeholder Sprint 3).
  List<Widget> _buildEnabledContent(AppLocalizations t) {
    return [
      _sectionLabel(t.exploredAreaDetailSeverityLabel),
      SeveritySelector(
        value: _area.severity,
        onChanged: (value) {
          setState(
            () => _area = _copyBase(
              severity: value,
              clearSeverity: value == null,
            ),
          );
        },
      ),
      const SizedBox(height: AppSpacing.md),
      _sectionLabel(t.exploredAreaDetailStructuredFindings),
      ..._buildStructuredFields(t),
      const SizedBox(height: AppSpacing.md),
      _sectionLabel(t.exploredAreaDetailNarrative),
      _multilineField(
        initialValue: _area.narrative,
        onChanged: (v) => setState(
          () => _area = _copyBase(narrative: v, clearNarrative: v == null),
        ),
      ),
      const SizedBox(height: AppSpacing.md),
      _sectionLabel(t.exploredAreaDetailFollowUp),
      SwitchListTile(
        dense: true,
        contentPadding: EdgeInsets.zero,
        title: Text(
          t.exploredAreaDetailRequiresFollowUp,
          style: AppTextStyles.body,
        ),
        value: _area.requiresSpecializedFollowUp,
        onChanged: (value) {
          setState(() => _area = _copyBase(requiresSpecializedFollowUp: value));
        },
      ),
      if (_area.requiresSpecializedFollowUp) ...[
        const SizedBox(height: AppSpacing.sm),
        _multilineField(
          label: t.exploredAreaDetailFollowUpNotes,
          initialValue: _area.followUpNotes,
          onChanged: (v) => setState(
            () => _area = _copyBase(
              followUpNotes: v,
              clearFollowUpNotes: v == null,
            ),
          ),
        ),
      ],
      const SizedBox(height: AppSpacing.md),
      _sectionLabel(t.exploredAreaDetailEvidence),
      Container(
        padding: const EdgeInsets.all(AppSpacing.sm),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          children: [
            Icon(
              Icons.construction_rounded,
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: Text(
                t.exploredAreaDetailEvidencePlaceholder,
                style: AppTextStyles.bodySecondary,
              ),
            ),
          ],
        ),
      ),
    ];
  }

  // Secciones a mostrar cuando el area esta desactivada: motivo de no evaluacion y detalles.
  List<Widget> _buildDisabledContent(AppLocalizations t) {
    return [
      _sectionLabel(t.exploredAreaDetailNotAssessedReasonLabel),
      DropdownButtonFormField<NotAssessedReason>(
        initialValue: _area.notAssessedReason,
        decoration: InputDecoration(
          labelText: t.exploredAreaDetailNotAssessedReasonLabel,
          border: const OutlineInputBorder(),
        ),
        items: [
          DropdownMenuItem<NotAssessedReason>(
            value: null,
            child: Text(t.exploredAreaDetailNotAssessedReasonUnspecified),
          ),
          for (final reason in NotAssessedReason.values)
            DropdownMenuItem<NotAssessedReason>(
              value: reason,
              child: Text(_notAssessedReasonLabel(t, reason)),
            ),
        ],
        onChanged: (value) {
          setState(
            () => _area = _copyBase(
              notAssessedReason: value,
              clearNotAssessedReason: value == null,
            ),
          );
        },
      ),
      const SizedBox(height: AppSpacing.sm),
      _multilineField(
        label: t.exploredAreaDetailNotAssessedDetails,
        initialValue: _area.notAssessedDetails,
        onChanged: (v) => setState(
          () => _area = _copyBase(
            notAssessedDetails: v,
            clearNotAssessedDetails: v == null,
          ),
        ),
      ),
    ];
  }

  // Devuelve los campos estructurados especificos del area segun su tipo. Cada bloque llama al
  // copyWith del area concreta porque son tipados.
  List<Widget> _buildStructuredFields(AppLocalizations t) {
    final area = _area;
    if (area is SpeechArea) {
      return [
        _multilineField(
          label: t.speechImpairedPhonemes,
          initialValue: area.impairedPhonemes.join(', '),
          onChanged: (v) => setState(
            () => _area = area.copyWith(impairedPhonemes: _splitCsv(v)),
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        _multilineField(
          label: t.speechPhonologicalProcesses,
          initialValue: area.phonologicalProcesses.join(', '),
          onChanged: (v) => setState(
            () => _area = area.copyWith(phonologicalProcesses: _splitCsv(v)),
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        _multilineField(
          label: t.speechDisfluencyTypes,
          initialValue: area.disfluencyTypes.join(', '),
          onChanged: (v) => setState(
            () => _area = area.copyWith(disfluencyTypes: _splitCsv(v)),
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        _numberField(
          label: t.speechIntelligibilityPercent,
          initialValue: area.intelligibilityPercent,
          maxValue: 100,
          onChanged: (v) =>
              setState(() => _area = area.copyWith(intelligibilityPercent: v)),
        ),
      ];
    }
    if (area is LanguageComprehensionArea) {
      return [
        _multilineField(
          label: t.langComprehensionVocabulary,
          initialValue: area.vocabularyComprehension,
          onChanged: (v) =>
              setState(() => _area = area.copyWith(vocabularyComprehension: v)),
        ),
        const SizedBox(height: AppSpacing.sm),
        _multilineField(
          label: t.langComprehensionSimpleInstructions,
          initialValue: area.simpleInstructionComprehension,
          onChanged: (v) => setState(
            () => _area = area.copyWith(simpleInstructionComprehension: v),
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        _multilineField(
          label: t.langComprehensionComplexInstructions,
          initialValue: area.complexInstructionComprehension,
          onChanged: (v) => setState(
            () => _area = area.copyWith(complexInstructionComprehension: v),
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        _multilineField(
          label: t.langComprehensionDiscourse,
          initialValue: area.discourseComprehension,
          onChanged: (v) =>
              setState(() => _area = area.copyWith(discourseComprehension: v)),
        ),
      ];
    }
    if (area is LanguageExpressionArea) {
      return [
        _multilineField(
          label: t.langExpressionVocabulary,
          initialValue: area.expressiveVocabulary,
          onChanged: (v) =>
              setState(() => _area = area.copyWith(expressiveVocabulary: v)),
        ),
        const SizedBox(height: AppSpacing.sm),
        _multilineField(
          label: t.langExpressionMorphosyntax,
          initialValue: area.morphosyntax,
          onChanged: (v) =>
              setState(() => _area = area.copyWith(morphosyntax: v)),
        ),
        const SizedBox(height: AppSpacing.sm),
        _multilineField(
          label: t.langExpressionSentences,
          initialValue: area.sentenceConstruction,
          onChanged: (v) =>
              setState(() => _area = area.copyWith(sentenceConstruction: v)),
        ),
        const SizedBox(height: AppSpacing.sm),
        _multilineField(
          label: t.langExpressionNarrative,
          initialValue: area.narrativeDiscourse,
          onChanged: (v) =>
              setState(() => _area = area.copyWith(narrativeDiscourse: v)),
        ),
        const SizedBox(height: AppSpacing.sm),
        _multilineField(
          label: t.langExpressionWordRetrieval,
          initialValue: area.wordRetrievalDifficulties,
          onChanged: (v) => setState(
            () => _area = area.copyWith(wordRetrievalDifficulties: v),
          ),
        ),
      ];
    }
    if (area is ReadingWritingArea) {
      return [
        _multilineField(
          label: t.readingWritingDecoding,
          initialValue: area.decodingSkills,
          onChanged: (v) =>
              setState(() => _area = area.copyWith(decodingSkills: v)),
        ),
        const SizedBox(height: AppSpacing.sm),
        _multilineField(
          label: t.readingWritingComprehension,
          initialValue: area.readingComprehension,
          onChanged: (v) =>
              setState(() => _area = area.copyWith(readingComprehension: v)),
        ),
        const SizedBox(height: AppSpacing.sm),
        _multilineField(
          label: t.readingWritingSpontaneous,
          initialValue: area.spontaneousWriting,
          onChanged: (v) =>
              setState(() => _area = area.copyWith(spontaneousWriting: v)),
        ),
        const SizedBox(height: AppSpacing.sm),
        _multilineField(
          label: t.readingWritingDictation,
          initialValue: area.dictationWriting,
          onChanged: (v) =>
              setState(() => _area = area.copyWith(dictationWriting: v)),
        ),
        const SizedBox(height: AppSpacing.sm),
        _multilineField(
          label: t.readingWritingDifficulties,
          initialValue: area.detectedDifficulties,
          onChanged: (v) =>
              setState(() => _area = area.copyWith(detectedDifficulties: v)),
        ),
      ];
    }
    if (area is VoiceArea) {
      return [
        _multilineField(
          label: t.voiceQuality,
          initialValue: area.vocalQuality,
          onChanged: (v) =>
              setState(() => _area = area.copyWith(vocalQuality: v)),
        ),
        const SizedBox(height: AppSpacing.sm),
        _multilineField(
          label: t.voicePitch,
          initialValue: area.pitch,
          onChanged: (v) => setState(() => _area = area.copyWith(pitch: v)),
        ),
        const SizedBox(height: AppSpacing.sm),
        _multilineField(
          label: t.voiceLoudness,
          initialValue: area.loudness,
          onChanged: (v) => setState(() => _area = area.copyWith(loudness: v)),
        ),
        const SizedBox(height: AppSpacing.sm),
        _multilineField(
          label: t.voiceResonance,
          initialValue: area.resonance,
          onChanged: (v) => setState(() => _area = area.copyWith(resonance: v)),
        ),
        const SizedBox(height: AppSpacing.sm),
        _multilineField(
          label: t.voiceBreathing,
          initialValue: area.breathingPattern,
          onChanged: (v) =>
              setState(() => _area = area.copyWith(breathingPattern: v)),
        ),
        const SizedBox(height: AppSpacing.sm),
        _multilineField(
          label: t.voiceHygiene,
          initialValue: area.vocalHygieneHabits,
          onChanged: (v) =>
              setState(() => _area = area.copyWith(vocalHygieneHabits: v)),
        ),
      ];
    }
    if (area is SwallowingArea) {
      return [
        _multilineField(
          label: t.swallowingOralPhase,
          initialValue: area.oralPhase,
          onChanged: (v) => setState(() => _area = area.copyWith(oralPhase: v)),
        ),
        const SizedBox(height: AppSpacing.sm),
        _multilineField(
          label: t.swallowingPharyngealPhase,
          initialValue: area.pharyngealPhase,
          onChanged: (v) =>
              setState(() => _area = area.copyWith(pharyngealPhase: v)),
        ),
        const SizedBox(height: AppSpacing.sm),
        _multilineField(
          label: t.swallowingEsophagealPhase,
          initialValue: area.esophagealPhase,
          onChanged: (v) =>
              setState(() => _area = area.copyWith(esophagealPhase: v)),
        ),
        const SizedBox(height: AppSpacing.sm),
        _multilineField(
          label: t.swallowingAspirationSigns,
          initialValue: area.aspirationSigns,
          onChanged: (v) =>
              setState(() => _area = area.copyWith(aspirationSigns: v)),
        ),
        const SizedBox(height: AppSpacing.sm),
        _multilineField(
          label: t.swallowingProblematicConsistencies,
          initialValue: area.problematicConsistencies.join(', '),
          onChanged: (v) => setState(
            () => _area = area.copyWith(problematicConsistencies: _splitCsv(v)),
          ),
        ),
      ];
    }
    if (area is HearingArea) {
      return [
        _multilineField(
          label: t.hearingScreening,
          initialValue: area.screeningResult,
          onChanged: (v) =>
              setState(() => _area = area.copyWith(screeningResult: v)),
        ),
        const SizedBox(height: AppSpacing.sm),
        _multilineField(
          label: t.hearingAidUse,
          initialValue: area.hearingAidUse,
          onChanged: (v) =>
              setState(() => _area = area.copyWith(hearingAidUse: v)),
        ),
        const SizedBox(height: AppSpacing.sm),
        _multilineField(
          label: t.hearingAudiometry,
          initialValue: area.audiometryHistory,
          onChanged: (v) =>
              setState(() => _area = area.copyWith(audiometryHistory: v)),
        ),
        const SizedBox(height: AppSpacing.sm),
        _multilineField(
          label: t.hearingOtolaryngology,
          initialValue: area.otolaryngologyHistory,
          onChanged: (v) =>
              setState(() => _area = area.copyWith(otolaryngologyHistory: v)),
        ),
      ];
    }
    if (area is PragmaticsArea) {
      return [
        _multilineField(
          label: t.pragmaticsTurnTaking,
          initialValue: area.turnTaking,
          onChanged: (v) =>
              setState(() => _area = area.copyWith(turnTaking: v)),
        ),
        const SizedBox(height: AppSpacing.sm),
        _multilineField(
          label: t.pragmaticsEyeContact,
          initialValue: area.eyeContact,
          onChanged: (v) =>
              setState(() => _area = area.copyWith(eyeContact: v)),
        ),
        const SizedBox(height: AppSpacing.sm),
        _multilineField(
          label: t.pragmaticsTopicMaintenance,
          initialValue: area.topicMaintenance,
          onChanged: (v) =>
              setState(() => _area = area.copyWith(topicMaintenance: v)),
        ),
        const SizedBox(height: AppSpacing.sm),
        _multilineField(
          label: t.pragmaticsNonLiteral,
          initialValue: area.nonLiteralLanguage,
          onChanged: (v) =>
              setState(() => _area = area.copyWith(nonLiteralLanguage: v)),
        ),
        const SizedBox(height: AppSpacing.sm),
        _multilineField(
          label: t.pragmaticsContextAdjustment,
          initialValue: area.contextAdjustment,
          onChanged: (v) =>
              setState(() => _area = area.copyWith(contextAdjustment: v)),
        ),
      ];
    }
    return const [];
  }

  // Divide un string separado por comas en lista de strings limpios, descartando entradas
  // vacias y espacios colgantes. Centraliza la logica para que todos los campos tipo CSV se
  // comporten igual.
  List<String> _splitCsv(String? raw) {
    if (raw == null || raw.trim().isEmpty) return const [];
    return raw
        .split(',')
        .map((e) => e.trim())
        .where((e) => e.isNotEmpty)
        .toList();
  }

  // Devuelve una nueva version del area con los campos base indicados actualizados. Mantiene
  // el tipo especifico del area (speech, voice, etc.) para que el consumidor pueda hacer cast.
  ExploredAreaBase _copyBase({
    bool? enabled,
    NotAssessedReason? notAssessedReason,
    String? notAssessedDetails,
    String? narrative,
    AssessmentSeverity? severity,
    bool? requiresSpecializedFollowUp,
    String? followUpNotes,
    bool clearSeverity = false,
    bool clearNarrative = false,
    bool clearFollowUpNotes = false,
    bool clearNotAssessedReason = false,
    bool clearNotAssessedDetails = false,
  }) {
    final area = _area;
    if (area is SpeechArea) {
      return area.copyWith(
        enabled: enabled,
        notAssessedReason: clearNotAssessedReason ? null : notAssessedReason,
        notAssessedDetails: clearNotAssessedDetails ? null : notAssessedDetails,
        narrative: clearNarrative ? null : narrative,
        severity: clearSeverity ? null : severity,
        requiresSpecializedFollowUp: requiresSpecializedFollowUp,
        followUpNotes: clearFollowUpNotes ? null : followUpNotes,
      );
    }
    if (area is LanguageComprehensionArea) {
      return area.copyWith(
        enabled: enabled,
        notAssessedReason: clearNotAssessedReason ? null : notAssessedReason,
        notAssessedDetails: clearNotAssessedDetails ? null : notAssessedDetails,
        narrative: clearNarrative ? null : narrative,
        severity: clearSeverity ? null : severity,
        requiresSpecializedFollowUp: requiresSpecializedFollowUp,
        followUpNotes: clearFollowUpNotes ? null : followUpNotes,
      );
    }
    if (area is LanguageExpressionArea) {
      return area.copyWith(
        enabled: enabled,
        notAssessedReason: clearNotAssessedReason ? null : notAssessedReason,
        notAssessedDetails: clearNotAssessedDetails ? null : notAssessedDetails,
        narrative: clearNarrative ? null : narrative,
        severity: clearSeverity ? null : severity,
        requiresSpecializedFollowUp: requiresSpecializedFollowUp,
        followUpNotes: clearFollowUpNotes ? null : followUpNotes,
      );
    }
    if (area is ReadingWritingArea) {
      return area.copyWith(
        enabled: enabled,
        notAssessedReason: clearNotAssessedReason ? null : notAssessedReason,
        notAssessedDetails: clearNotAssessedDetails ? null : notAssessedDetails,
        narrative: clearNarrative ? null : narrative,
        severity: clearSeverity ? null : severity,
        requiresSpecializedFollowUp: requiresSpecializedFollowUp,
        followUpNotes: clearFollowUpNotes ? null : followUpNotes,
      );
    }
    if (area is VoiceArea) {
      return area.copyWith(
        enabled: enabled,
        notAssessedReason: clearNotAssessedReason ? null : notAssessedReason,
        notAssessedDetails: clearNotAssessedDetails ? null : notAssessedDetails,
        narrative: clearNarrative ? null : narrative,
        severity: clearSeverity ? null : severity,
        requiresSpecializedFollowUp: requiresSpecializedFollowUp,
        followUpNotes: clearFollowUpNotes ? null : followUpNotes,
      );
    }
    if (area is SwallowingArea) {
      return area.copyWith(
        enabled: enabled,
        notAssessedReason: clearNotAssessedReason ? null : notAssessedReason,
        notAssessedDetails: clearNotAssessedDetails ? null : notAssessedDetails,
        narrative: clearNarrative ? null : narrative,
        severity: clearSeverity ? null : severity,
        requiresSpecializedFollowUp: requiresSpecializedFollowUp,
        followUpNotes: clearFollowUpNotes ? null : followUpNotes,
      );
    }
    if (area is HearingArea) {
      return area.copyWith(
        enabled: enabled,
        notAssessedReason: clearNotAssessedReason ? null : notAssessedReason,
        notAssessedDetails: clearNotAssessedDetails ? null : notAssessedDetails,
        narrative: clearNarrative ? null : narrative,
        severity: clearSeverity ? null : severity,
        requiresSpecializedFollowUp: requiresSpecializedFollowUp,
        followUpNotes: clearFollowUpNotes ? null : followUpNotes,
      );
    }
    if (area is PragmaticsArea) {
      return area.copyWith(
        enabled: enabled,
        notAssessedReason: clearNotAssessedReason ? null : notAssessedReason,
        notAssessedDetails: clearNotAssessedDetails ? null : notAssessedDetails,
        narrative: clearNarrative ? null : narrative,
        severity: clearSeverity ? null : severity,
        requiresSpecializedFollowUp: requiresSpecializedFollowUp,
        followUpNotes: clearFollowUpNotes ? null : followUpNotes,
      );
    }
    return area;
  }

  // Campo de texto multilinea reusable. Idntico al patron usado en el bloque de anamnesis.
  Widget _multilineField({
    String? label,
    required String? initialValue,
    required ValueChanged<String?> onChanged,
  }) {
    return TextFormField(
      initialValue: initialValue ?? '',
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
      ),
      minLines: 3,
      maxLines: null,
      keyboardType: TextInputType.multiline,
      onChanged: (v) => onChanged(v.isEmpty ? null : v),
    );
  }

  // Campo numerico que solo acepta enteros no negativos. Rechaza en tiempo real cualquier
  // caracter no digito y cualquier valor que supere el maximo permitido, revirtiendo al estado
  // anterior y avisando al usuario con un SnackBar para que el valor mostrado y el valor
  // interno siempre coincidan. Si maxValue esta definido se muestra un helper text con el
  // rango permitido.
  Widget _numberField({
    required String label,
    required int? initialValue,
    required ValueChanged<int?> onChanged,
    int? maxValue,
  }) {
    return TextFormField(
      initialValue: initialValue?.toString() ?? '',
      decoration: InputDecoration(
        labelText: label,
        helperText: maxValue != null ? 'Entre 0 y $maxValue' : null,
        border: const OutlineInputBorder(),
      ),
      keyboardType: TextInputType.number,
      inputFormatters: [
        _RejectNonDigitsFormatter(onRejected: _notifyNumericOnly),
        if (maxValue != null)
          _MaxValueFormatter(
            maxValue: maxValue,
            onRejected: () => _notifyMaxValueExceeded(maxValue),
          ),
      ],
      onChanged: (v) {
        if (v.isEmpty) {
          onChanged(null);
          return;
        }
        onChanged(int.tryParse(v));
      },
    );
  }

  // Marca de la ultima vez que se mostro el aviso de "valor fuera de rango", para no inundar
  // la pantalla con SnackBars si el usuario mantiene pulsada una tecla.
  DateTime? _lastMaxValueWarningAt;

  // Muestra un SnackBar breve avisando de que el valor supera el maximo permitido. Usa el
  // mismo throttle de dos segundos que el aviso de "solo numeros" para no acumular avisos.
  void _notifyMaxValueExceeded(int maxValue) {
    final now = DateTime.now();
    final last = _lastMaxValueWarningAt;
    if (last != null && now.difference(last) < const Duration(seconds: 2)) {
      return;
    }
    _lastMaxValueWarningAt = now;

    if (!mounted) return;
    final messenger = ScaffoldMessenger.of(context);
    messenger.removeCurrentSnackBar();
    messenger.showSnackBar(
      SnackBar(
        content: Text(
          AppLocalizations.of(context)!.numericFieldMaxValue(maxValue),
        ),
        duration: const Duration(milliseconds: 1600),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  // Marca de la ultima vez que se mostro el aviso de "solo numeros", para no inundar la
  // pantalla con SnackBars si el usuario mantiene pulsada una letra o pega un texto largo.
  DateTime? _lastNumericWarningAt;

  // Muestra un SnackBar breve avisando de que el campo solo acepta numeros, con throttle de
  // dos segundos para evitar repeticion molesta. Usado por el formatter que rechaza no digitos.
  void _notifyNumericOnly() {
    final now = DateTime.now();
    final last = _lastNumericWarningAt;
    if (last != null && now.difference(last) < const Duration(seconds: 2)) {
      return;
    }
    _lastNumericWarningAt = now;

    if (!mounted) return;
    final messenger = ScaffoldMessenger.of(context);
    messenger.removeCurrentSnackBar();
    messenger.showSnackBar(
      SnackBar(
        content: Text(AppLocalizations.of(context)!.numericFieldOnlyDigits),
        duration: const Duration(milliseconds: 1600),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  // Etiqueta destacada para introducir una seccion dentro del formulario, con el mismo estilo
  // usado en la pantalla de anamnesis para coherencia.
  Widget _sectionLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.xs),
      child: Text(
        text,
        style: AppTextStyles.body.copyWith(fontWeight: FontWeight.w700),
      ),
    );
  }

  // Devuelve el literal traducido del nombre de cada area.
  String _areaLabel(AppLocalizations t, ExploredAreaKind kind) {
    switch (kind) {
      case ExploredAreaKind.speech:
        return t.exploredAreaSpeech;
      case ExploredAreaKind.languageComprehension:
        return t.exploredAreaLanguageComprehension;
      case ExploredAreaKind.languageExpression:
        return t.exploredAreaLanguageExpression;
      case ExploredAreaKind.readingWriting:
        return t.exploredAreaReadingWriting;
      case ExploredAreaKind.voice:
        return t.exploredAreaVoice;
      case ExploredAreaKind.swallowing:
        return t.exploredAreaSwallowing;
      case ExploredAreaKind.hearing:
        return t.exploredAreaHearing;
      case ExploredAreaKind.pragmatics:
        return t.exploredAreaPragmatics;
    }
  }

  // Devuelve el literal traducido del motivo de no evaluacion.
  String _notAssessedReasonLabel(AppLocalizations t, NotAssessedReason reason) {
    switch (reason) {
      case NotAssessedReason.patientRefused:
        return t.notAssessedPatientRefused;
      case NotAssessedReason.timeConstraints:
        return t.notAssessedTimeConstraints;
      case NotAssessedReason.notApplicable:
        return t.notAssessedNotApplicable;
      case NotAssessedReason.requiresEquipment:
        return t.notAssessedRequiresEquipment;
      case NotAssessedReason.other:
        return t.notAssessedOther;
    }
  }
}

// TextInputFormatter personalizado que rechaza caracteres no numericos como digitsOnly, pero
// invoca un callback cada vez que se detecta un intento con un caracter no valido, para que la
// UI pueda avisar al usuario (por ejemplo, con un SnackBar) en vez de descartar en silencio.
class _RejectNonDigitsFormatter extends TextInputFormatter {
  final VoidCallback onRejected;

  _RejectNonDigitsFormatter({required this.onRejected});

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final filtered = newValue.text.replaceAll(RegExp(r'[^0-9]'), '');
    if (filtered == newValue.text) return newValue;
    onRejected();
    return TextEditingValue(
      text: filtered,
      selection: TextSelection.collapsed(
        offset: filtered.length.clamp(0, filtered.length),
      ),
    );
  }
}

// TextInputFormatter que rechaza cualquier edicion cuyo valor numerico supere el maximo
// permitido, revirtiendo al valor anterior y notificando al llamante para que avise al
// usuario. Asegura que el valor mostrado en el campo y el valor interno siempre coincidan.
class _MaxValueFormatter extends TextInputFormatter {
  final int maxValue;
  final VoidCallback onRejected;

  _MaxValueFormatter({required this.maxValue, required this.onRejected});

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    if (newValue.text.isEmpty) return newValue;
    final parsed = int.tryParse(newValue.text);
    if (parsed == null) return oldValue;
    if (parsed > maxValue) {
      onRejected();
      return oldValue;
    }
    return newValue;
  }
}
