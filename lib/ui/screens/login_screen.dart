import 'package:flutter/material.dart';

// TODO: (T4 y T5) Implementar maquetación de Pantalla 6 (Acceso del repartidor) y validación estática
// TODO: (T8) Añadir WidgetsBindingObserver para gestionar el ciclo de vida de la aplicación
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Color(0xFF0A1E2E),
      body: Center(
        child: Text(
          'BatoiLOGIC - Acceso Repartidor (En construcción)',
          style: TextStyle(color: Colors.white),
        ),
      ),
    );
  }
}