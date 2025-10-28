import 'package:flutter/material.dart';
import 'view/entrada_view.dart';
import 'view/resultado_view.dart';

void main() {
  runApp(const MiApp());
}

class MiApp extends StatelessWidget {
  const MiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calculadora de Números',
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => const EntradaView(),
        '/resultado': (context) => const ResultadoView(),
      },
    );
  }
}
