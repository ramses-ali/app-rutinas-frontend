import 'RoutinePage.dart';
import 'package:flutter/material.dart';

class FullBodyPage extends StatelessWidget {
  final int diasEntrenamiento;

  const FullBodyPage({super.key, required this.diasEntrenamiento});

  List<String> getGruposDelDia(int dia) {
    return ['Pecho', 'Espalda', 'Pierna', 'Hombro', 'Biceps', 'Triceps'];
  }

  @override
  Widget build(BuildContext context) {
    return RoutinePage(
      title: "Full Body",
      diasEntrenamiento: diasEntrenamiento,
      splitId: 1,
      getGruposDelDia: getGruposDelDia,
    );
  }
}
