import '../models/pedido.dart';
import '../models/repartidor.dart';
import '../models/ruta.dart';

class MockRepartoRepository {
  // Usuarios de prueba estáticos (Pantalla 6 del mockup)
  static const List<Repartidor> _repartidores = [
    Repartidor(
      id: 'REP-042',
      password: '1234',
      nombre: 'Jordi Vidal',
      camionMatricula: 'TR-07 · 8154 LRP',
    ),
    Repartidor(
      id: 'REP-015',
      password: '1234',
      nombre: 'Ana Martí',
      camionMatricula: 'TR-12 · 2471 MBC',
    ),
  ];

  // TODO: (2ª Eval - PMDM RA2f) Guardar credenciales en SharedPreferences si "Recordar acceso" está activo
  // TODO: (3ª Eval - PMDM RA2c) Sustituir validación estática por petición POST async/await a la API REST
  Repartidor? autenticarRepartidor(String idEmpleado, String password) {
    final idNormalizado = idEmpleado.trim().toUpperCase();
    for (final repartidor in _repartidores) {
      if (repartidor.id == idNormalizado && repartidor.password == password) {
        return repartidor;
      }
    }
    return null;
  }

  // TODO: (2ª Eval - PMDM RA2f) Persistir la ruta y comandes en base de datos local SQLite para modo offline
  // TODO: (3ª Eval - PMDM RA2e) Descargar la ruta diaria asignada al repartidor desde el servidor Odoo/API REST
  Ruta obtenerRutaDelDia(String repartidorId) {
    return Ruta(
      codigo: 'Ruta 07',
      zona: 'Alcoy centro',
      fechaTexto: 'Viernes, 2 oct',
      repartidorId: repartidorId,
      totalEntregas: 14,
      distanciaKm: 27,
      horaFinEstimada: '16:35',
      pedidos: const [
        Pedido(
          codigo: '#BL-10482',
          cliente: 'Lucía Ferri',
          direccion: 'C/ Sant Nicolau, 18 · 2.º B',
          horaEstimada: '11:20',
          estado: EstadoPedido.siguiente,
          instrucciones: 'Llamar al telefonillo 2B. Si no contesta, llamar al móvil.',
        ),
        Pedido(
          codigo: '#BL-10477',
          cliente: 'Marc Gisbert',
          direccion: 'C/ Sant Llorenç, 7 · Bajo',
          horaEstimada: '11:35',
          estado: EstadoPedido.pendiente,
        ),
        Pedido(
          codigo: '#BL-10479',
          cliente: 'Elena Rico',
          direccion: 'Av. País Valencià, 42 · 4.º A',
          horaEstimada: '11:50',
          estado: EstadoPedido.pendiente,
        ),
        Pedido(
          codigo: '#BL-10478',
          cliente: 'Joan Bernat',
          direccion: 'Pl. d’Espanya, 3 · 1.º',
          horaEstimada: '12:05',
          estado: EstadoPedido.pendiente,
        ),
        Pedido(
          codigo: '#BL-10481',
          cliente: 'Núria Pascual',
          direccion: 'C/ Alameda Camilo Sesto, 14',
          horaEstimada: '12:25',
          estado: EstadoPedido.pendiente,
        ),
      ],
    );
  }
}