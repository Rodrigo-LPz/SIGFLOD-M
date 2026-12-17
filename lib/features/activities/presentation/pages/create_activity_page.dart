import 'package:flutter/material.dart';

import '../../../../config/theme/app_spacing.dart';
import '../../../../config/theme/app_text_styles.dart';
import '../../../../core/routes/app_routes.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../shared/widgets/app_button.dart';
import '../../../../shared/widgets/app_card.dart';
import '../../../../shared/widgets/language_selector.dart';
import '../../data/repositories/activity_firestore_repository.dart';
import '../../domain/models/activity_model.dart';
import '../../../patients/domain/models/patient_model.dart';
import '../../../patients/presentation/pages/patients_list_page.dart';
import '../../../templates/domain/models/template_model.dart';
import '../../../templates/presentation/pages/templates_page.dart';

// Pantalla de configuración y registro de una nueva actividad.
class CreateActivityPage extends StatefulWidget {
  // Paciente preseleccionado si se llega desde la ficha del paciente.
  final PatientModel? initialPatient;

  // Plantilla preseleccionada si se llega desde el dashboard o las plantillas.
  final TemplateModel? initialTemplate;

  const CreateActivityPage({
    super.key,
    this.initialPatient,
    this.initialTemplate,
  });

  @override
  State<CreateActivityPage> createState() => _CreateActivityPageState();
}

class _CreateActivityPageState extends State<CreateActivityPage> {
  // Almacena el paciente actualmente seleccionado.
  PatientModel? _selectedPatient;

  // Almacena la plantilla actualmente seleccionada.
  TemplateModel? _selectedTemplate;

  // Indica si el paciente asistió finalmente a la sesión.
  bool _attended = true;

  // Almacena la fecha programada de la cita seleccionada por el logopeda.
  DateTime? _appointmentDate;

  // Almacena la hora de inicio de la cita seleccionada por el logopeda.
  TimeOfDay? _startTime;

  // Almacena la hora de fin de la cita seleccionada por el logopeda.
  TimeOfDay? _endTime;

  // Errores inline mostrados bajo cada tarjeta del formulario, en rojo. Se
  // limpian automaticamente al modificar el valor correspondiente. El par de
  // horas (inicio y fin) comparte ciclo de limpieza porque una correccion en
  // una puede resolver el conflicto de rango horario con la otra.
  String? _patientError;
  String? _appointmentDateError;
  String? _startTimeError;
  String? _endTimeError;
  String? _templateError;

  // Claves globales de cada bloque del formulario para el scroll automatico
  // hasta el primer campo con error al pulsar el boton principal.
  final ScrollController _scrollController = ScrollController();
  final GlobalKey _patientKey = GlobalKey();
  final GlobalKey _appointmentDateKey = GlobalKey();
  final GlobalKey _startTimeKey = GlobalKey();
  final GlobalKey _endTimeKey = GlobalKey();
  final GlobalKey _templateKey = GlobalKey();

  // TODO: MIGRACION_PLANTILLAS — Los ajustes de la actividad (repeticiones,
  // tiempo límite, modo guiado) están temporalmente fijados a valores por
  // defecto mientras se completa la migración al nuevo sistema de plantillas.
  // En el punto 5 del plan, cada tipo de plantilla tendrá su propio flujo de
  // registro de actividad con los ajustes específicos que correspondan.
  static const int _defaultRepetitions = 3;
  static const int _defaultTimeLimitMinutes = 5;
  static const bool _defaultGuidedMode = true;

  // Almacena la referencia al repositorio Firestore de actividades.
  final ActivityFirestoreRepository _activityRepository =
      ActivityFirestoreRepository.instance;

  @override
  void initState() {
    super.initState();

    // Inicializa el paciente y la plantilla con los valores recibidos si existen.
    _selectedPatient = widget.initialPatient;
    _selectedTemplate = widget.initialTemplate;
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  // Formatea una hora del día al formato HH:mm de dos dígitos.
  String _formatTime(TimeOfDay time) {
    final h = time.hour.toString().padLeft(2, '0');
    final m = time.minute.toString().padLeft(2, '0');
    return '$h:$m';
  }

  // Formatea una fecha al formato DD/MM/YYYY para mostrarla al usuario.
  String _formatDate(DateTime date) {
    final d = date.day.toString().padLeft(2, '0');
    final m = date.month.toString().padLeft(2, '0');
    final y = date.year.toString();
    return '$d/$m/$y';
  }

  // Limpia el error inline del paciente al elegir uno nuevo.
  void _clearPatientError() {
    if (_patientError != null) {
      setState(() => _patientError = null);
    }
  }

  // Limpia el error inline de la fecha al elegir una nueva.
  void _clearAppointmentDateError() {
    if (_appointmentDateError != null) {
      setState(() => _appointmentDateError = null);
    }
  }

  // Limpia conjuntamente los errores inline de hora de inicio y hora de fin.
  // Se usa al modificar cualquiera de las dos horas porque un cambio en una
  // puede volver valido el rango horario completo y dejar activo el rojo en
  // la otra seria incoherente con el estado real del formulario.
  void _clearTimeErrors() {
    if (_startTimeError != null || _endTimeError != null) {
      setState(() {
        _startTimeError = null;
        _endTimeError = null;
      });
    }
  }

  // Limpia el error inline de la plantilla al elegir una nueva.
  void _clearTemplateError() {
    if (_templateError != null) {
      setState(() => _templateError = null);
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

  // Abre el selector de pacientes y actualiza el paciente seleccionado.
  Future<void> _selectPatient() async {
    final result = await Navigator.push<PatientModel>(
      context,
      MaterialPageRoute(
        builder: (context) => const PatientsListPage(selectionMode: true),
      ),
    );

    if (result != null) {
      setState(() {
        _selectedPatient = result;
      });
      _clearPatientError();
    }
  }

  // Abre el selector de plantillas y actualiza la plantilla seleccionada.
  Future<void> _selectTemplate() async {
    final result = await Navigator.push<TemplateModel>(
      context,
      MaterialPageRoute(
        builder: (context) => const TemplatesPage(selectionMode: true),
      ),
    );

    if (result != null) {
      setState(() {
        _selectedTemplate = result;
      });
      _clearTemplateError();
    }
  }

  // Abre el calendario para que el logopeda elija la fecha de la cita.
  // El selector no permite escoger fechas futuras porque no tiene sentido
  // clinico registrar la asistencia o ausencia de una sesion que todavia no
  // ha ocurrido.
  Future<void> _pickAppointmentDate() async {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final picked = await showDatePicker(
      context: context,
      initialDate: _appointmentDate ?? today,
      firstDate: DateTime(now.year - 2),
      lastDate: today,
    );

    if (picked != null) {
      setState(() {
        _appointmentDate = picked;
      });
      _clearAppointmentDateError();
    }
  }

  // Abre el selector horario para escoger la hora de inicio de la cita. Si la
  // nueva hora es posterior o igual a la hora de fin ya seleccionada, la hora
  // de fin se descarta para evitar un horario incoherente. Es el mismo criterio
  // que ya se aplica a las fechas en la pantalla de informe por rango.
  Future<void> _pickStartTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: _startTime ?? const TimeOfDay(hour: 9, minute: 0),
    );

    if (picked != null) {
      setState(() {
        _startTime = picked;
        if (_endTime != null) {
          final newStartMinutes = picked.hour * 60 + picked.minute;
          final endMinutes = _endTime!.hour * 60 + _endTime!.minute;
          if (newStartMinutes >= endMinutes) {
            _endTime = null;
          }
        }
      });
      _clearTimeErrors();
    }
  }

  // Abre el selector horario para escoger la hora de fin de la cita. Si no hay
  // hora de inicio aun, se marca inline el campo de inicio en rojo y se hace
  // scroll a el, igual que hace la pantalla de informe por rango con la fecha
  // "Desde". Al confirmar una hora, si no es posterior a la hora de inicio se
  // rechaza con un mensaje inline que indica a partir de que hora es valida,
  // sin molestar con un dialogo modal.
  Future<void> _pickEndTime() async {
    final t = AppLocalizations.of(context)!;

    if (_startTime == null) {
      setState(() {
        _startTimeError = t.errorPickStartTimeFirst;
      });
      _scrollToFirstError([_startTimeKey]);
      return;
    }

    final picked = await showTimePicker(
      context: context,
      initialTime:
          _endTime ?? _startTime!.replacing(hour: (_startTime!.hour + 1) % 24),
    );

    if (picked != null) {
      final startMinutes = _startTime!.hour * 60 + _startTime!.minute;
      final pickedMinutes = picked.hour * 60 + picked.minute;

      if (pickedMinutes <= startMinutes) {
        setState(() {
          _endTimeError = t.errorEndTimeMustBeAfter(_formatTime(_startTime!));
        });
        _scrollToFirstError([_endTimeKey]);
        return;
      }

      setState(() {
        _endTime = picked;
      });
      _clearTimeErrors();
    }
  }

  // Valida, persiste la actividad o ausencia y abre la previsualizacion si
  // procede. Reune los errores inline en una sola pasada y hace scroll al
  // primer campo invalido. La comprobacion de plantilla solo se evalua cuando
  // el paciente asistio, porque en caso de ausencia la plantilla es opcional.
  Future<void> _submit() async {
    final t = AppLocalizations.of(context)!;

    String? patientError;
    String? appointmentDateError;
    String? startTimeError;
    String? endTimeError;
    String? templateError;

    if (_selectedPatient == null) {
      patientError = t.errorSelectPatient;
    }

    if (_appointmentDate == null) {
      appointmentDateError = t.errorMissingAppointmentDate;
    }

    if (_startTime == null) {
      startTimeError = t.errorMissingStartTime;
    }

    if (_endTime == null) {
      endTimeError = t.errorMissingEndTime;
    }

    // Comprobacion de rango horario solo si ambas horas estan informadas, y el
    // error se asigna al campo de fin porque es el que el logopeda puede
    // corregir sin invalidar la hora de inicio ya elegida. El mensaje nombra
    // la hora de inicio concreta para que el usuario sepa a partir de cuando
    // puede escoger sin tener que acordarse del valor.
    if (startTimeError == null && endTimeError == null) {
      final startMinutes = _startTime!.hour * 60 + _startTime!.minute;
      final endMinutes = _endTime!.hour * 60 + _endTime!.minute;

      if (startMinutes >= endMinutes) {
        endTimeError = t.errorEndTimeMustBeAfter(_formatTime(_startTime!));
      }
    }

    // La plantilla solo es obligatoria cuando el paciente asistio a la sesion.
    if (_attended && _selectedTemplate == null) {
      templateError = t.errorSelectTemplate;
    }

    final hasAnyError =
        patientError != null ||
        appointmentDateError != null ||
        startTimeError != null ||
        endTimeError != null ||
        templateError != null;

    if (hasAnyError) {
      setState(() {
        _patientError = patientError;
        _appointmentDateError = appointmentDateError;
        _startTimeError = startTimeError;
        _endTimeError = endTimeError;
        _templateError = templateError;
      });

      // Orden de los anchors segun el orden visual de las tarjetas en pantalla,
      // para que el scroll aterrice siempre en la primera cosa a corregir.
      final anchors = <GlobalKey>[];
      if (patientError != null) anchors.add(_patientKey);
      if (appointmentDateError != null) anchors.add(_appointmentDateKey);
      if (startTimeError != null) anchors.add(_startTimeKey);
      if (endTimeError != null) anchors.add(_endTimeKey);
      if (templateError != null) anchors.add(_templateKey);

      _scrollToFirstError(anchors);
      _showSnack(t.errorReviewHighlightedFields);
      return;
    }

    final activity = ActivityModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      patientId: _selectedPatient!.id,
      patientName: _selectedPatient!.fullName,
      templateId: _attended ? _selectedTemplate!.id : '',
      templateName: _attended ? _selectedTemplate!.name : '',
      repetitions: _attended ? _defaultRepetitions : 0,
      timeLimitMinutes: _attended ? _defaultTimeLimitMinutes : 0,
      guidedMode: _attended ? _defaultGuidedMode : false,
      createdAt: DateTime.now(),
      attended: _attended,
      appointmentDate: _appointmentDate!,
      startTime: _formatTime(_startTime!),
      endTime: _formatTime(_endTime!),
    );

    await _activityRepository.addActivity(activity);

    if (!mounted) return;

    // Muestra el mensaje correspondiente segun el tipo de registro.
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          _attended
              ? t.activityRegistered(activity.patientName)
              : t.absenceRegistered(activity.patientName),
        ),
      ),
    );

    // Si fue ausencia el flujo termina aqui y volvemos a la pantalla anterior.
    if (!_attended) {
      Navigator.pop(context);
      return;
    }

    // TODO: MIGRACION_PLANTILLAS — La previsualización de actividad pasará a
    // ser específica de cada tipo de plantilla en el punto 5 del plan. Por
    // ahora se delega a la pantalla placeholder de previsualización.
    Navigator.pushNamed(
      context,
      AppRoutes.templatePreview,
      arguments: {'template': _selectedTemplate, 'previewMode': 'activity'},
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final errorColor = Theme.of(context).colorScheme.error;

    return Scaffold(
      appBar: AppBar(
        title: Text(t.registerActivityTitle),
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
            // Seccion de seleccion del paciente.
            _SectionTitle(title: t.patientSection),
            const SizedBox(height: AppSpacing.sm),
            Container(
              key: _patientKey,
              child: _SelectionCard(
                icon: Icons.person,
                title: _selectedPatient?.fullName ?? t.selectPatient,
                subtitle: _selectedPatient?.birthDate ?? t.noneSelectedPatient,
                onTap: _selectPatient,
                errorText: _patientError,
                errorColor: errorColor,
              ),
            ),

            const SizedBox(height: AppSpacing.xl),

            // Seccion de asistencia o ausencia del paciente a la cita.
            _SectionTitle(title: t.attendanceSection),
            const SizedBox(height: AppSpacing.sm),
            AppCard(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: AppSpacing.sm,
                  horizontal: AppSpacing.md,
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: SegmentedButton<bool>(
                        segments: [
                          ButtonSegment<bool>(
                            value: true,
                            label: Text(t.attendedToggle),
                            icon: const Icon(Icons.check_circle_outline),
                          ),
                          ButtonSegment<bool>(
                            value: false,
                            label: Text(t.absentToggle),
                            icon: const Icon(Icons.cancel_outlined),
                          ),
                        ],
                        selected: {_attended},
                        onSelectionChanged: (selection) {
                          setState(() {
                            _attended = selection.first;
                            // Al pasar a ausencia la plantilla deja de ser
                            // obligatoria, asi que limpiamos cualquier error
                            // inline que pudiera estar activo sobre ella.
                            if (!_attended) {
                              _templateError = null;
                            }
                          });
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: AppSpacing.xl),

            // Seccion de fecha y horario programado de la cita.
            _SectionTitle(title: t.appointmentScheduleLabel),
            const SizedBox(height: AppSpacing.sm),
            Container(
              key: _appointmentDateKey,
              child: _SelectionCard(
                icon: Icons.calendar_month,
                title: t.appointmentDateLabel,
                subtitle: _appointmentDate == null
                    ? t.appointmentDateHint
                    : _formatDate(_appointmentDate!),
                onTap: _pickAppointmentDate,
                errorText: _appointmentDateError,
                errorColor: errorColor,
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
            Container(
              key: _startTimeKey,
              child: _SelectionCard(
                icon: Icons.schedule,
                title: t.startTimeLabel,
                subtitle: _startTime == null
                    ? t.selectTimeHint
                    : _formatTime(_startTime!),
                onTap: _pickStartTime,
                errorText: _startTimeError,
                errorColor: errorColor,
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
            Container(
              key: _endTimeKey,
              child: _SelectionCard(
                icon: Icons.schedule,
                title: t.endTimeLabel,
                subtitle: _endTime == null
                    ? t.selectTimeHint
                    : _formatTime(_endTime!),
                onTap: _pickEndTime,
                errorText: _endTimeError,
                errorColor: errorColor,
              ),
            ),

            const SizedBox(height: AppSpacing.xl),

            // Seccion de plantilla solo si el paciente asistio.
            IgnorePointer(
              ignoring: !_attended,
              child: Opacity(
                opacity: _attended ? 1.0 : 0.4,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _SectionTitle(title: t.templateSection),
                    const SizedBox(height: AppSpacing.sm),
                    Container(
                      key: _templateKey,
                      child: _SelectionCard(
                        icon: Icons.description,
                        title: _selectedTemplate?.name ?? t.selectTemplate,
                        subtitle:
                            _selectedTemplate?.objective ??
                            t.noneSelectedTemplate,
                        onTap: _selectTemplate,
                        errorText: _templateError,
                        errorColor: errorColor,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: AppSpacing.xl),

            // Persiste el registro de asistencia o ausencia en Firestore.
            AppButton(
              label: _attended ? t.startActivity : t.registerAbsence,
              onPressed: _submit,
            ),
          ],
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;

  const _SectionTitle({required this.title});

  @override
  Widget build(BuildContext context) {
    return Text(title, style: AppTextStyles.title);
  }
}

// Tarjeta pulsable usada para seleccionar paciente, plantilla, fecha y horas.
// Acepta un errorText opcional que, cuando esta informado, dibuja el borde en
// rojo y anade el mensaje debajo en el mismo color, reutilizando el parametro
// borderColor que ya expone AppCard para mantener la coherencia visual con
// otras pantallas (por ejemplo el informe por rango).
class _SelectionCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;
  final String? errorText;
  final Color errorColor;

  const _SelectionCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
    this.errorText,
    required this.errorColor,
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
            leading: Icon(icon),
            title: Text(title, style: AppTextStyles.body),
            subtitle: Text(subtitle, style: AppTextStyles.bodySecondary),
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
