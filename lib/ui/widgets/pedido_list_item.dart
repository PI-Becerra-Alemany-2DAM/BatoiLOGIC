import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../data/models/pedido.dart';

class PedidoListItem extends StatelessWidget {
  final Pedido pedido;
  final VoidCallback onTap;

  const PedidoListItem({
    super.key,
    required this.pedido,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final bool esSiguiente = pedido.estado == EstadoPedido.siguiente;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        decoration: BoxDecoration(
          color: esSiguiente ? AppColors.turquoiseSoft : AppColors.cardWhite,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: esSiguiente ? AppColors.turquoise : AppColors.borderLight,
            width: esSiguiente ? 1.8 : 1,
          ),
        ),
        child: Row(
          children: [
            // Columna izquierda: Hora y estado
            SizedBox(
              width: 72,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    pedido.horaEstimada,
                    style: const TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 15,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    esSiguiente ? 'SIGUIENTE' : 'PENDIENTE',
                    style: TextStyle(
                      color: esSiguiente
                          ? AppColors.turquoise
                          : AppColors.textSecondary,
                      fontSize: 10,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.4,
                    ),
                  ),
                ],
              ),
            ),

            // Separador vertical
            Container(
              width: 1,
              height: 36,
              color: AppColors.borderLight,
              margin: const EdgeInsets.symmetric(horizontal: 10),
            ),

            // Columna central: Código, cliente y dirección
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${pedido.codigo} · ${pedido.cliente}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    pedido.direccion,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(width: 8),
            const Icon(
              Icons.chevron_right_rounded,
              color: AppColors.textSecondary,
              size: 20,
            ),
          ],
        ),
      ),
    );
  }
}