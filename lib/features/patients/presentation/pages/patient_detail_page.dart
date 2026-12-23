import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:printing/printing.dart';

import '../../../../config/theme/app_spacing.dart';
import '../../../../config/theme/app_text_styles.dart';
import '../../../../core/services/image_service.dart';
import '../../../../core/utils/input_formatters.dart';
import '../../../../core/services/locale_service.dart';
import '../../../../core/services/report_service.dart';
import '../../../../core/services/session_service.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../shared/widgets/app_button.dart';
import '../../../../shared/widgets/app_card.dart';
import '../../../../shared/widgets/language_selector.dart';
import '../../../../shared/widgets/patient_avatar.dart';
import '../../../activities/data/repositories/activity_firestore_repository.dart';
import '../../../activities/domain/models/activity_model.dart';
import '../../../activities/presentation/pages/create_activity_page.dart';
import '../../../assessments/presentation/pages/assessments_list_page.dart'; // ← AÑADIR ESTA
import '../../../invitations/data/repositories/invitation_firestore_repository.dart';
import '../../../reports/presentation/pages/report_range_page.dart';
import '../../data/repositories/patient_firestore_repository.dart';
import '../../domain/models/patient_enums.dart';
import '../../domain/models/patient_model.dart';
import 'create_patient_page.dart';

// Pantalla de detalle completo de un paciente.
class PatientDetailPage extends StatefulWidget {
  final PatientModel patient;

  const PatientDetailPage({super.key, required this.patient});

  @override
  State<PatientDetailPage> createState() => _PatientDetailPageState();
}

class _PatientDetailPageState extends State<PatientDetailPage> {
  // Almacena el paciente actualmente visible en pantalla.
  late PatientModel _patient;

  // Almacena la referencia al repositorio Firestore de actividades.
  final ActivityFirestoreRepository _activityRepository =
      ActivityFirestoreRepository.instance;

  @override
  void initState() {
    super.initState();
    _patient = widget.patient;
  }

  // Abre el formulario de edición y actualiza la ficha local si hubo cambios.
  Future<void> _editPatient() async {
    final result = await Navigator.push<PatientModel>(
      context,
      MaterialPageRoute(
        builder: (context) => CreatePatientPage(initialPatient: _patient),
      ),
    );

    if (result != null) {
      setState(() {
        _patient = result;
      });
    }
  }

  // Abre el registro de actividad con el paciente actual preseleccionado.
  Future<void> _openCreateActivity() async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => CreateActivityPage(initialPatient: _patient),
      ),
    );
  }

  // Genera el informe completo del paciente y abre la previsualización del PDF.
  Future<void> _exportFullReport() async {
    final activities = _activityRepository.activities.value
        .where((a) => a.patientId == _patient.id)
        .toList();

    final pdfBytes = await ReportService.instance.buildPatientReport(
      patient: _patient,
      activities: activities,
      localeCode: LocaleService.instance.currentLocale.value.languageCode,
    );

    if (!mounted) return;

    await Printing.layoutPdf(onLayout: (_) async => pdfBytes);
  }

  // Abre la pantalla de selección de rango para generar un informe parcial.
  Future<void> _exportRangeReport() async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ReportRangePage(patient: _patient),
      ),
    );
  }

  // Abre la pantalla con el historial de evaluaciones diagnósticas del paciente.
  Future<void> _openAssessments() async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => AssessmentsListPage(patient: _patient),
      ),
    );
  }

  // Genera un código de invitación único y lo muestra al logopeda para compartirlo.
  Future<void> _generateInvitationCode() async {
    final t = AppLocalizations.of(context)!;
    final currentUid = SessionService.instance.currentUser.value?.uid;

    if (currentUid == null) return;

    final invitation = await InvitationFirestoreRepository.instance
        .createInvitation(patientId: _patient.id, createdByUid: currentUid);

    if (!mounted) return;

    await showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(t.invitationCodeGeneratedTitle),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(t.invitationCodeGeneratedMessage),
              const SizedBox(height: AppSpacing.lg),
              SelectableText(
                invitation.code,
                textAlign: TextAlign.center,
                style: AppTextStyles.headline,
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () async {
                await Clipboard.setData(ClipboardData(text: invitation.code));
                if (!dialogContext.mounted) return;
                ScaffoldMessenger.of(
                  dialogContext,
                ).showSnackBar(SnackBar(content: Text(t.codeCopiedSnack)));
              },
              child: Text(t.copyCodeAction),
            ),
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: Text(t.continueAction),
            ),
          ],
        );
      },
    );
  }

  // Muestra un diálogo para elegir el origen de la nueva foto del paciente.
  Future<void> _managePatientPhoto() async {
    final t = AppLocalizations.of(context)!;
    final cameraAvailable = ImageService.instance.isCameraAvailable;

    final choice = await showModalBottomSheet<String>(
      context: context,
      builder: (sheetContext) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.all(AppSpacing.md),
                child: Text(t.choosePhotoSource, style: AppTextStyles.title),
              ),
              ListTile(
                leading: const Icon(Icons.photo_library_outlined),
                title: Text(t.photoFromGallery),
                onTap: () => Navigator.pop(sheetContext, 'gallery'),
              ),
              if (cameraAvailable)
                ListTile(
                  leading: const Icon(Icons.camera_alt_outlined),
                  title: Text(t.photoFromCamera),
                  onTap: () => Navigator.pop(sheetContext, 'camera'),
                ),
              if (_patient.hasPhoto)
                ListTile(
                  leading: const Icon(Icons.delete_outline, color: Colors.red),
                  title: Text(
                    t.removePhoto,
                    style: const TextStyle(color: Colors.red),
                  ),
                  onTap: () => Navigator.pop(sheetContext, 'remove'),
                ),
            ],
          ),
        );
      },
    );

    if (choice == null) return;

    if (choice == 'remove') {
      await _confirmRemovePhoto();
      return;
    }

    final imageBytes = choice == 'gallery'
        ? await ImageService.instance.pickFromGallery()
        : await ImageService.instance.pickFromCamera();

    if (imageBytes == null) return;

    try {
      // Sube los bytes procesados al bucket de Storage y obtiene la URL pública resultante.
      final photoUrl = await ImageService.instance.uploadPatientPhoto(
        patientId: _patient.id,
        imageBytes: imageBytes,
      );

      // Guarda la URL en el documento del paciente para asociarla a su perfil.
      final updated = _patient.copyWith(photoUrl: photoUrl);
      await PatientFirestoreRepository.instance.updatePatient(updated);

      if (!mounted) return;

      setState(() {
        _patient = updated;
      });

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(t.photoUpdated)));
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(t.errorPhotoUploadFailed)));
    }
  }

  // Pide confirmación al usuario y elimina la foto actual del paciente.
  Future<void> _confirmRemovePhoto() async {
    final t = AppLocalizations.of(context)!;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(t.confirmRemovePhotoTitle),
          content: Text(t.confirmRemovePhotoMessage),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: Text(t.cancelAction),
            ),
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, true),
              child: Text(
                t.confirmAction,
                style: const TextStyle(color: Colors.red),
              ),
            ),
          ],
        );
      },
    );

    if (confirmed != true) return;

    // Borra el archivo del bucket de Storage para no dejar residuos.
    await ImageService.instance.deletePatientPhoto(_patient.id);

    // Limpia la referencia de la URL en el documento del paciente.
    final updated = _patient.copyWith(clearPhoto: true);
    await PatientFirestoreRepository.instance.updatePatient(updated);

    if (!mounted) return;

    setState(() {
      _patient = updated;
    });

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(t.photoRemoved)));
  }

  // Pide confirmación al usuario y, si la da, elimina al paciente y sus actividades.
  Future<void> _confirmDeletePatient() async {
    final t = AppLocalizations.of(context)!;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(t.confirmDeletePatientTitle),
          content: Text(t.confirmDeletePatientMessage),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: Text(t.cancelAction),
            ),
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, true),
              child: Text(
                t.confirmAction,
                style: const TextStyle(color: Colors.red),
              ),
            ),
          ],
        );
      },
    );

    if (confirmed != true) return;

    // Borra la foto del paciente del bucket para no dejar archivos huérfanos.
    if (_patient.hasPhoto) {
      await ImageService.instance.deletePatientPhoto(_patient.id);
    }

    await PatientFirestoreRepository.instance.deletePatient(_patient.id);

    if (!mounted) return;

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(t.patientDeleted)));

    Navigator.pop(context);
  }

  // Calcula la edad del paciente en el momento actual a partir de su fecha de
  // nacimiento en formato DD/MM/YYYY. Devuelve el texto localizado listo para
  // mostrar (por ejemplo "10 anos" o "8 meses"), o null si la fecha no puede
  // interpretarse. Para menores de 1 ano la edad se expresa en meses, porque
  // decir "0 anos" seria poco informativo en la ficha clinica del paciente.
  String? _formatPatientAge(AppLocalizations t) {
    final parts = _patient.birthDate.split('/');
    if (parts.length != 3) return null;

    final day = int.tryParse(parts[0]);
    final month = int.tryParse(parts[1]);
    final year = int.tryParse(parts[2]);
    if (day == null || month == null || year == null) return null;

    final birth = DateTime(year, month, day);
    final now = DateTime.now();

    // Diferencia aproximada en anos restando y corrigiendo si el cumpleanos
    // del ano en curso todavia no ha ocurrido. Esto evita el error clasico
    // que resta anos sin tener en cuenta el mes y el dia.
    int years = now.year - birth.year;
    if (now.month < birth.month ||
        (now.month == birth.month && now.day < birth.day)) {
      years -= 1;
    }

    if (years >= 1) {
      return t.patientAgeYears(years);
    }

    // Menores de 1 ano: expresar en meses completos desde la fecha de nacimiento.
    int months = (now.year - birth.year) * 12 + (now.month - birth.month);
    if (now.day < birth.day) {
      months -= 1;
    }
    if (months < 0) months = 0;

    return t.patientAgeMonths(months);
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final canWrite = SessionService.instance.canWrite;

    final diagnosis = _patient.diagnosis.isNotEmpty
        ? _patient.diagnosis
        : t.noInitialDiagnosis;

    final observations = _patient.observations.isNotEmpty
        ? _patient.observations
        : t.noObservations;

    // Edad calculada al dia de hoy, para mostrarse entre parentesis al lado
    // del nombre del paciente en esta pantalla (no en el resto). Cuando la
    // fecha de nacimiento no esta informada o no se puede interpretar, no se
    // muestra nada entre parentesis para evitar la cadena vacia "(  )".
    final patientAge = _formatPatientAge(t);
    final patientDisplayName = patientAge == null
        ? _patient.fullName
        : '${_patient.fullName} ($patientAge)';

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop) {
          Navigator.pop(context, _patient);
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(t.patientFileTitle),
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
              // Muestra el avatar grande del paciente centrado y con su botón.
              Center(
                child: Column(
                  children: [
                    PatientAvatar(patient: _patient, radius: 60),
                    if (canWrite) ...[
                      const SizedBox(height: AppSpacing.sm),
                      TextButton.icon(
                        onPressed: _managePatientPhoto,
                        icon: const Icon(Icons.camera_alt_outlined),
                        label: Text(
                          _patient.hasPhoto ? t.changePhoto : t.addImage,
                        ),
                      ),
                    ],
                  ],
                ),
              ),

              const SizedBox(height: AppSpacing.md),

              // Muestra el nombre completo del paciente, con su edad al dia de
              // hoy entre parentesis, como titulo principal de la ficha. En
              // pantallas lo bastante anchas para que todo quepa en una sola
              // linea se muestra como un unico texto "Nombre (X anos)", y en
              // pantallas estrechas se divide en dos lineas independientes
              // (nombre arriba, edad debajo), cada una centrada por su cuenta
              // para evitar el desfase visual que se produce cuando Flutter
              // envuelve texto con parentesis en el margen del ancho natural.
              LayoutBuilder(
                builder: (context, constraints) {
                  // Mide el ancho que ocuparia el texto completo en una sola
                  // linea con el estilo headline, para decidir si cabe en el
                  // ancho disponible o si hay que partirlo en dos lineas.
                  final textPainter = TextPainter(
                    text: TextSpan(
                      text: patientDisplayName,
                      style: AppTextStyles.headline,
                    ),
                    textDirection: TextDirection.ltr,
                    maxLines: 1,
                  )..layout();

                  final fitsInOneLine =
                      textPainter.width <= constraints.maxWidth;

                  if (fitsInOneLine || patientAge == null) {
                    // Un unico texto centrado. Cabe sobrado en una linea, o
                    // no hay edad calculada y por tanto nada que partir.
                    return Center(
                      child: Text(
                        patientDisplayName,
                        style: AppTextStyles.headline,
                        textAlign: TextAlign.center,
                      ),
                    );
                  }

                  // Dos textos independientes: nombre arriba, edad debajo.
                  // Cada uno se centra por separado en su propia Column.
                  return Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        _patient.fullName,
                        style: AppTextStyles.headline,
                        textAlign: TextAlign.center,
                      ),
                      Text(
                        '($patientAge)',
                        style: AppTextStyles.headline,
                        textAlign: TextAlign.center,
                      ),
                    ],
                  );
                },
              ),
              const SizedBox(height: AppSpacing.xxl),

              // Bloque responsive de datos del paciente y acciones primarias.
              // En pantallas anchas los datos se muestran a la izquierda y la
              // rejilla 2x2 de acciones principales a la derecha, centrada
              // verticalmente respecto a los datos. En pantallas estrechas
              // (moviles) ambas secciones vuelven a apilarse verticalmente
              // para mantener la legibilidad.
              LayoutBuilder(
                builder: (context, constraints) {
                  final isWide = constraints.maxWidth >= 720;

                  final patientInfo = Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _InfoRow(
                        label: t.birthDateLabel,
                        value: _patient.birthDate,
                      ),
                      if (_patient.gender != null)
                        _InfoRow(
                          label: t.genderLabel,
                          value: _patient.gender!.localized(context),
                        ),
                      if (_patient.hasPhone)
                        _PhoneContactsBlock(contacts: _patient.phoneContacts!),
                      if (_patient.hasSchoolOrJob)
                        _SchoolBlock(patient: _patient),
                      _MultilineBlock(
                        label: t.initialDiagnosisLabel,
                        value: diagnosis,
                      ),
                      _MultilineBlock(
                        label: t.observationsLabel,
                        value: observations,
                      ),
                    ],
                  );

                  final primaryActions = canWrite
                      ? _PrimaryActionsGrid(
                          onRegisterActivity: _openCreateActivity,
                          onEdit: _editPatient,
                          onExportFull: _exportFullReport,
                          onExportRange: _exportRangeReport,
                          onOpenAssessments: _openAssessments, // ← AÑADIR ESTA
                          onGenerateInvitation: _generateInvitationCode,
                          onDelete: _confirmDeletePatient,
                          labels: t,
                        )
                      : const SizedBox.shrink();

                  if (isWide && canWrite) {
                    // Layout horizontal: datos a la izquierda, acciones a la
                    // derecha centradas verticalmente respecto a los datos.
                    // Hueco horizontal entre la columna de informacion y la columna de
                    // acciones. Se calcula como un 8% del ancho disponible, acotado entre
                    // 64 y 160 px para que ni quede demasiado estrecho en pantallas al borde
                    // del umbral de 720 px ni se dispare en monitores ultra-anchos.
                    final columnGap = (constraints.maxWidth * 0.08).clamp(
                      64.0,
                      160.0,
                    );

                    return IntrinsicHeight(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Expanded(child: patientInfo),
                          SizedBox(width: columnGap),
                          Expanded(child: primaryActions),
                        ],
                      ),
                    );
                  }

                  // Layout vertical: datos arriba, acciones debajo.
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      patientInfo,
                      if (canWrite) ...[
                        const SizedBox(height: AppSpacing.lg),
                        primaryActions,
                      ],
                    ],
                  );
                },
              ),

              const SizedBox(height: AppSpacing.lg),

              const SizedBox(height: AppSpacing.xl),

              // Muestra el historial de actividades registradas para este paciente.
              Text(t.activityHistory, style: AppTextStyles.title),
              const SizedBox(height: AppSpacing.md),

              ValueListenableBuilder<List<ActivityModel>>(
                valueListenable: _activityRepository.activities,
                builder: (context, activities, _) {
                  final patientActivities = activities
                      .where((a) => a.patientId == _patient.id)
                      .toList();

                  if (patientActivities.isEmpty) {
                    return Text(
                      t.noActivitiesForPatient,
                      style: AppTextStyles.bodySecondary,
                    );
                  }

                  return Column(
                    children: patientActivities
                        .map((a) => _PatientActivityCard(activity: a))
                        .toList(),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;

  const _InfoRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('$label: ', style: AppTextStyles.body),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }
}

class _PatientActivityCard extends StatelessWidget {
  final ActivityModel activity;

  const _PatientActivityCard({required this.activity});

  String _formatDate(DateTime dt) {
    final d = dt.day.toString().padLeft(2, '0');
    final m = dt.month.toString().padLeft(2, '0');
    final y = dt.year.toString();
    return '$d/$m/$y';
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;

    final schedule =
        '${_formatDate(activity.appointmentDate)} · ${activity.startTime} - ${activity.endTime}';

    final detail = activity.attended
        ? '${t.repetitionsShort}: ${activity.repetitions} · ${t.timeShort}: ${activity.timeLimitMinutes} min · ${t.guidedShort}: ${activity.guidedMode ? t.yesShort : t.noShort}'
        : null;

    return AppCard(
      margin: const EdgeInsets.only(bottom: AppSpacing.md),
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            activity.attended
                ? Icons.assignment_turned_in_outlined
                : Icons.event_busy_outlined,
            color: activity.attended ? null : Colors.red,
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  activity.attended ? t.attendedBadge : t.absentBadge,
                  style: AppTextStyles.body.copyWith(
                    color: activity.attended ? null : Colors.red,
                  ),
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(schedule, style: AppTextStyles.bodySecondary),
                if (activity.attended) ...[
                  const SizedBox(height: AppSpacing.xs),
                  Text(activity.templateName, style: AppTextStyles.body),
                  const SizedBox(height: AppSpacing.xs),
                  if (detail != null)
                    Text(detail, style: AppTextStyles.bodySecondary),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// Bloque de informacion que lista todos los telefonos de contacto registrados
// para el paciente, con el formato "numero - relacion" (o "numero - detalle"
// cuando la relacion es "Otro familiar"), uno debajo del otro para que el
// logopeda sepa a quien esta llamando sin tener que abrir el formulario.
class _PhoneContactsBlock extends StatelessWidget {
  final List<PhoneContact> contacts;

  const _PhoneContactsBlock({required this.contacts});

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('${t.phoneSectionTitle}:', style: AppTextStyles.body),
          const SizedBox(height: AppSpacing.xs),
          for (final contact in contacts)
            Padding(
              padding: const EdgeInsets.only(left: AppSpacing.md),
              child: Text(_describeContact(context, t, contact)),
            ),
        ],
      ),
    );
  }

  // Devuelve el texto legible para una fila de telefono. Cuando la relacion
  // es "Otro familiar" y el detalle libre esta informado, se muestra solo el
  // detalle (p. ej. "Vecina") porque la etiqueta "Otro familiar" dejaria de
  // aportar informacion; si no hay detalle, se muestra la etiqueta generica.
  String _describeContact(
    BuildContext context,
    AppLocalizations t,
    PhoneContact contact,
  ) {
    final formattedNumber = SpanishMobilePhoneFormatter.formatInitialNumber(
      contact.number,
    );
    if (contact.owner == PhoneOwner.otherRelative) {
      final detail = contact.ownerDetail?.trim() ?? '';
      if (detail.isNotEmpty) {
        return '$formattedNumber  ·  $detail';
      }
    }
    final ownerLabel = contact.owner.localized(context);
    return '$formattedNumber  ·  $ownerLabel';
  }
}

// Bloque de informacion que muestra el centro escolar (para menores) en un
// formato de lista con el titulo arriba, un salto de linea y el valor con
// sangria debajo en la forma "Nombre del centro - Tipo de centro". Para
// adultos simplemente se muestra el valor de la profesion como una linea.
class _SchoolBlock extends StatelessWidget {
  final PatientModel patient;

  const _SchoolBlock({required this.patient});

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;

    final label = patient.isMinor ? t.schoolLabel : t.professionLabel;
    final name = patient.schoolOrJob?.trim() ?? '';

    // Para adultos o para pacientes sin tipo registrado se muestra solo el
    // nombre como una linea, porque no hay ningun tipo que separar con punto.
    if (!patient.isMinor || patient.schoolType == null) {
      return _InfoRow(label: label, value: name);
    }

    // Para menores se resuelve el prefijo del tipo de centro para mostrarlo
    // despues del nombre, separado por el mismo punto medio que la lista de
    // telefonos para mantener la consistencia visual entre bloques.
    final type = patient.schoolType!;
    final typeLabel = type == SchoolType.other
        ? (patient.schoolCustomType?.trim() ?? t.schoolTypeOther)
        : type.localized(context);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('$label:', style: AppTextStyles.body),
          const SizedBox(height: AppSpacing.xs),
          Padding(
            padding: const EdgeInsets.only(left: AppSpacing.md),
            child: Text('$name  ·  $typeLabel'),
          ),
        ],
      ),
    );
  }
}

// Bloque de informacion para campos de texto largo (diagnostico inicial y
// observaciones) con el titulo arriba, un pequeno espacio en blanco y el
// contenido debajo con sangria. Evita que los textos extensos se mezclen con
// la etiqueta en la misma linea, que se ve feo en cuanto el contenido pasa
// de dos o tres palabras y rompe la lectura en bloques con aspecto de lista.
class _MultilineBlock extends StatelessWidget {
  final String label;
  final String value;

  const _MultilineBlock({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('$label:', style: AppTextStyles.body),
          const SizedBox(height: AppSpacing.xs),
          Padding(
            padding: const EdgeInsets.only(left: AppSpacing.md),
            child: Text(value),
          ),
        ],
      ),
    );
  }
}

// Rejilla 2x2 con las acciones primarias de la ficha del paciente (registrar
// actividad, editar ficha, exportar informe completo, exportar informe por
// fechas) y tres acciones adicionales debajo: abrir el historial de
// evaluaciones diagnósticas, generar un codigo de invitacion para un familiar
// y eliminar al paciente. Se extrae a un widget propio porque se instancia
// en dos layouts distintos (horizontal en pantallas anchas, vertical en
// moviles), y asi se evita duplicar el codigo en ambas ramas. Las
// separaciones entre el bloque 2x2 y el boton de evaluaciones, y entre los
// botones apilados, replican las proporciones que tenian en el diseno
// vertical anterior (xl para separar del bloque 2x2, sm entre acciones
// apiladas y xxl antes del borrado destructivo) para mantener la misma
// jerarquia visual.
class _PrimaryActionsGrid extends StatelessWidget {
  final VoidCallback onRegisterActivity;
  final VoidCallback onEdit;
  final VoidCallback onExportFull;
  final VoidCallback onExportRange;
  final VoidCallback onOpenAssessments;
  final VoidCallback onGenerateInvitation;
  final VoidCallback onDelete;
  final AppLocalizations labels;

  const _PrimaryActionsGrid({
    required this.onRegisterActivity,
    required this.onEdit,
    required this.onExportFull,
    required this.onExportRange,
    required this.onOpenAssessments,
    required this.onGenerateInvitation,
    required this.onDelete,
    required this.labels,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Envolvemos cada fila del 2x2 en un IntrinsicHeight y usamos
        // crossAxisAlignment.stretch para que los dos botones hermanos
        // compartan exactamente la misma altura (la del mas alto). Asi,
        // cuando el texto de uno de los botones rompe a dos lineas, el otro
        // tambien crece para quedarse a su altura, y el conjunto mantiene
        // una rejilla simetrica. ElevatedButton centra su contenido vertical
        // y horizontalmente por defecto, con lo que el texto queda bien
        // alineado dentro de cada boton sin configuracion adicional.
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: AppButton(
                  label: labels.registerActivity,
                  onPressed: onRegisterActivity,
                  size: AppButtonSize.large,
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: AppButton(
                  label: labels.editPatientFile,
                  onPressed: onEdit,
                  size: AppButtonSize.large,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: AppButton(
                  label: labels.exportFullReport,
                  onPressed: onExportFull,
                  size: AppButtonSize.large,
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: AppButton(
                  label: labels.exportRangeReport,
                  onPressed: onExportRange,
                  size: AppButtonSize.large,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.xl),
        AppButton(
          label: labels.patientDetailAssessmentsButton,
          onPressed: onOpenAssessments,
          size: AppButtonSize.large,
        ),
        const SizedBox(height: AppSpacing.sm),
        AppButton(
          label: labels.generateInvitationCode,
          onPressed: onGenerateInvitation,
          size: AppButtonSize.large,
        ),
        const SizedBox(height: AppSpacing.xxl),
        AppButton(
          label: labels.deletePatient,
          onPressed: onDelete,
          isDestructive: true,
          size: AppButtonSize.large,
        ),
      ],
    );
  }
}
