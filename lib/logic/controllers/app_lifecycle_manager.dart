import 'package:flutter/widgets.dart';

class AppLifecycleManager with WidgetsBindingObserver {
  AppLifecycleState _estadoActual = AppLifecycleState.resumed;

  AppLifecycleState get estadoActual => _estadoActual;

  void iniciarObservacion() {
    WidgetsBinding.instance.addObserver(this);
    debugPrint('[BatoiLOGIC Lifecycle] Observador global registrado.');
  }

  void detenerObservacion() {
    WidgetsBinding.instance.removeObserver(this);
    debugPrint('[BatoiLOGIC Lifecycle] Observador global liberado.');
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    _estadoActual = state;
    switch (state) {
      case AppLifecycleState.resumed:
        debugPrint('[BatoiLOGIC Lifecycle] App en primer plano (RESUMED).');
        // TODO: (3ª Eval - PMDM RA2d) Reanudar Timer periódico de envío de geolocalización GPS al servidor
        break;
      case AppLifecycleState.inactive:
        debugPrint('[BatoiLOGIC Lifecycle] App inactiva (INACTIVE).');
        break;
      case AppLifecycleState.paused:
        debugPrint('[BatoiLOGIC Lifecycle] App en segundo plano (PAUSED).');
        // TODO: (2ª Eval - PMDM RA2f) Guardar estado temporal de la ruta en SQLite/SharedPreferences
        break;
      case AppLifecycleState.detached:
        debugPrint('[BatoiLOGIC Lifecycle] Motor de la app desconectado (DETACHED).');
        break;
      case AppLifecycleState.hidden:
        debugPrint('[BatoiLOGIC Lifecycle] App oculta (HIDDEN).');
        break;
    }
  }
}