import 'package:flutter/material.dart';

import '../../../../../../config/theme/app_spacing.dart';
import '../../../../../../config/theme/app_text_styles.dart';
import '../../../../../../core/routes/app_routes.dart';
import '../../../../../../l10n/app_localizations.dart';
import '../../../../../../shared/widgets/app_button.dart';
import '../../../../../../shared/widgets/app_card.dart';
import '../../../../../../shared/widgets/language_selector.dart';

// Pantalla del wizard donde el logopeda configura los ajustes funcionales de una plantilla Personalizada. Como este tipo actúa como comodín flexible del sistema, expone la totalidad de los ajustes disponibles para que el logopeda decida libremente qué mecánicas activa en cada plantilla. Recibe el mapa de datos acumulado por el wizard hasta este momento y lo enriquece con los ajustes seleccionados antes de avanzar a la pantalla de previsualización final donde se persistirá la plantilla completa.
class CustomSettingsPage extends StatefulWidget {
  const CustomSettingsPage({super.key});

  @override
  State<CustomSettingsPage> createState() => _CustomSettingsPageState();
}

class _CustomSettingsPageState extends State<CustomSettingsPage> {
  // Datos generales y contenido recibidos desde las pantallas anteriores.
  Map<String, dynamic> _wizardData = {};

  // Ajustes actualmente editables en pantalla con valores por defecto sensatos.
  int _repetitions = 3;
  int _timeLimitMinutes = 5;
  bool _guidedMode = true;
  bool _soundsEnabled = true;
  bool _feedbackEnabled = true;
  bool _positiveReinforcementEnabled = true;

  // Evita procesar los argumentos más de una vez por instancia.
  bool _isInitialized = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    if (!_isInitialized) {
      final args = ModalRoute.of(context)?.settings.arguments;

      if (args is Map<String, dynamic>) {
        _wizardData = Map<String, dynamic>.from(args);

        // Recupera los ajustes previos si el logopeda ha vuelto desde un paso posterior.
        _repetitions = args['repetitions'] as int? ?? _repetitions;
        _timeLimitMinutes =
            args['timeLimitMinutes'] as int? ?? _timeLimitMinutes;
        _guidedMode = args['guidedMode'] as bool? ?? _guidedMode;
        _soundsEnabled = args['soundsEnabled'] as bool? ?? _soundsEnabled;
        _feedbackEnabled = args['feedbackEnabled'] as bool? ?? _feedbackEnabled;
        _positiveReinforcementEnabled =
            args['positiveReinforcementEnabled'] as bool? ??
            _positiveReinforcementEnabled;
      }

      _isInitialized = true;
    }
  }

  // Enriquece el mapa del wizard con los ajustes actuales y avanza al preview.
  void _continueToPreview() {
    final updatedWizardData = Map<String, dynamic>.from(_wizardData)
      ..['repetitions'] = _repetitions
      ..['timeLimitMinutes'] = _timeLimitMinutes
      ..['guidedMode'] = _guidedMode
      ..['soundsEnabled'] = _soundsEnabled
      ..['feedbackEnabled'] = _feedbackEnabled
      ..['positiveReinforcementEnabled'] = _positiveReinforcementEnabled;

    Navigator.pushNamed(
      context,
      AppRoutes.wizardPreview,
      arguments: updatedWizardData,
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text(t.finalSettingsTitle),
        centerTitle: true,
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: AppSpacing.md),
            child: Center(child: LanguageSelector()),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: ListView(
          children: [
            const SizedBox(height: AppSpacing.sm),

            _CounterSetting(
              title: t.repetitionsSetting,
              value: _repetitions,
              onDecrement: () {
                if (_repetitions > 1) {
                  setState(() => _repetitions--);
                }
              },
              onIncrement: () {
                if (_repetitions < 99) {
                  setState(() => _repetitions++);
                }
              },
            ),

            const SizedBox(height: AppSpacing.md),

            _CounterSetting(
              title: t.timeLimitSetting,
              value: _timeLimitMinutes,
              onDecrement: () {
                if (_timeLimitMinutes > 1) {
                  setState(() => _timeLimitMinutes--);
                }
              },
              onIncrement: () {
                if (_timeLimitMinutes < 99) {
                  setState(() => _timeLimitMinutes++);
                }
              },
            ),

            const SizedBox(height: AppSpacing.md),

            _SwitchSetting(
              title: t.guidedModeSetting,
              value: _guidedMode,
              onChanged: (value) => setState(() => _guidedMode = value),
            ),

            const SizedBox(height: AppSpacing.sm),

            _SwitchSetting(
              title: t.soundsSetting,
              value: _soundsEnabled,
              onChanged: (value) => setState(() => _soundsEnabled = value),
            ),

            const SizedBox(height: AppSpacing.sm),

            _SwitchSetting(
              title: t.feedbackSetting,
              value: _feedbackEnabled,
              onChanged: (value) => setState(() => _feedbackEnabled = value),
            ),

            const SizedBox(height: AppSpacing.sm),

            _SwitchSetting(
              title: t.positiveReinforcementSetting,
              value: _positiveReinforcementEnabled,
              onChanged: (value) =>
                  setState(() => _positiveReinforcementEnabled = value),
            ),

            const SizedBox(height: AppSpacing.xl),

            AppButton(label: t.previewButton, onPressed: _continueToPreview),
          ],
        ),
      ),
    );
  }
}

// Ajuste numérico reutilizable con controles de incremento y decremento.
class _CounterSetting extends StatelessWidget {
  final String title;
  final int value;
  final VoidCallback onDecrement;
  final VoidCallback onIncrement;

  const _CounterSetting({
    required this.title,
    required this.value,
    required this.onDecrement,
    required this.onIncrement,
  });

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.sm,
      ),
      child: Row(
        children: [
          Expanded(child: Text(title, style: AppTextStyles.body)),
          IconButton(
            onPressed: onDecrement,
            icon: const Icon(Icons.remove_circle_outline),
          ),
          SizedBox(
            width: 32,
            child: Center(child: Text('$value', style: AppTextStyles.title)),
          ),
          IconButton(
            onPressed: onIncrement,
            icon: const Icon(Icons.add_circle_outline),
          ),
        ],
      ),
    );
  }
}

// Ajuste booleano reutilizable con interruptor de activación o desactivación.
class _SwitchSetting extends StatelessWidget {
  final String title;
  final bool value;
  final ValueChanged<bool> onChanged;

  const _SwitchSetting({
    required this.title,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.xs,
      ),
      child: Row(
        children: [
          Expanded(child: Text(title, style: AppTextStyles.body)),
          Switch(value: value, onChanged: onChanged),
        ],
      ),
    );
  }
}
