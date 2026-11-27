import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

class RutaMapaPreview extends StatelessWidget {
  final String proximaDireccion;

  const RutaMapaPreview({
    super.key,
    required this.proximaDireccion,
  });

  @override
  Widget build(BuildContext context) {
    // TODO: (3ª Eval - PMDM RA2d) Sustituir vista previa estática por widget interactivo de Google Maps con GPS en tiempo real
    return Container(
      height: 185,
      width: double.infinity,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: const Color(0xFFE6EFEA),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.borderLight),
      ),
      child: Stack(
        children: [
          // Trazado simulado de calles y ruta turquesa
          CustomPaint(
            size: const Size(double.infinity, 185),
            painter: _RutaMapaPainter(),
          ),

          // Tarjeta flotante "PRÓXIMA PARADA" arriba a la izquierda
          Positioned(
            top: 12,
            left: 12,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: AppColors.cardWhite,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.06),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'PRÓXIMA PARADA',
                    style: TextStyle(
                      color: AppColors.turquoise,
                      fontSize: 10,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.5,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '$proximaDireccion · 4 min',
                    style: const TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Pin naranja de destino
          Positioned(
            top: 48,
            right: 26,
            child: Container(
              width: 34,
              height: 34,
              decoration: const BoxDecoration(
                color: AppColors.warningAmber,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.location_on_outlined,
                color: Colors.white,
                size: 20,
              ),
            ),
          ),

          // Icono central del camión en ruta
          Center(
            child: Container(
              margin: const EdgeInsets.only(top: 18),
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: AppColors.navyDark,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.white, width: 2),
              ),
              child: const Icon(
                Icons.local_shipping_outlined,
                color: Colors.white,
                size: 20,
              ),
            ),
          ),

          // Franja inferior azul suave simulando río/avenida
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            height: 22,
            child: Container(color: const Color(0xFFD3E7EE)),
          ),
        ],
      ),
    );
  }
}

class _RutaMapaPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final streetPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.85)
      ..strokeWidth = 6
      ..style = PaintingStyle.stroke;

    final routePaint = Paint()
      ..color = AppColors.turquoise
      ..strokeWidth = 4.5
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    // Calles secundarias blancas
    final calles = Path()
      ..moveTo(size.width * 0.25, 0)
      ..lineTo(size.width * 0.35, size.height)
      ..moveTo(size.width * 0.68, 0)
      ..lineTo(size.width * 0.62, size.height)
      ..moveTo(0, size.height * 0.58)
      ..quadraticBezierTo(
        size.width * 0.5,
        size.height * 0.42,
        size.width,
        size.height * 0.48,
      );
    canvas.drawPath(calles, streetPaint);

    // Línea principal de la ruta en turquesa
    final ruta = Path()
      ..moveTo(size.width * 0.14, size.height * 0.88)
      ..quadraticBezierTo(
        size.width * 0.45,
        size.height * 0.72,
        size.width * 0.52,
        size.height * 0.45,
      )
      ..quadraticBezierTo(
        size.width * 0.62,
        size.height * 0.08,
        size.width * 0.95,
        size.height * 0.12,
      );
    canvas.drawPath(ruta, routePaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}