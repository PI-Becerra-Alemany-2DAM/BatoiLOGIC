import '../../data/models/repartidor.dart';
import '../../data/repositories/mock_reparto_repository.dart';

class LoginResult {
  final bool exito;
  final Repartidor? repartidor;
  final String? mensajeError;

  const LoginResult({
    required this.exito,
    this.repartidor,
    this.mensajeError,
  });
}

class LoginController {
  final MockRepartoRepository _repository;
  static const int maxIntentos = 3;
  int _intentosFallidos = 0;

  LoginController({MockRepartoRepository? repository})
      : _repository = repository ?? MockRepartoRepository();

  int get intentosRestantes => maxIntentos - _intentosFallidos;
  bool get bloqueado => _intentosFallidos >= maxIntentos;

  LoginResult iniciarTurno({
    required String idEmpleado,
    required String password,
  }) {
    if (bloqueado) {
      return const LoginResult(
        exito: false,
        mensajeError: 'Acceso bloqueado por seguridad. Contacta con central.',
      );
    }

    if (idEmpleado.trim().isEmpty || password.trim().isEmpty) {
      return const LoginResult(
        exito: false,
        mensajeError: 'Introduce tu ID de empleado y contraseña.',
      );
    }

    final repartidor = _repository.autenticarRepartidor(idEmpleado, password);

    if (repartidor != null) {
      _intentosFallidos = 0;
      return LoginResult(exito: true, repartidor: repartidor);
    }

    _intentosFallidos++;
    if (bloqueado) {
      return const LoginResult(
        exito: false,
        mensajeError: 'Has superado el límite de 3 intentos. Contacta con central.',
      );
    }

    return LoginResult(
      exito: false,
      mensajeError:
      'Credenciales incorrectas. Quedan $intentosRestantes intentos.',
    );
  }
}