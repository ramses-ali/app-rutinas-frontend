import 'RoutinePage.dart';
import 'package:flutter/material.dart';


class ArnoldSplitPage extends StatelessWidget {
  final int diasEntrenamiento;

  const ArnoldSplitPage({super.key, required this.diasEntrenamiento});

  List<String> getGruposDelDia(int dia) {
    int diaBase = ((dia - 1) % 3) + 1;
    switch (diaBase) {
      case 1: return ['Pecho', 'Espalda'];
      case 2: return ['Hombro', 'Biceps', 'Triceps'];
      case 3: return ['Pierna'];
      default: return [];
    }
  }

  @override
  Widget build(BuildContext context) {
    return RoutinePage(
      title: "Arnold Split",
      diasEntrenamiento: diasEntrenamiento,
      splitId: 1, // 👈 Este cambia según la rutina
      getGruposDelDia: getGruposDelDia,
    );
  }
}
