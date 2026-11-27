import 'package:flutter/material.dart';
import '../../data/models/repartidor.dart';

// TODO: (T6 y T7) Implementar Pantalla 7 (Ruta del día) con lista de pedidos estáticos
class RutaScreen extends StatefulWidget {
  final Repartidor repartidor;

  const RutaScreen({super.key, required this.repartidor});

  @override
  State<RutaScreen> createState() => _RutaScreenState();
}

class _RutaScreenState extends State<RutaScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Ruta 07 · ${widget.repartidor.id}'),
      ),
      body: Center(
        child: Text(
          'Bienvenido ${widget.repartidor.nombre} (Pantalla pedidos en construcción)',
        ),
      ),
    );
  }
}