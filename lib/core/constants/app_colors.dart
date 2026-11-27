import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // Paleta principal BatoiLOGIC
  static const Color navyDark = Color(0xFF0A1E2E);      // Fondos oscuros, AppBar y botones primarios
  static const Color navySurface = Color(0xFF132C40);   // Superficies elevadas en modo oscuro
  static const Color turquoise = Color(0xFF14B8A6);     // Acento principal y estado activo/siguiente
  static const Color turquoiseSoft = Color(0xFFE6F7F5); // Fondo suave para resaltados (SIGUIENTE)

  // Fondos claros (Pantalla Ruta del día y tarjetas)
  static const Color backgroundLight = Color(0xFFF4F7F9);
  static const Color cardWhite = Color(0xFFFFFFFF);
  static const Color borderLight = Color(0xFFE2E8F0);

  // Textos
  static const Color textPrimary = Color(0xFF0F172A);
  static const Color textSecondary = Color(0xFF64748B);
  static const Color textOnDark = Color(0xFFFFFFFF);
  static const Color textMutedOnDark = Color(0xFF94A3B8);

  // Colores semánticos de estado
  static const Color success = Color(0xFF10B981);
  static const Color warningAmber = Color(0xFFF59E0B);  // Botón secundario / avisos
  static const Color errorRed = Color(0xFFDC2626);      // Texto e icono de error
  static const Color errorBgSoft = Color(0xFFFEE2E2);   // Banner de error de credenciales
}