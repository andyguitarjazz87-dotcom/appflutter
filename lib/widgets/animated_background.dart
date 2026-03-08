
import 'dart:math';
import 'package:flutter/material.dart';

// Un widget reutilizable para el fondo animado
class AnimatedBackground extends StatefulWidget {
  final Widget child;

  const AnimatedBackground({super.key, required this.child});

  @override
  State<AnimatedBackground> createState() => _AnimatedBackgroundState();
}

class _AnimatedBackgroundState extends State<AnimatedBackground>
    with TickerProviderStateMixin {
  static const int _numberOfCircles = 12; // Cantidad de círculos
  final Random _random = Random();
  late List<_Circle> _circles;
  late List<AnimationController> _controllers;

  @override
  void initState() {
    super.initState();
    // Inicializamos los controladores de animación
    _controllers = List.generate(
      _numberOfCircles,
      (index) => AnimationController(
        vsync: this,
        duration: Duration(seconds: _random.nextInt(20) + 15), // Duraciones aleatorias
      )..repeat(reverse: true), // Repetir la animación de ida y vuelta
    );

    // Creamos los círculos con propiedades aleatorias
    _circles = List.generate(
        _numberOfCircles, (index) => _createRandomCircle(index));
  }

  // Función para crear un círculo con valores aleatorios
  _Circle _createRandomCircle(int index) {
    return _Circle(
      // Usamos el controlador para la animación
      animation: Tween<Offset>(
        begin: Offset(_random.nextDouble() * 2 - 0.5, _random.nextDouble() * 2 - 0.5),
        end: Offset(_random.nextDouble() * 2 - 0.5, _random.nextDouble() * 2 - 0.5),
      ).animate(CurvedAnimation(parent: _controllers[index], curve: Curves.easeInOut)),
      radius: _random.nextDouble() * 60 + 30, // Radio entre 30 y 90
      opacity: _random.nextDouble() * 0.15 + 0.05, // Opacidad sutil
    );
  }

  @override
  void dispose() {
    for (var controller in _controllers) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return Stack(
          children: [
            // Contenido principal de la pantalla
            widget.child,

            // Capa de círculos animados
            ..._circles.map((circle) {
              return AnimatedBuilder(
                animation: circle.animation,
                builder: (context, child) {
                  return Positioned(
                    // Calculamos la posición usando el tamaño de la pantalla
                    top: circle.animation.value.dy * constraints.maxHeight,
                    left: circle.animation.value.dx * constraints.maxWidth,
                    child: Container(
                      width: circle.radius * 2,
                      height: circle.radius * 2,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: Colors.white.withOpacity(circle.opacity),
                          width: 2.5,
                        ),
                      ),
                    ),
                  );
                },
              );
            }).toList(),
          ],
        );
      },
    );
  }
}

// Clase para almacenar las propiedades de cada círculo
class _Circle {
  final Animation<Offset> animation;
  final double radius;
  final double opacity;

  _Circle({
    required this.animation,
    required this.radius,
    required this.opacity,
  });
}
