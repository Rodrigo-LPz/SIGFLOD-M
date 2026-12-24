import 'package:flutter/material.dart';

import '../../../../../config/theme/app_spacing.dart';
import '../../../../../config/theme/app_text_styles.dart';
import '../../../../../l10n/app_localizations.dart';
import '../../../../../shared/widgets/explored_area_card.dart';
import '../../../../patients/domain/models/patient_model.dart';
import '../../../domain/models/assessment_model.dart';
import '../../../domain/models/explored_area_base.dart';
import '../../../domain/models/explored_area_enums.dart';
import '../../../domain/models/explored_areas.dart';
import '../../../domain/models/explored_areas_data.dart';
import 'explored_area_detail_page.dart';

// Bloque 3 del wizard de evaluacion diagnostica: areas exploradas. Pinta un grid responsive
// de 8 tarjetas, una por area, y delega la edicion de cada una en ExploredAreaDetailPage. Al
// volver, actualiza su copia local de ExploredAreasData y notifica al wizard para que el
// auto-guardado la persista.
class ExploredAreasBlockPage extends StatefulWidget {
  final PatientModel patient;
  final AssessmentModel assessment;
  final ValueChanged<AssessmentModel>? onAssessmentChanged;

  const ExploredAreasBlockPage({
    super.key,
    required this.patient,
    required this.assessment,
    this.onAssessmentChanged,
  });

  @override
  State<ExploredAreasBlockPage> createState() => _ExploredAreasBlockPageState();
}

class _ExploredAreasBlockPageState extends State<ExploredAreasBlockPage> {
  // Estado local del contenedor de areas exploradas, inicializado con el que trae la
  // evaluacion y actualizado tras cada edicion individual de una area.
  late ExploredAreasData _data;

  @override
  void initState() {
    super.initState();
    _data = widget.assessment.exploredAreas;
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _buildSummary(t),
          const SizedBox(height: AppSpacing.md),
          LayoutBuilder(
            builder: (context, constraints) {
              final crossAxisCount = _resolveColumnCount(constraints.maxWidth);
              return GridView.count(
                crossAxisCount: crossAxisCount,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisSpacing: AppSpacing.sm,
                mainAxisSpacing: AppSpacing.sm,
                childAspectRatio: 2.4,
                children: [
                  for (final kind in ExploredAreaKind.values)
                    ExploredAreaCard(
                      kind: kind,
                      enabled: _areaByKind(kind).enabled,
                      severity: _areaByKind(kind).severity,
                      onTap: () => _openAreaDetail(kind),
                    ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  // Resumen superior con el nombre del paciente y cuantas areas estan activas, para dar
  // contexto rapido al entrar al bloque.
  Widget _buildSummary(AppLocalizations t) {
    final activeCount = _data.enabledCount;
    final total = ExploredAreaKind.values.length;

    return Container(
      padding: const EdgeInsets.all(AppSpacing.sm),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '${widget.patient.name} ${widget.patient.surname}',
            style: AppTextStyles.body.copyWith(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 2),
          Text(
            t.exploredAreasSummary(activeCount, total),
            style: AppTextStyles.bodySecondary,
          ),
        ],
      ),
    );
  }

  // Decide cuantas columnas del grid caben segun el ancho disponible: 2 en estrecho, 3 en
  // tablet, 4 en desktop. El ratio de aspecto se ajusta en el GridView para evitar tarjetas
  // demasiado altas.
  int _resolveColumnCount(double width) {
    if (width >= 1100) return 4;
    if (width >= 700) return 3;
    return 2;
  }

  // Devuelve la instancia de area correspondiente al kind, para leer sus campos base (enabled
  // y severity) sin repetir el switch en cada lugar.
  ExploredAreaBase _areaByKind(ExploredAreaKind kind) {
    switch (kind) {
      case ExploredAreaKind.speech:
        return _data.speech;
      case ExploredAreaKind.languageComprehension:
        return _data.languageComprehension;
      case ExploredAreaKind.languageExpression:
        return _data.languageExpression;
      case ExploredAreaKind.readingWriting:
        return _data.readingWriting;
      case ExploredAreaKind.voice:
        return _data.voice;
      case ExploredAreaKind.swallowing:
        return _data.swallowing;
      case ExploredAreaKind.hearing:
        return _data.hearing;
      case ExploredAreaKind.pragmatics:
        return _data.pragmatics;
    }
  }

  // Abre el detalle del area indicada y espera a que vuelva con la version editada. Si el
  // usuario confirma cambios, se aplican al contenedor local y se notifica al wizard para
  // que el auto-guardado los persista.
  Future<void> _openAreaDetail(ExploredAreaKind kind) async {
    final result = await Navigator.push<ExploredAreaBase>(
      context,
      MaterialPageRoute(
        builder: (context) =>
            ExploredAreaDetailPage(kind: kind, area: _areaByKind(kind)),
      ),
    );

    if (result == null || !mounted) return;
    setState(() => _data = _replaceArea(kind, result));
    _notifyChange();
  }

  // Devuelve un nuevo ExploredAreasData con el area del kind indicada reemplazada por la nueva
  // version. Cada kind requiere un cast al tipo especifico porque los campos son tipados.
  ExploredAreasData _replaceArea(ExploredAreaKind kind, ExploredAreaBase area) {
    switch (kind) {
      case ExploredAreaKind.speech:
        return _data.copyWith(speech: area as SpeechArea);
      case ExploredAreaKind.languageComprehension:
        return _data.copyWith(
          languageComprehension: area as LanguageComprehensionArea,
        );
      case ExploredAreaKind.languageExpression:
        return _data.copyWith(
          languageExpression: area as LanguageExpressionArea,
        );
      case ExploredAreaKind.readingWriting:
        return _data.copyWith(readingWriting: area as ReadingWritingArea);
      case ExploredAreaKind.voice:
        return _data.copyWith(voice: area as VoiceArea);
      case ExploredAreaKind.swallowing:
        return _data.copyWith(swallowing: area as SwallowingArea);
      case ExploredAreaKind.hearing:
        return _data.copyWith(hearing: area as HearingArea);
      case ExploredAreaKind.pragmatics:
        return _data.copyWith(pragmatics: area as PragmaticsArea);
    }
  }

  // Centraliza las notificaciones de cambio hacia arriba: toma el ultimo _data, lo pega en el
  // AssessmentModel y se lo pasa al wizard, que a su vez lo entrega al auto-guardado.
  void _notifyChange() {
    final updated = widget.assessment.copyWith(exploredAreas: _data);
    widget.onAssessmentChanged?.call(updated);
  }
}
