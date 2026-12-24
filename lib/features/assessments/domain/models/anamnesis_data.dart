import 'anamnesis_adult.dart';
import 'anamnesis_child.dart';
import 'anamnesis_common.dart';

// Contenedor raiz de la anamnesis completa de una evaluacion. Agrupa el bloque comun y los dos
// bloques condicionales (infantil y adulto) con sendos flags que indican si estan activos.
// Los flags los gestiona la UI segun la edad del paciente, pero pueden conmutarse manualmente
// si el logopeda detecta la necesidad del otro bloque. Incluye tambien las notas finales del
// logopeda, siempre al final del formulario, como campo transversal de cierre del bloque.
class AnamnesisData {
  final AnamnesisCommon common;
  final AnamnesisChild? child;
  final AnamnesisAdult? adult;
  final bool childBlockEnabled;
  final bool adultBlockEnabled;
  final String? finalNotes;

  const AnamnesisData({
    this.common = const AnamnesisCommon(),
    this.child,
    this.adult,
    this.childBlockEnabled = false,
    this.adultBlockEnabled = false,
    this.finalNotes,
  });

  AnamnesisData copyWith({
    AnamnesisCommon? common,
    AnamnesisChild? child,
    AnamnesisAdult? adult,
    bool? childBlockEnabled,
    bool? adultBlockEnabled,
    String? finalNotes,
  }) {
    return AnamnesisData(
      common: common ?? this.common,
      child: child ?? this.child,
      adult: adult ?? this.adult,
      childBlockEnabled: childBlockEnabled ?? this.childBlockEnabled,
      adultBlockEnabled: adultBlockEnabled ?? this.adultBlockEnabled,
      finalNotes: finalNotes ?? this.finalNotes,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'common': common.toMap(),
      'child': child?.toMap(),
      'adult': adult?.toMap(),
      'childBlockEnabled': childBlockEnabled,
      'adultBlockEnabled': adultBlockEnabled,
      'finalNotes': finalNotes,
    };
  }

  factory AnamnesisData.fromMap(Map<String, dynamic> map) {
    final commonMap = map['common'] as Map<String, dynamic>?;
    final childMap = map['child'] as Map<String, dynamic>?;
    final adultMap = map['adult'] as Map<String, dynamic>?;

    return AnamnesisData(
      common: commonMap != null
          ? AnamnesisCommon.fromMap(commonMap)
          : const AnamnesisCommon(),
      child: childMap != null ? AnamnesisChild.fromMap(childMap) : null,
      adult: adultMap != null ? AnamnesisAdult.fromMap(adultMap) : null,
      childBlockEnabled: map['childBlockEnabled'] as bool? ?? false,
      adultBlockEnabled: map['adultBlockEnabled'] as bool? ?? false,
      finalNotes: map['finalNotes'] as String?,
    );
  }
}
