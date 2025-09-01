import 'package:flutter/material.dart';
import 'views/Home.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Rutinas GYM',
      theme: ThemeData(primarySwatch: Colors.red),
      home: const Home(),
    );
  }
}
