import 'package:flutter/material.dart';

// Icono visual compuesto que representa el concepto de "genero" a partir de
// los simbolos ♂ (Marte) y ♀ (Venus) del paquete Material estandar. En
// lugar de depender de una libreria externa de iconos para obtener el
// clasico glifo fusionado, se superponen ambos simbolos en el mismo punto
// con un pequeno desplazamiento vertical para que los circulos coincidan
// aproximadamente, dando sensacion de un unico icono con la flecha de
// Marte saliendo hacia arriba-derecha y la cruz de Venus saliendo hacia
// abajo.
//
// El tamano (size) escala tanto los simbolos como el solape, de forma que
// el efecto visual se mantenga coherente a cualquier escala razonable.
class GenderIcon extends StatelessWidget {
  final double size;
  final Color? color;

  const GenderIcon({super.key, this.size = 24, this.color});

  @override
  Widget build(BuildContext context) {
    // El solape se calibro originalmente para un tamano de 24, y se escala
    // proporcionalmente para mantener la misma sensacion visual al variar
    // la talla del icono (por ejemplo, en una tarjeta de formulario o en
    // una lista de opciones).
    final offset = size * (6 / 24);
    final iconColor = color ?? IconTheme.of(context).color;

    return SizedBox(
      width: size,
      height: size + offset * 2,
      child: Stack(
        alignment: Alignment.center,
        clipBehavior: Clip.none,
        children: [
          Transform.translate(
            offset: Offset(0, -offset),
            child: Icon(Icons.male, size: size, color: iconColor),
          ),
          Transform.translate(
            offset: Offset(0, offset),
            child: Icon(Icons.female, size: size, color: iconColor),
          ),
        ],
      ),
    );
  }
}
