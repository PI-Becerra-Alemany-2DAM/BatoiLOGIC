import 'package:flutter/material.dart';
import 'core/theme/app_theme.dart';
import 'logic/controllers/app_lifecycle_manager.dart';
import 'ui/screens/login_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const BatoiLogicApp());
}

class BatoiLogicApp extends StatefulWidget {
  const BatoiLogicApp({super.key});

  @override
  State<BatoiLogicApp> createState() => _BatoiLogicAppState();
}

class _BatoiLogicAppState extends State<BatoiLogicApp> {
  final AppLifecycleManager _lifecycleManager = AppLifecycleManager();

  @override
  void initState() {
    super.initState();
    _lifecycleManager.iniciarObservacion();
  }

  @override
  void dispose() {
    _lifecycleManager.detenerObservacion();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BatoiLOGIC Reparto',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const LoginScreen(),
    );
  }
}