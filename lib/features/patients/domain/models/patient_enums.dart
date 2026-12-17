import 'package:flutter/material.dart';

import '../../../../l10n/app_localizations.dart';

// Enumeracion del genero biologico del paciente.
//
// Se limita a dos valores por tratarse de pacientes clinicos de logopedia,
// donde el genero sirve exclusivamente para contextualizar la intervencion
// y para diferenciarlos visualmente mediante el aro de color del avatar.
enum Gender { male, female }

// Mapper para convertir entre el codigo persistido en Firestore y el enum.
extension GenderMapper on Gender {
  // Codigo estable que se guarda en Firestore para cada valor del enum.
  String get code {
    switch (this) {
      case Gender.male:
        return 'male';
      case Gender.female:
        return 'female';
    }
  }

  // Texto traducido del valor segun el idioma activo de la aplicacion.
  String localized(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    switch (this) {
      case Gender.male:
        return t.genderMale;
      case Gender.female:
        return t.genderFemale;
    }
  }

  // Color del aro mostrado alrededor del avatar segun el genero del paciente.
  Color get ringColor {
    switch (this) {
      case Gender.male:
        return const Color(0xFF2196F3);
      case Gender.female:
        return const Color(0xFFEC407A);
    }
  }

  // Devuelve el enum a partir del codigo persistido, o null si no coincide.
  static Gender? fromCode(String? code) {
    switch (code) {
      case 'male':
        return Gender.male;
      case 'female':
        return Gender.female;
      default:
        return null;
    }
  }
}

// Enumeracion del propietario del telefono de contacto registrado del paciente.
//
// Sustituye al anterior PhoneOwner (que solo distinguia entre paciente y
// familiar generico). Ahora se detalla la relacion para que el logopeda sepa
// a quien esta llamando sin tener que abrir la ficha completa del paciente.
// El valor "otherRelative" permite ademas introducir un detalle libre con la
// relacion exacta (por ejemplo "Tia" o "Vecina de confianza").
enum PhoneOwner {
  patient,
  mother,
  father,
  guardian,
  sibling,
  grandparent,
  otherRelative,
}

// Mapper para convertir entre el codigo persistido en Firestore y el enum.
extension PhoneOwnerMapper on PhoneOwner {
  // Codigo estable que se guarda en Firestore para cada valor del enum.
  String get code {
    switch (this) {
      case PhoneOwner.patient:
        return 'patient';
      case PhoneOwner.mother:
        return 'mother';
      case PhoneOwner.father:
        return 'father';
      case PhoneOwner.guardian:
        return 'guardian';
      case PhoneOwner.sibling:
        return 'sibling';
      case PhoneOwner.grandparent:
        return 'grandparent';
      case PhoneOwner.otherRelative:
        return 'otherRelative';
    }
  }

  // Texto traducido del valor segun el idioma activo de la aplicacion.
  String localized(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    switch (this) {
      case PhoneOwner.patient:
        return t.phoneOwnerPatient;
      case PhoneOwner.mother:
        return t.phoneOwnerMother;
      case PhoneOwner.father:
        return t.phoneOwnerFather;
      case PhoneOwner.guardian:
        return t.phoneOwnerGuardian;
      case PhoneOwner.sibling:
        return t.phoneOwnerSibling;
      case PhoneOwner.grandparent:
        return t.phoneOwnerGrandparent;
      case PhoneOwner.otherRelative:
        return t.phoneOwnerOtherRelative;
    }
  }

  // Devuelve el enum a partir del codigo persistido, o null si no coincide.
  //
  // Mapea tambien el antiguo codigo "relative" (que agrupaba a todos los
  // familiares en un unico valor) al nuevo valor "otherRelative", para que
  // los pacientes historicos sigan siendo legibles sin perder informacion.
  static PhoneOwner? fromCode(String? code) {
    switch (code) {
      case 'patient':
        return PhoneOwner.patient;
      case 'mother':
        return PhoneOwner.mother;
      case 'father':
        return PhoneOwner.father;
      case 'guardian':
        return PhoneOwner.guardian;
      case 'sibling':
        return PhoneOwner.sibling;
      case 'grandparent':
        return PhoneOwner.grandparent;
      case 'otherRelative':
        return PhoneOwner.otherRelative;
      case 'relative':
        return PhoneOwner.otherRelative;
      default:
        return null;
    }
  }
}

// Enumeracion de los tipos de centro escolar disponibles como prefijo del
// nombre libre, solo aplicable a pacientes menores. El valor "other" permite
// introducir manualmente la sigla o descripcion del tipo cuando ninguno de los
// predefinidos encaja.
enum SchoolType { ceip, ceipso, cee, cpee, ies, cifp, cpr, nursery, other }

// Mapper para convertir entre el codigo persistido en Firestore y el enum.
extension SchoolTypeMapper on SchoolType {
  // Codigo estable que se guarda en Firestore para cada valor del enum.
  String get code {
    switch (this) {
      case SchoolType.ceip:
        return 'ceip';
      case SchoolType.ceipso:
        return 'ceipso';
      case SchoolType.cee:
        return 'cee';
      case SchoolType.cpee:
        return 'cpee';
      case SchoolType.ies:
        return 'ies';
      case SchoolType.cifp:
        return 'cifp';
      case SchoolType.cpr:
        return 'cpr';
      case SchoolType.nursery:
        return 'nursery';
      case SchoolType.other:
        return 'other';
    }
  }

  // Texto traducido del valor segun el idioma activo de la aplicacion.
  String localized(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    switch (this) {
      case SchoolType.ceip:
        return t.schoolTypeCEIP;
      case SchoolType.ceipso:
        return t.schoolTypeCEIPSO;
      case SchoolType.cee:
        return t.schoolTypeCEE;
      case SchoolType.cpee:
        return t.schoolTypeCPEE;
      case SchoolType.ies:
        return t.schoolTypeIES;
      case SchoolType.cifp:
        return t.schoolTypeCIFP;
      case SchoolType.cpr:
        return t.schoolTypeCPR;
      case SchoolType.nursery:
        return t.schoolTypeNursery;
      case SchoolType.other:
        return t.schoolTypeOther;
    }
  }

  // Devuelve el enum a partir del codigo persistido, o null si no coincide.
  static SchoolType? fromCode(String? code) {
    switch (code) {
      case 'ceip':
        return SchoolType.ceip;
      case 'ceipso':
        return SchoolType.ceipso;
      case 'cee':
        return SchoolType.cee;
      case 'cpee':
        return SchoolType.cpee;
      case 'ies':
        return SchoolType.ies;
      case 'cifp':
        return SchoolType.cifp;
      case 'cpr':
        return SchoolType.cpr;
      case 'nursery':
        return SchoolType.nursery;
      case 'other':
        return SchoolType.other;
      default:
        return null;
    }
  }
}
