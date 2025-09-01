import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:video_player/video_player.dart';

class RoutinePage extends StatefulWidget {
  final String title; // Ej: "Push Pull Legs"
  final int diasEntrenamiento;
  final int splitId; // Para cambiar la URL de la API
  final List<String> Function(int dia) getGruposDelDia;

  const RoutinePage({
    super.key,
    required this.title,
    required this.diasEntrenamiento,
    required this.splitId,
    required this.getGruposDelDia,
  });

  @override
  State<RoutinePage> createState() => _RoutinePageState();
}

class _RoutinePageState extends State<RoutinePage> {
  int diaSeleccionado = 1;
  Map<String, Map<String, List<dynamic>>> ejerciciosPorGrupo = {};

  @override
  void initState() {
    super.initState();
    fetchEjercicios();
  }

  /// 🔹 Trae ejercicios de la API según el split
  Future<void> fetchEjercicios() async {
    final res = await http.get(Uri.parse('http://192.168.0.17:3000/ejercicios/split/${widget.splitId}'));

    if (res.statusCode == 200) {
      final List<dynamic> data = json.decode(res.body);

      final Map<String, Map<String, List<dynamic>>> agrupado = {};
      for (var e in data) {
        final grupo = e['grupo_muscular'];
        final enfoque = e['enfoque'] ?? 'General';

        if (!agrupado.containsKey(grupo)) {
          agrupado[grupo] = {};
        }
        if (!agrupado[grupo]!.containsKey(enfoque)) {
          agrupado[grupo]![enfoque] = [];
        }
        agrupado[grupo]![enfoque]!.add(e);
      }

      setState(() {
        ejerciciosPorGrupo = agrupado;
      });
    } else {
      print("Error al obtener ejercicios");
    }
  }

  /// 🔹 Tarjeta de un grupo muscular
  Widget _buildGrupoCard(String grupo, Map<String, List<dynamic>> enfoques) {
    final enfoquesList = enfoques.keys.toList();

    return Card(
      margin: const EdgeInsets.only(bottom: 24),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 4,
      child: ExpansionTile(
        title: Text(grupo, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        children: [
          SizedBox(
            height: 530,
            child: DefaultTabController(
              length: enfoquesList.length,
              child: Column(
                children: [
                  TabBar(
                    isScrollable: true,
                    labelColor: Colors.indigo,
                    unselectedLabelColor: Colors.grey,
                    tabs: List.generate(enfoquesList.length, (i) {
                      final enfoque = enfoquesList[i];
                      return Tab(
                        child: Padding(
                          padding: const EdgeInsets.all(15.0),
                          child: Text("Ejercicio ${i + 1}\n$enfoque"),
                        ),
                      );
                    }),
                  ),
                  Expanded(
                    child: TabBarView(
                      children: List.generate(enfoquesList.length, (i) {
                        final enfoque = enfoquesList[i];
                        final ejercicios = enfoques[enfoque]!;
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Padding(
                              padding: EdgeInsets.all(15.0),
                              child: Text(
                                "Escoge solo un ejercicio de estas opciones",
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.indigo,
                                ),
                              ),
                            ),
                            Expanded(
                              child: ListView.builder(
                                scrollDirection: Axis.horizontal,
                                itemCount: ejercicios.length,
                                itemBuilder: (_, j) => SizedBox(
                                  width: 300,
                                  child: _buildEjercicioCard(ejercicios[j]),
                                ),
                              ),
                            ),
                          ],
                        );
                      }),
                    ),
                  ),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }

  /// 🔹 Tarjeta de un ejercicio individual
  Widget _buildEjercicioCard(dynamic e) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (e['url_imagen'] != null && e['url_imagen'] != "")
            ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
              child: Image.network(
                e['url_imagen'],
                height: 120,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(e['nombre'] ?? '',
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                const SizedBox(height: 6),
                Text(e['descripcion'] ?? ''),
                const SizedBox(height: 6),
                Text('Series: ${e['series']} - Reps: ${e['repeticiones']}'),
                Text('Descanso: ${e['descanso_min']} min'),
                const SizedBox(height: 12),
                if (e['url_video'] != null && e['url_video'] != '')
                  ElevatedButton(
                    onPressed: () => _showVideoDialog(context, e['url_video']),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.indigo,
                      foregroundColor: Colors.white,
                    ),
                    child: const Text("Ver video"),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// 🔹 Muestra un reproductor de video en un diálogo
  void _showVideoDialog(BuildContext context, String urlVideo) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          contentPadding: EdgeInsets.zero,
          content: SizedBox(
            width: MediaQuery.of(context).size.width * 0.9,
            height: 300,
            child: VideoPlayerWidget(videoUrl: urlVideo),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cerrar'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final gruposHoy = widget.getGruposDelDia(diaSeleccionado);

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        backgroundColor: Colors.indigo,
      ),
      body: Column(
        children: [
          /// 🔹 Selector de días
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 15.0, horizontal: 10.0),
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: List.generate(widget.diasEntrenamiento, (i) {
                final dia = i + 1;
                return ChoiceChip(
                  label: Text("Día $dia"),
                  selected: diaSeleccionado == dia,
                  onSelected: (_) {
                    setState(() {
                      diaSeleccionado = dia;
                    });
                  },
                );
              }),
            ),
          ),

          /// 🔹 Ejercicios del día
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: gruposHoy.map((grupo) {
                final enfoques = ejerciciosPorGrupo[grupo] ?? {};
                return _buildGrupoCard(grupo, enfoques);
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}

/// 🔹 Widget para reproducir videos
class VideoPlayerWidget extends StatefulWidget {
  final String videoUrl;

  const VideoPlayerWidget({super.key, required this.videoUrl});

  @override
  State<VideoPlayerWidget> createState() => _VideoPlayerWidgetState();
}

class _VideoPlayerWidgetState extends State<VideoPlayerWidget> {
  late VideoPlayerController _controller;
  bool _initialized = false;

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.network(widget.videoUrl)
      ..initialize().then((_) {
        setState(() {
          _initialized = true;
          _controller.play();
        });
      });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return _initialized
        ? AspectRatio(
            aspectRatio: _controller.value.aspectRatio,
            child: VideoPlayer(_controller),
          )
        : const Center(child: CircularProgressIndicator());
  }
}
