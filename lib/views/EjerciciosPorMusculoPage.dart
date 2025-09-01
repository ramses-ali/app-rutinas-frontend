import 'package:flutter/material.dart';

class EjerciciosPorMusculoPage extends StatelessWidget {
  const EjerciciosPorMusculoPage({super.key});

  @override
  Widget build(BuildContext context) {
    final gruposMusculares = [
      {'nombre': 'Pecho', 'color': Colors.red},
      {'nombre': 'Espalda', 'color': Colors.blue},
      {'nombre': 'Piernas', 'color': Colors.green},
      {'nombre': 'Hombros', 'color': Colors.orange},
      {'nombre': 'Bíceps', 'color': Colors.purple},
      {'nombre': 'Tríceps', 'color': Colors.pink},
      {'nombre': 'Abdomen', 'color': Colors.teal},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Ejercicios por Músculo'),
        backgroundColor: Colors.indigo,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView.builder(
          itemCount: gruposMusculares.length,
          itemBuilder: (context, index) {
            final grupo = gruposMusculares[index];
            return Container(
              width: double.infinity,
              margin: const EdgeInsets.symmetric(vertical: 8),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: grupo['color'] as Color,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 30),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  textStyle: const TextStyle(fontSize: 18),
                ),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Seleccionaste: ${grupo['nombre']}')),
                  );
                  // Aquí luego puedes navegar a una pantalla que cargue ejercicios de ese grupo
                },
                child: Text(grupo['nombre'] as String),
              ),
            );
          },
        ),
      ),
    );
  }
}
