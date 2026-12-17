import 'package:flutter/material.dart';
import 'package:printing/printing.dart';

import '../../../../config/theme/app_spacing.dart';
import '../../../../config/theme/app_text_styles.dart';
import '../../../../core/services/locale_service.dart';
import '../../../../core/services/report_service.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../shared/widgets/app_button.dart';
import '../../../../shared/widgets/app_card.dart';
import '../../../../shared/widgets/language_selector.dart';
import '../../../activities/data/repositories/activity_firestore_repository.dart';
import '../../../patients/domain/models/patient_model.dart';

// Pantalla de seleccion del rango de fechas para generar un informe parcial.
class ReportRangePage extends StatefulWidget {
  final PatientModel patient;

  const ReportRangePage({super.key, required this.patient});

  @override
  State<ReportRangePage> createState() => _ReportRangePageState();
}

class _ReportRangePageState extends State<ReportRangePage> {
  // Almacena la fecha de inicio del rango seleccionado por el logopeda.
  DateTime? _rangeStart;

  // Almacena la fecha de fin del rango seleccionado por el logopeda.
  DateTime? _rangeEnd;

  // Indica si la generacion del informe esta en curso.
  bool _isGenerating = false;

  // Errores inline mostrados bajo cada tarjeta de fecha, en rojo. Se limpian
  // automaticamente al tocar cualquiera de las dos fechas, porque el error de
  // rango invalido afecta a la pareja y una correccion en una puede resolver
  // el estado de la otra sin necesidad de volver a pulsar "Generar".
  String? _startDateError;
  String? _endDateError;

  // Claves globales de cada bloque del formulario para hacer scroll automatico
  // hasta el primer campo con error al pulsar el boton de generar informe.
  final ScrollController _scrollController = ScrollController();
  final GlobalKey _startDateKey = GlobalKey();
  final GlobalKey _endDateKey = GlobalKey();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  // Formatea una fecha al formato DD/MM/YYYY para mostrarla al usuario.
  String _formatDate(DateTime dt) {
    final d = dt.day.toString().padLeft(2, '0');
    final m = dt.month.toString().padLeft(2, '0');
    final y = dt.year.toString();
    return '$d/$m/$y';
  }

  // Limpia los dos errores inline de rango. Se invoca al modificar cualquiera
  // de las dos fechas, ya que un cambio en una puede volver valido el rango
  // completo y tener el otro campo en rojo quedaria desactualizado.
  void _clearRangeErrors() {
    if (_startDateError != null || _endDateError != null) {
      setState(() {
        _startDateError = null;
        _endDateError = null;
      });
    }
  }

  // Hace scroll automatico hasta el primer GlobalKey con un error activo, para
  // que el logopeda vea sin pensar donde esta la primera cosa a corregir.
  void _scrollToFirstError(List<GlobalKey> errorAnchors) {
    for (final key in errorAnchors) {
      final ctx = key.currentContext;
      if (ctx != null) {
        Scrollable.ensureVisible(
          ctx,
          duration: const Duration(milliseconds: 350),
          curve: Curves.easeInOut,
          alignment: 0.1,
        );
        return;
      }
    }
  }

  // Muestra un mensaje breve al usuario en la parte inferior de la pantalla.
  void _showSnack(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  // Abre el calendario para elegir la fecha de inicio del rango. No se permiten
  // fechas futuras porque un informe solo tiene sentido sobre sesiones que ya
  // han ocurrido. Al confirmar, limpia los errores inline existentes.
  Future<void> _pickStartDate() async {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final picked = await showDatePicker(
      context: context,
      initialDate: _rangeStart ?? today,
      firstDate: DateTime(now.year - 5),
      lastDate: today,
    );

    if (picked != null) {
      setState(() {
        _rangeStart = picked;
        // Si la nueva fecha de inicio es posterior a la de fin ya seleccionada,
        // la de fin se descarta para evitar un rango incoherente.
        if (_rangeEnd != null && _rangeEnd!.isBefore(picked)) {
          _rangeEnd = null;
        }
      });
      _clearRangeErrors();
    }
  }

  // Abre el calendario para elegir la fecha de fin del rango. Nunca permite
  // escoger una fecha anterior a la de inicio ni fechas futuras. Si todavia no
  // hay fecha de inicio seleccionada, en lugar de bloquear se marca inline el
  // campo de inicio en rojo y se hace scroll a el para guiar al logopeda.
  Future<void> _pickEndDate() async {
    final t = AppLocalizations.of(context)!;

    if (_rangeStart == null) {
      setState(() {
        _startDateError = t.errorPickStartDateFirst;
      });
      _scrollToFirstError([_startDateKey]);
      return;
    }

    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final picked = await showDatePicker(
      context: context,
      initialDate: _rangeEnd ?? _rangeStart!,
      firstDate: _rangeStart!,
      lastDate: today,
    );

    if (picked != null) {
      setState(() {
        _rangeEnd = picked;
      });
      _clearRangeErrors();
    }
  }

  // Valida el rango, filtra las actividades y abre la previsualizacion del PDF.
  // Reune los errores inline en una sola pasada y hace scroll al primer campo
  // invalido. El caso de "no hay actividades en el rango" se queda como
  // SnackBar porque no es un error de campo (ambas fechas son validas), es un
  // resultado vacio y no procede marcar ningun campo en rojo.
  Future<void> _generateReport() async {
    final t = AppLocalizations.of(context)!;

    String? startDateError;
    String? endDateError;

    if (_rangeStart == null) {
      startDateError = t.errorMissingRangeStart;
    }

    if (_rangeEnd == null) {
      endDateError = t.errorMissingRangeEnd;
    }

    // Si ambas fechas estan informadas pero el rango es incoherente, el error
    // se asigna al campo de fin porque es el que el logopeda puede corregir
    // sin invalidar la fecha de inicio ya elegida.
    if (startDateError == null &&
        endDateError == null &&
        _rangeStart!.isAfter(_rangeEnd!)) {
      endDateError = t.errorInvalidRange;
    }

    final hasAnyError = startDateError != null || endDateError != null;

    if (hasAnyError) {
      setState(() {
        _startDateError = startDateError;
        _endDateError = endDateError;
      });

      final anchors = <GlobalKey>[];
      if (startDateError != null) anchors.add(_startDateKey);
      if (endDateError != null) anchors.add(_endDateKey);

      _scrollToFirstError(anchors);
      _showSnack(t.errorReviewHighlightedFields);
      return;
    }

    // Recupera todas las actividades del paciente desde el repositorio Firestore.
    final allActivities = ActivityFirestoreRepository.instance.activities.value
        .where((a) => a.patientId == widget.patient.id)
        .toList();

    // Filtra las actividades incluidas en el rango seleccionado.
    final startDay = DateTime(
      _rangeStart!.year,
      _rangeStart!.month,
      _rangeStart!.day,
    );
    final endDay = DateTime(
      _rangeEnd!.year,
      _rangeEnd!.month,
      _rangeEnd!.day,
      23,
      59,
      59,
    );

    final filtered = allActivities.where((a) {
      final d = a.appointmentDate;
      return !d.isBefore(startDay) && !d.isAfter(endDay);
    }).toList();

    if (filtered.isEmpty) {
      // Rango valido sin datos: se avisa con SnackBar sin marcar campos en
      // rojo, porque la seleccion es correcta pero no hay nada que informar.
      _showSnack(t.errorNoActivitiesInRange);
      return;
    }

    setState(() {
      _isGenerating = true;
    });

    try {
      // Construye el PDF mediante el servicio de informes.
      final pdfBytes = await ReportService.instance.buildPatientReport(
        patient: widget.patient,
        activities: filtered,
        localeCode: LocaleService.instance.currentLocale.value.languageCode,
        rangeStart: _rangeStart,
        rangeEnd: _rangeEnd,
      );

      if (!mounted) return;

      // Abre la previsualizacion del PDF con opciones de impresion y descarga.
      await Printing.layoutPdf(onLayout: (_) async => pdfBytes);
    } finally {
      if (mounted) {
        setState(() {
          _isGenerating = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final errorColor = Theme.of(context).colorScheme.error;

    return Scaffold(
      appBar: AppBar(
        title: Text(t.rangeReportTitle),
        centerTitle: true,
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: AppSpacing.md),
            child: Center(child: LanguageSelector()),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: ListView(
          controller: _scrollController,
          children: [
            // Muestra el nombre del paciente como contexto del informe.
            Text(widget.patient.fullName, style: AppTextStyles.title),
            const SizedBox(height: AppSpacing.xl),

            // Selector de la fecha de inicio del rango con error inline.
            Container(
              key: _startDateKey,
              child: _DateFieldBlock(
                label: t.rangeStartLabel,
                value: _rangeStart,
                hintText: t.rangePickHint,
                errorText: _startDateError,
                errorColor: errorColor,
                formatDate: _formatDate,
                onTap: _pickStartDate,
              ),
            ),

            const SizedBox(height: AppSpacing.sm),

            // Selector de la fecha de fin del rango con error inline.
            Container(
              key: _endDateKey,
              child: _DateFieldBlock(
                label: t.rangeEndLabel,
                value: _rangeEnd,
                hintText: t.rangePickHint,
                errorText: _endDateError,
                errorColor: errorColor,
                formatDate: _formatDate,
                onTap: _pickEndDate,
              ),
            ),

            const SizedBox(height: AppSpacing.xl),

            // Boton de generacion con estado de carga durante la creacion del PDF.
            AppButton(
              label: t.generateReport,
              isLoading: _isGenerating,
              onPressed: _isGenerating ? null : _generateReport,
            ),
          ],
        ),
      ),
    );
  }
}

// Bloque reutilizable que une una AppCard pulsable con su mensaje de error
// inline debajo, para que las dos tarjetas de fecha compartan exactamente la
// misma estructura visual y el borde rojo aparezca solo cuando hay error.
class _DateFieldBlock extends StatelessWidget {
  final String label;
  final DateTime? value;
  final String hintText;
  final String? errorText;
  final Color errorColor;
  final String Function(DateTime) formatDate;
  final VoidCallback onTap;

  const _DateFieldBlock({
    required this.label,
    required this.value,
    required this.hintText,
    required this.errorText,
    required this.errorColor,
    required this.formatDate,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final hasError = errorText != null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppCard(
          borderColor: hasError ? errorColor : null,
          child: ListTile(
            leading: const Icon(Icons.calendar_today),
            title: Text(label, style: AppTextStyles.body),
            subtitle: Text(
              value == null ? hintText : formatDate(value!),
              style: AppTextStyles.bodySecondary,
            ),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: onTap,
          ),
        ),
        if (hasError)
          Padding(
            padding: const EdgeInsets.only(left: AppSpacing.md, top: 2),
            child: Text(
              errorText!,
              style: TextStyle(color: errorColor, fontSize: 12),
            ),
          ),
      ],
    );
  }
}
