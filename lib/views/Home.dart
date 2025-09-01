import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'SplitsPage.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int? _diasSeleccionados;

  @override
  void initState() {
    super.initState();
    _loadDias();
  }

  void _loadDias() async {
    final prefs = await SharedPreferences.getInstance();
    final dias = prefs.getInt('dias');
    if (dias != null) {
      setState(() {
        _diasSeleccionados = dias;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Seleccionar días de entrenamiento'),
        backgroundColor: const Color.fromARGB(255, 69, 69, 69),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              '¿Cuántos días entrenarás por semana?',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<int>(
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Días',
              ),
              value: _diasSeleccionados,
              items: List.generate(
                6, // dias a la semana que va a entrenar
                (index) => DropdownMenuItem(
                  value: index + 1,
                  child: Text('${index + 1} día${index + 1 > 1 ? "s" : ""}'),
                ),
              ),
              onChanged: (valor) {
                setState(() {
                  _diasSeleccionados = valor;
                });
              },
            ),
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(221, 118, 0, 29),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  foregroundColor: Colors.white,
                ),
                onPressed: _diasSeleccionados == null
                    ? null
                    : () async {
                        final prefs = await SharedPreferences.getInstance();
                        await prefs.setInt('dias', _diasSeleccionados!);

                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                SplitsPage(dias: _diasSeleccionados!),
                          ),
                        );
                      },
                child: const Text(
                  'Siguiente',
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
