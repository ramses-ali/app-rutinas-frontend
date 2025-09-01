import 'package:app_rutinas_frontend/views/FullBodyPage.dart';
import 'package:app_rutinas_frontend/views/PushPullLegsPage.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'EjerciciosPorMusculoPage.dart';
import 'ArnoldSplitPage.dart';

class SplitsPage extends StatelessWidget {
  final int dias;

  const SplitsPage({super.key, required this.dias});

  Future<void> _saveSplit(String split) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('split', split);
  }

  void _navigate(BuildContext context, String split) async {
    await _saveSplit(split);

    if (split == 'Ejercicios por músculo') {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const EjerciciosPorMusculoPage()),
      );
    } else if (split.contains('Arnold Split')) {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => ArnoldSplitPage(diasEntrenamiento: dias),
          ),
        );
      } else if (split.contains('Push Pull Legs')) {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => PushPullLegsPage(diasEntrenamiento: dias),
          ),
        );
        } else if (split.contains('Full Body')) {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => FullBodyPage(diasEntrenamiento: dias),
          ),
        );
        } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Seleccionaste: $split')),
      );
    }
  }

  List<String> _getSplits() {
    if (dias == 1) {
      return ['Full Body'];
    } else if (dias == 2) {
      return ['Upper Lower', 'Full Body'];
    } else if (dias == 3) {
      return ['Arnold Split', 'Push Pull Legs', 'Full Body'];
    } else if (dias == 4) {
      return [
        'Arnold Split + Full Body',
        'Push Pull Legs + Full Body',
        'Upper Lower'
      ];
    } else if (dias == 5) {
      return [
        'Upper Lower Enfoque Tren Superior',
        'Arnold Split + Upper Lower',
        'Push Pull Legs + Upper Lower',
        'Full Body'
      ];
    } else if (dias == 6) {
      return ['Arnold Split', 'Push Pull Legs', 'Upper Lower', 'Weider'];
    } else if (dias == 7) {
      return ['Weider Avanzado', 'Arnold Split', 'Push Pull Legs'];
    }
    return [];
  }

  @override
  Widget build(BuildContext context) {
    final splits = _getSplits();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Tipos de Rutinas'),
        backgroundColor: Colors.indigo,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: splits
              .map((split) => _buildBootstrapButton(context, split, Colors.indigo))
              .toList(),
        ),
      ),
    );
  }

  Widget _buildBootstrapButton(BuildContext context, String title, Color color) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 30),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
        ),
        onPressed: () => _navigate(context, title),
        child: Text(title),
      ),
    );
  }
}
