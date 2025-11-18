import 'package:calculadora_app/presentation/pages/calculadora_screen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Calculadora",
      home: Scaffold(
        backgroundColor: Colors.blueGrey,
        body: Center(child: CalculadoraScreen()),
      ),
    );
  }
}
