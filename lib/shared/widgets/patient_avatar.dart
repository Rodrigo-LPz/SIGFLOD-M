import 'package:flutter/material.dart';

import '../../features/patients/domain/models/patient_enums.dart';
import '../../features/patients/domain/models/patient_model.dart';

// Muestra la foto del paciente o un avatar generico si no tiene foto asignada.
//
// El avatar se enmarca ademas con un aro de color que identifica visualmente
// el genero del paciente, facilitando que el logopeda lo reconozca de un
// vistazo sin tener que abrir su ficha. Si el paciente carece de genero
// registrado (pacientes historicos) el aro se omite por completo y se usa el
// avatar generico neutro con el icono de persona.
//
// Cuando el paciente no tiene foto asignada pero si tiene genero, se muestra
// una cara estilizada distinta segun el genero (versiones face_6 y face_3 del
// set de iconos Material), ambas con el mismo estilo visual y coloreadas en
// azul o rosa, de manera que cada paciente sea reconocible aunque no tenga
// foto subida. Las caras se desplazan una fraccion del tamano del icono
// para compensar que su caja ocupa tambien el pelo (mayor en face_3), de
// manera que la cara quede en el centro optico del circulo y no desplazada.
class PatientAvatar extends StatelessWidget {
  // Paciente del que se mostrara la foto o el avatar generico.
  final PatientModel patient;

  // Radio del circulo interior que envuelve la foto o el avatar generico.
  final double radius;

  const PatientAvatar({super.key, required this.patient, this.radius = 25});

  // Grosor del aro de color calculado proporcionalmente al radio del avatar.
  double get _ringThickness {
    // Se ajusta con un minimo visible para que el aro siga apreciandose en
    // avatares pequenos sin resultar invasivo en los mas grandes.
    final proportional = radius * 0.12;
    return proportional < 2.5 ? 2.5 : proportional;
  }

  @override
  Widget build(BuildContext context) {
    final ringColor = patient.gender?.ringColor;

    final avatar = _buildAvatar();

    // Si el paciente no tiene genero registrado, se muestra el avatar pelado.
    if (ringColor == null) {
      return avatar;
    }

    // Se envuelve el avatar en un contenedor con el aro de color del genero.
    return Container(
      width: (radius + _ringThickness) * 2,
      height: (radius + _ringThickness) * 2,
      alignment: Alignment.center,
      decoration: BoxDecoration(shape: BoxShape.circle, color: ringColor),
      child: avatar,
    );
  }

  // Construye el avatar interior con la foto del paciente o el icono generico.
  Widget _buildAvatar() {
    if (patient.hasPhoto) {
      return CircleAvatar(
        key: ValueKey('avatar-${patient.id}-${patient.photoUrl}'),
        radius: radius,
        backgroundImage: NetworkImage(patient.photoUrl!),
        onBackgroundImageError: (_, _) {
          // Falla silenciosamente si la imagen no carga.
        },
      );
    }

    // Selecciona el icono y el color de fondo del avatar predeterminado segun
    // el genero registrado del paciente, para diferenciarlo visualmente aunque
    // todavia no tenga una foto subida a Firebase Storage.
    final gender = patient.gender;
    if (gender == null) {
      return CircleAvatar(
        key: ValueKey('avatar-${patient.id}-none'),
        radius: radius,
        child: const Icon(Icons.person),
      );
    }

    // Tamano del icono interior proporcional al radio del avatar para que la
    // cara ocupe un porcentaje consistente del circulo en cualquier tamano.
    final iconSize = radius * 1.4;

    switch (gender) {
      case Gender.male:
        return CircleAvatar(
          key: ValueKey('avatar-${patient.id}-male'),
          radius: radius,
          backgroundColor: const Color(0xFFBBDEFB),
          child: _buildCenteredFace(
            icon: Icons.face_6,
            color: const Color(0xFF1565C0),
            iconSize: iconSize,
            verticalOffset: 0,
          ),
        );
      case Gender.female:
        return CircleAvatar(
          key: ValueKey('avatar-${patient.id}-female'),
          radius: radius,
          backgroundColor: const Color(0xFFF8BBD0),
          // Se desplaza la cara femenina un 4% del tamano del icono hacia
          // arriba (offset negativo) para compensar que su caja situa el pelo
          // ocupando parte del borde superior y deja la cara ligeramente por
          // debajo del centro geometrico del circulo del avatar.
          child: _buildCenteredFace(
            icon: Icons.face_3,
            color: const Color(0xFFAD1457),
            iconSize: iconSize,
            verticalOffset: -iconSize * 0.04,
          ),
        );
    }
  }

  // Centra una cara dentro del circulo del avatar y la desplaza verticalmente
  // una fraccion del tamano del icono para compensar el desplazamiento optico
  // de la caja del propio icono (mayor cuando la caja contiene pelo largo).
  Widget _buildCenteredFace({
    required IconData icon,
    required Color color,
    required double iconSize,
    required double verticalOffset,
  }) {
    return SizedBox(
      width: radius * 2,
      height: radius * 2,
      child: Align(
        alignment: Alignment.center,
        child: Transform.translate(
          offset: Offset(0, verticalOffset),
          child: Icon(icon, size: iconSize, color: color),
        ),
      ),
    );
  }
}
