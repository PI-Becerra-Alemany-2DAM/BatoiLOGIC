import 'package:flutter/material.dart';
import 'ui/screens/login_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const BatoiLogicApp());
}

class BatoiLogicApp extends StatelessWidget {
  const BatoiLogicApp({super.key});

  @override
  Widget build(BuildContext context) {
    // TODO: (T3) Extraer ThemeData a lib/core/theme/app_theme.dart con la paleta oficial
    return MaterialApp(
      title: 'BatoiLOGIC Reparto',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF0A1E2E)),
        useMaterial3: true,
      ),
      home: const LoginScreen(),
    );
  }
}