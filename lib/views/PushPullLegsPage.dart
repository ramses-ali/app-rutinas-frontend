import 'RoutinePage.dart';
import 'package:flutter/material.dart';


class PushPullLegsPage extends StatelessWidget {
  final int diasEntrenamiento;

  const PushPullLegsPage({super.key, required this.diasEntrenamiento});

  List<String> getGruposDelDia(int dia) {
    int diaBase = ((dia - 1) % 3) + 1;
    switch (diaBase) {
      case 1: return ['Pecho', 'Hombro', 'Triceps'];
      case 2: return ['Espalda', 'Biceps'];
      case 3: return ['Pierna'];
      default: return [];
    }
  }

  @override
  Widget build(BuildContext context) {
    return RoutinePage(
      title: "Push Pull Legs",
      diasEntrenamiento: diasEntrenamiento,
      splitId: 1, // 👈 Este cambia según la rutina
      getGruposDelDia: getGruposDelDia,
    );
  }
}
