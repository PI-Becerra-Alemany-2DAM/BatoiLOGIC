import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../data/models/pedido.dart';
import '../../data/models/repartidor.dart';
import '../../data/models/ruta.dart';
import '../../data/repositories/mock_reparto_repository.dart';
import '../widgets/kpi_card.dart';
import '../widgets/pedido_list_item.dart';
import '../widgets/ruta_mapa_preview.dart';
import 'login_screen.dart';

class RutaScreen extends StatefulWidget {
  final Repartidor repartidor;

  const RutaScreen({super.key, required this.repartidor});

  @override
  State<RutaScreen> createState() => _RutaScreenState();
}

class _RutaScreenState extends State<RutaScreen> {
  final MockRepartoRepository _repository = MockRepartoRepository();
  late Ruta _rutaDelDia;
  int _tabActual = 0;
  bool _verTodos = false;

  @override
  void initState() {
    super.initState();
    _rutaDelDia = _repository.obtenerRutaDelDia(widget.repartidor.id);
    debugPrint('[RutaScreen] initState -> Ruta cargada: ${_rutaDelDia.codigo}');
  }

  @override
  void dispose() {
    debugPrint('[RutaScreen] dispose -> Liberando recursos de pantalla de ruta');
    super.dispose();
  }

  void _mostrarAvisoSimulado(String titulo, String mensaje) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$titulo: $mensaje'),
        behavior: SnackBarBehavior.floating,
        backgroundColor: AppColors.navyDark,
      ),
    );
  }

  void _cerrarTurno() {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => const LoginScreen()),
    );
  }

  void _mostrarDialogoPerfil() {
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(widget.repartidor.nombre),
        content: Text(
          'ID empleado: ${widget.repartidor.id}\n'
              'Vehículo asignado: ${widget.repartidor.camionMatricula}\n'
              'Ruta activa: ${_rutaDelDia.codigo} · ${_rutaDelDia.zona}',
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              setState(() => _tabActual = 0);
            },
            child: const Text('Volver'),
          ),
          FilledButton.icon(
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.errorRed,
            ),
            onPressed: () {
              Navigator.of(context).pop();
              _cerrarTurno();
            },
            icon: const Icon(Icons.logout_rounded, size: 18),
            label: const Text('Cerrar turno'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pedidosVisibles = _verTodos
        ? _rutaDelDia.pedidos
        : _rutaDelDia.pedidos.take(2).toList();

    final Pedido? siguientePedido = _rutaDelDia.pedidos.isNotEmpty
        ? _rutaDelDia.pedidos.first
        : null;

    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      appBar: AppBar(
        backgroundColor: AppColors.navyDark,
        toolbarHeight: 74,
        automaticallyImplyLeading: false,
        title: Row(
          children: [
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                color: AppColors.turquoise,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(
                Icons.local_shipping_outlined,
                color: Colors.white,
                size: 22,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${_rutaDelDia.codigo} · ${_rutaDelDia.zona}',
                    style: const TextStyle(
                      color: AppColors.textOnDark,
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '${_rutaDelDia.fechaTexto} · ${widget.repartidor.id}',
                    style: const TextStyle(
                      color: AppColors.textMutedOnDark,
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: InkWell(
              onTap: () => _mostrarAvisoSimulado(
                'Soporte central',
                'Llamando al centro logístico de Batoi...',
              ),
              borderRadius: BorderRadius.circular(12),
              child: Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: AppColors.navySurface,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.headset_mic_outlined,
                  color: AppColors.textOnDark,
                  size: 20,
                ),
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Fila de 3 indicadores KPI
            Row(
              children: [
                KpiCard(
                  valor: '${_rutaDelDia.totalEntregas}',
                  etiqueta: 'ENTREGAS',
                ),
                const SizedBox(width: 10),
                KpiCard(
                  valor: '${_rutaDelDia.distanciaKm} km',
                  etiqueta: 'DISTANCIA',
                ),
                const SizedBox(width: 10),
                KpiCard(
                  valor: _rutaDelDia.horaFinEstimada,
                  etiqueta: 'FIN EST.',
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Mapa estático con próxima parada
            RutaMapaPreview(
              proximaDireccion:
              siguientePedido?.direccion.split('·').first.trim() ??
                  'C/ Sant Nicolau, 18',
            ),
            const SizedBox(height: 14),

            // Fila de botones: Iniciar navegación + Menú secundario amarillo
            Row(
              children: [
                Expanded(
                  child: SizedBox(
                    height: 52,
                    child: ElevatedButton.icon(
                      // TODO: (3ª Eval - PMDM RA2d) Abrir intent de Google Maps hacia las coordenadas del siguiente pedido
                      onPressed: () => _mostrarAvisoSimulado(
                        'Navegación GPS',
                        'Abriendo ruta hacia ${siguientePedido?.direccion ?? 'destino'}',
                      ),
                      icon: const Icon(Icons.near_me_outlined, size: 20),
                      label: const Text('Iniciar navegación'),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                SizedBox(
                  width: 52,
                  height: 52,
                  child: Material(
                    color: AppColors.warningAmber,
                    borderRadius: BorderRadius.circular(14),
                    child: PopupMenuButton<String>(
                      icon: const Icon(
                        Icons.more_vert_rounded,
                        color: AppColors.textPrimary,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                      onSelected: (opcion) {
                        if (opcion == 'albaranes') {
                          _mostrarAvisoSimulado(
                            'Albaranes digitales',
                            'Mostrando ${_rutaDelDia.totalEntregas} albaranes asociados a ${_rutaDelDia.codigo}',
                          );
                        } else if (opcion == 'incidencia') {
                          _mostrarAvisoSimulado(
                            'Aviso a central',
                            'Notificando incidencia general en ruta...',
                          );
                        } else if (opcion == 'cerrar_turno') {
                          _cerrarTurno();
                        }
                      },
                      itemBuilder: (context) => const [
                        PopupMenuItem(
                          value: 'albaranes',
                          child: Row(
                            children: [
                              Icon(Icons.description_outlined, size: 20),
                              SizedBox(width: 10),
                              Text('Ver albaranes de ruta'),
                            ],
                          ),
                        ),
                        PopupMenuItem(
                          value: 'incidencia',
                          child: Row(
                            children: [
                              Icon(Icons.warning_amber_rounded, size: 20),
                              SizedBox(width: 10),
                              Text('Reportar incidencia'),
                            ],
                          ),
                        ),
                        PopupMenuDivider(),
                        PopupMenuItem(
                          value: 'cerrar_turno',
                          child: Row(
                            children: [
                              Icon(
                                Icons.logout_rounded,
                                color: AppColors.errorRed,
                                size: 20,
                              ),
                              SizedBox(width: 10),
                              Text(
                                'Cerrar turno',
                                style: TextStyle(
                                  color: AppColors.errorRed,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // Cabecera sección Próximas entregas + enlace Ver 14
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Próximas entregas',
                  style: TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                TextButton(
                  onPressed: () {
                    setState(() {
                      _verTodos = !_verTodos;
                    });
                  },
                  style: TextButton.styleFrom(
                    padding: EdgeInsets.zero,
                    minimumSize: Size.zero,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  child: Text(
                    _verTodos
                        ? 'Ver resumen'
                        : 'Ver ${_rutaDelDia.totalEntregas}',
                    style: const TextStyle(
                      color: AppColors.turquoise,
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),

            // Lista dinámica de pedidos estáticos (ListView.separated)
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: pedidosVisibles.length,
              separatorBuilder: (_, _) => const SizedBox(height: 10),
              itemBuilder: (context, index) {
                final pedido = pedidosVisibles[index];
                return PedidoListItem(
                  pedido: pedido,
                  // TODO: (2ª Eval - PMDM RA2f) Navegar a Pantalla 8 (Detalle de comanda) y Pantalla 9 (Gestionar entrega)
                  onTap: () => _mostrarAvisoSimulado(
                    'Pedido ${pedido.codigo}',
                    '${pedido.cliente} · ${pedido.direccion}',
                  ),
                );
              },
            ),
            const SizedBox(height: 14),

            // Banner inferior "Recalculando tráfico"
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              decoration: BoxDecoration(
                color: const Color(0xFFEBF0F4),
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Row(
                children: [
                  SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(
                      strokeWidth: 2.2,
                      color: AppColors.turquoise,
                    ),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Recalculando tráfico',
                          style: TextStyle(
                            color: AppColors.textPrimary,
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        Text(
                          'Buscando la ruta más rápida...',
                          style: TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _tabActual,
        backgroundColor: AppColors.navyDark,
        selectedItemColor: AppColors.turquoise,
        unselectedItemColor: AppColors.textMutedOnDark,
        type: BottomNavigationBarType.fixed,
        onTap: (index) {
          setState(() => _tabActual = index);
          if (index == 1) {
            _mostrarAvisoSimulado(
              'Escáner QR',
              'Disponible en la 2ª Evaluación para validar paquetes.',
            );
            setState(() => _tabActual = 0);
          } else if (index == 2) {
            _mostrarDialogoPerfil();
          }
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.near_me_outlined),
            label: 'Ruta',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.qr_code_scanner_rounded),
            label: 'Escáner',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline_rounded),
            label: 'Perfil',
          ),
        ],
      ),
    );
  }
}