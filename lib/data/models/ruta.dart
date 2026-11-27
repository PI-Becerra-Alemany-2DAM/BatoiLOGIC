import 'pedido.dart';

class Ruta {
  final String codigo;
  final String zona;
  final String fechaTexto;
  final String repartidorId;
  final int totalEntregas;
  final int distanciaKm;
  final String horaFinEstimada;
  final List<Pedido> pedidos;

  const Ruta({
    required this.codigo,
    required this.zona,
    required this.fechaTexto,
    required this.repartidorId,
    required this.totalEntregas,
    required this.distanciaKm,
    required this.horaFinEstimada,
    required this.pedidos,
  });
}