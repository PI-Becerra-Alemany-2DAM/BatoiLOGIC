enum EstadoPedido {
  siguiente,
  pendiente,
  enRuta,
  entregado,
  noEntregado,
}

class Pedido {
  final String codigo;
  final String cliente;
  final String direccion;
  final String horaEstimada;
  final EstadoPedido estado;
  final String? instrucciones;

  const Pedido({
    required this.codigo,
    required this.cliente,
    required this.direccion,
    required this.horaEstimada,
    required this.estado,
    this.instrucciones,
  });
}