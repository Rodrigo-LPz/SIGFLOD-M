import 'patient_enums.dart';

// Representa un telefono de contacto del paciente con su propietario y, si
// procede, el detalle libre de la relacion cuando el propietario es "Otro
// familiar" (por ejemplo "Tia" o "Vecina de confianza").
class PhoneContact {
  final String number;
  final PhoneOwner owner;
  final String? ownerDetail;

  const PhoneContact({
    required this.number,
    required this.owner,
    this.ownerDetail,
  });

  // Indica si el propietario registrado es la categoria de "Otro familiar",
  // que es el unico caso en el que ownerDetail es obligatorio.
  bool get isOtherRelative => owner == PhoneOwner.otherRelative;

  PhoneContact copyWith({
    String? number,
    PhoneOwner? owner,
    String? ownerDetail,
    bool clearOwnerDetail = false,
  }) {
    return PhoneContact(
      number: number ?? this.number,
      owner: owner ?? this.owner,
      ownerDetail: clearOwnerDetail ? null : (ownerDetail ?? this.ownerDetail),
    );
  }

  Map<String, dynamic> toMap() {
    return {'number': number, 'owner': owner.code, 'ownerDetail': ownerDetail};
  }

  factory PhoneContact.fromMap(Map<String, dynamic> map) {
    return PhoneContact(
      number: (map['number'] ?? '').toString(),
      owner:
          PhoneOwnerMapper.fromCode(map['owner'] as String?) ??
          PhoneOwner.otherRelative,
      ownerDetail: map['ownerDetail'] as String?,
    );
  }
}

// Representa los datos clinicos y personales de un paciente del logopeda.
class PatientModel {
  final String id;
  final String name;
  final String surname;
  final String birthDate;
  final String diagnosis;
  final String observations;

  // Almacena la URL publica de la foto de perfil del paciente en Firebase Storage.
  final String? photoUrl;

  // Genero biologico del paciente. Obligatorio para pacientes creados a partir
  // de ahora pero nullable por compatibilidad con los pacientes historicos que
  // se registraron antes de incorporar este campo al sistema.
  final Gender? gender;

  // Lista de telefonos de contacto del paciente. Para pacientes nuevos es
  // obligatorio incluir al menos uno. Es null (o vacia) por compatibilidad
  // con pacientes historicos que se registraron antes de este campo.
  final List<PhoneContact>? phoneContacts;

  // Centro escolar o datos profesionales del paciente. El significado depende
  // de la edad calculada a partir de la fecha de nacimiento: para menores de
  // dieciseis anos representa su centro escolar, y para el resto representa
  // su profesion actual.
  //
  // Para menores, este campo guarda SOLO el nombre libre del centro, sin
  // prefijo. El prefijo se almacena de forma separada para que al reeditar la
  // ficha se recuperen ambos valores exactamente como se introdujeron.
  final String? schoolOrJob;

  // Tipo de centro escolar del paciente (solo aplicable a menores). Es null
  // para pacientes adultos y para pacientes historicos sin este campo.
  final SchoolType? schoolType;

  // Detalle libre introducido por el logopeda cuando el tipo de centro es
  // "Otro" (por ejemplo "Colegio concertado"). Es null en cualquier otro caso.
  final String? schoolCustomType;

  const PatientModel({
    required this.id,
    required this.name,
    required this.surname,
    required this.birthDate,
    required this.diagnosis,
    required this.observations,
    this.photoUrl,
    this.gender,
    this.phoneContacts,
    this.schoolOrJob,
    this.schoolType,
    this.schoolCustomType,
  });

  String get fullName => '$name $surname'.trim();

  // Determina si el paciente tiene una foto de perfil asignada.
  bool get hasPhoto => photoUrl != null && photoUrl!.isNotEmpty;

  // Determina si el paciente tiene al menos un telefono registrado.
  bool get hasPhone => phoneContacts != null && phoneContacts!.isNotEmpty;

  // Determina si el paciente tiene registrado su centro escolar o profesion.
  bool get hasSchoolOrJob => schoolOrJob != null && schoolOrJob!.isNotEmpty;

  // Edad actual del paciente calculada a partir de la fecha de nacimiento
  // almacenada en formato DD/MM/YYYY. Devuelve null si el formato no es valido.
  int? get age {
    final parts = birthDate.split('/');
    if (parts.length != 3) return null;

    final day = int.tryParse(parts[0]);
    final month = int.tryParse(parts[1]);
    final year = int.tryParse(parts[2]);
    if (day == null || month == null || year == null) return null;

    final birth = DateTime(year, month, day);
    final now = DateTime.now();

    var years = now.year - birth.year;
    final hasNotHadBirthdayYet =
        now.month < birth.month ||
        (now.month == birth.month && now.day < birth.day);
    if (hasNotHadBirthdayYet) {
      years--;
    }
    return years;
  }

  // Indica si el paciente debe considerarse menor para separar la etiqueta del
  // campo mixto entre centro escolar y profesion. El limite legal de acceso al
  // mercado laboral en Espana se situa en los dieciseis anos.
  bool get isMinor {
    final currentAge = age;
    if (currentAge == null) return false;
    return currentAge < 16;
  }

  // Devuelve el texto completo del centro escolar para mostrarlo al logopeda,
  // combinando el prefijo (sigla predefinida o detalle libre si es "Otro") con
  // el nombre libre del centro. Para adultos devuelve directamente el valor.
  String composedSchoolDisplay({
    required String Function(SchoolType) typeLabelResolver,
  }) {
    final raw = schoolOrJob?.trim() ?? '';
    if (raw.isEmpty) return '';

    if (!isMinor) return raw;

    final type = schoolType;
    if (type == null) return raw;

    if (type == SchoolType.other) {
      final custom = schoolCustomType?.trim() ?? '';
      if (custom.isEmpty) return raw;
      return '$custom $raw';
    }

    return '${typeLabelResolver(type)} $raw';
  }

  PatientModel copyWith({
    String? id,
    String? name,
    String? surname,
    String? birthDate,
    String? diagnosis,
    String? observations,
    String? photoUrl,
    bool clearPhoto = false,
    Gender? gender,
    List<PhoneContact>? phoneContacts,
    String? schoolOrJob,
    bool clearSchoolOrJob = false,
    SchoolType? schoolType,
    bool clearSchoolType = false,
    String? schoolCustomType,
    bool clearSchoolCustomType = false,
  }) {
    return PatientModel(
      id: id ?? this.id,
      name: name ?? this.name,
      surname: surname ?? this.surname,
      birthDate: birthDate ?? this.birthDate,
      diagnosis: diagnosis ?? this.diagnosis,
      observations: observations ?? this.observations,
      photoUrl: clearPhoto ? null : (photoUrl ?? this.photoUrl),
      gender: gender ?? this.gender,
      phoneContacts: phoneContacts ?? this.phoneContacts,
      schoolOrJob: clearSchoolOrJob ? null : (schoolOrJob ?? this.schoolOrJob),
      schoolType: clearSchoolType ? null : (schoolType ?? this.schoolType),
      schoolCustomType: clearSchoolCustomType
          ? null
          : (schoolCustomType ?? this.schoolCustomType),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'surname': surname,
      'birthDate': birthDate,
      'diagnosis': diagnosis,
      'observations': observations,
      'photoUrl': photoUrl,
      'gender': gender?.code,
      'phoneContacts': phoneContacts?.map((c) => c.toMap()).toList(),
      'schoolOrJob': schoolOrJob,
      'schoolType': schoolType?.code,
      'schoolCustomType': schoolCustomType,
    };
  }

  factory PatientModel.fromMap(Map<String, dynamic> map) {
    // Lee la lista nueva de contactos si existe en el documento Firestore.
    final rawContacts = map['phoneContacts'];
    List<PhoneContact>? phoneContacts;
    if (rawContacts is List) {
      phoneContacts = rawContacts
          .whereType<Map>()
          .map((e) => PhoneContact.fromMap(Map<String, dynamic>.from(e)))
          .toList();
      if (phoneContacts.isEmpty) phoneContacts = null;
    }

    // Compatibilidad hacia atras: si el documento solo tenia los antiguos
    // campos phoneNumber y phoneOwner, se convierten al vuelo en una lista
    // de un unico contacto para que los pacientes historicos sigan siendo
    // legibles sin perder la informacion de telefono que ya tuvieran.
    if (phoneContacts == null) {
      final legacyNumber = (map['phoneNumber'] as String?)?.trim() ?? '';
      final legacyOwner = PhoneOwnerMapper.fromCode(
        map['phoneOwner'] as String?,
      );
      if (legacyNumber.isNotEmpty && legacyOwner != null) {
        phoneContacts = [
          PhoneContact(number: legacyNumber, owner: legacyOwner),
        ];
      }
    }

    return PatientModel(
      id: map['id'] ?? '',
      name: map['name'] ?? '',
      surname: map['surname'] ?? '',
      birthDate: map['birthDate'] ?? '',
      diagnosis: map['diagnosis'] ?? '',
      observations: map['observations'] ?? '',
      photoUrl: map['photoUrl'] as String?,
      gender: GenderMapper.fromCode(map['gender'] as String?),
      phoneContacts: phoneContacts,
      schoolOrJob: map['schoolOrJob'] as String?,
      schoolType: SchoolTypeMapper.fromCode(map['schoolType'] as String?),
      schoolCustomType: map['schoolCustomType'] as String?,
    );
  }
}
