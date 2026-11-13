import 'package:flutter/material.dart';

// TODO: (T6 y T7) Implementar Pantalla 7 (Ruta del día) con lista de pedidos estáticos
class RutaScreen extends StatefulWidget {
  const RutaScreen({super.key});

  @override
  State<RutaScreen> createState() => _RutaScreenState();
}

class _RutaScreenState extends State<RutaScreen> {
  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Text('Pantalla Ruta 07 · Alcoy centro (En construcción)'),
      ),
    );
  }
}