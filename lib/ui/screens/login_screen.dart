import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../logic/controllers/login_controller.dart';
import 'ruta_screen.dart';

// TODO: (T8) Añadir WidgetsBindingObserver para gestionar el ciclo de vida global de la app
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final LoginController _loginController = LoginController();
  late final TextEditingController _idController;
  late final TextEditingController _passwordController;

  bool _recordarAcceso = true;
  bool _ocultarPassword = true;
  String? _mensajeError;

  @override
  void initState() {
    super.initState();
    // Pre-rellenamos REP-042 como sugiere el mockup para agilizar pruebas en exteriores/AVD
    _idController = TextEditingController(text: 'REP-042');
    _passwordController = TextEditingController();
  }

  @override
  void dispose() {
    _idController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _procesarInicioTurno() {
    FocusScope.of(context).unfocus();

    final resultado = _loginController.iniciarTurno(
      idEmpleado: _idController.text,
      password: _passwordController.text,
    );

    if (resultado.exito && resultado.repartidor != null) {
      setState(() => _mensajeError = null);

      // TODO: (2ª Eval - PMDM RA2f) Persistir _recordarAcceso e ID en SharedPreferences
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (_) => RutaScreen(repartidor: resultado.repartidor!),
        ),
      );
    } else {
      setState(() {
        _mensajeError = resultado.mensajeError;
      });
    }
  }

  void _mostrarDialogoAyuda() {
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Soporte de acceso'),
        content: const Text(
          'Credenciales de prueba (1ª Evaluación):\n\n'
              '• ID empleado: REP-042\n'
              '• Contraseña: 1234\n\n'
              'En caso de bloqueo en ruta, contacta con el centro logístico de Batoi.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Entendido'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.navyDark,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Logotipo superior BatoiLOGIC
              Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: AppColors.turquoise,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(
                      Icons.route_rounded,
                      color: Colors.white,
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 12),
                  RichText(
                    text: const TextSpan(
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.5,
                      ),
                      children: [
                        TextSpan(
                          text: 'Batoi',
                          style: TextStyle(color: AppColors.textOnDark),
                        ),
                        TextSpan(
                          text: 'LOGIC',
                          style: TextStyle(color: AppColors.turquoise),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // Etiqueta APP DE REPARTO
              Container(
                padding:
                const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: AppColors.navySurface,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: AppColors.turquoise.withValues(alpha: 0.4),
                  ),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.circle_outlined,
                      size: 12,
                      color: AppColors.turquoise,
                    ),
                    SizedBox(width: 8),
                    Text(
                      'APP DE REPARTO',
                      style: TextStyle(
                        color: AppColors.textOnDark,
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1.1,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // Titular principal
              const Text(
                'Buenos días. Tu ruta\nte espera.',
                style: TextStyle(
                  color: AppColors.textOnDark,
                  fontSize: 32,
                  fontWeight: FontWeight.w700,
                  height: 1.15,
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'Accede con tus credenciales de empleado.',
                style: TextStyle(
                  color: AppColors.textMutedOnDark,
                  fontSize: 15,
                ),
              ),
              const SizedBox(height: 28),

              // Tarjeta blanca del formulario
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppColors.cardWhite,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'ID de empleado',
                      style: TextStyle(
                        color: AppColors.textPrimary,
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      controller: _idController,
                      textCapitalization: TextCapitalization.characters,
                      textInputAction: TextInputAction.next,
                      decoration: const InputDecoration(
                        hintText: 'REP-042',
                        prefixIcon: Icon(
                          Icons.badge_outlined,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ),
                    const SizedBox(height: 18),
                    const Text(
                      'Contraseña',
                      style: TextStyle(
                        color: AppColors.textPrimary,
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      controller: _passwordController,
                      obscureText: _ocultarPassword,
                      textInputAction: TextInputAction.done,
                      onSubmitted: (_) => _procesarInicioTurno(),
                      decoration: InputDecoration(
                        hintText: 'Introduce tu contraseña',
                        prefixIcon: const Icon(
                          Icons.lock_outline_rounded,
                          color: AppColors.textSecondary,
                        ),
                        suffixIcon: IconButton(
                          icon: Icon(
                            _ocultarPassword
                                ? Icons.visibility_outlined
                                : Icons.visibility_off_outlined,
                            color: AppColors.textSecondary,
                          ),
                          onPressed: () {
                            setState(() {
                              _ocultarPassword = !_ocultarPassword;
                            });
                          },
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),

                    // Fila Recordar acceso + ¿Necesitas ayuda?
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        InkWell(
                          onTap: () {
                            setState(() {
                              _recordarAcceso = !_recordarAcceso;
                            });
                          },
                          borderRadius: BorderRadius.circular(6),
                          child: Row(
                            children: [
                              SizedBox(
                                width: 22,
                                height: 22,
                                child: Checkbox(
                                  value: _recordarAcceso,
                                  activeColor: AppColors.turquoise,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(5),
                                  ),
                                  onChanged: (valor) {
                                    setState(() {
                                      _recordarAcceso = valor ?? false;
                                    });
                                  },
                                ),
                              ),
                              const SizedBox(width: 8),
                              const Text(
                                'Recordar acceso',
                                style: TextStyle(
                                  color: AppColors.textPrimary,
                                  fontSize: 13,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                        TextButton(
                          onPressed: _mostrarDialogoAyuda,
                          style: TextButton.styleFrom(
                            padding: EdgeInsets.zero,
                            minimumSize: Size.zero,
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          ),
                          child: const Text(
                            '¿Necesitas ayuda?',
                            style: TextStyle(
                              color: AppColors.turquoise,
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),

                    // Botón principal Iniciar turno
                    ElevatedButton.icon(
                      onPressed: _loginController.bloqueado
                          ? null
                          : _procesarInicioTurno,
                      icon: const Icon(Icons.arrow_forward_rounded, size: 20),
                      label: const Text('Iniciar turno'),
                    ),
                  ],
                ),
              ),

              // Banner de error dinámico (igual al mockup cuando fallan credenciales)
              if (_mensajeError != null) ...[
                const SizedBox(height: 18),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: AppColors.errorBgSoft,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: AppColors.errorRed.withValues(alpha: 0.35),
                    ),
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.error_outline_rounded,
                        color: AppColors.errorRed,
                        size: 22,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Error de acceso',
                              style: TextStyle(
                                color: AppColors.textPrimary,
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              _mensajeError!,
                              style: const TextStyle(
                                color: AppColors.textSecondary,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],

              const SizedBox(height: 22),

              // Nota de accesibilidad en exteriores
              const Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.wb_sunny_outlined,
                    color: AppColors.warningAmber,
                    size: 18,
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Interfaz optimizada para alto contraste y lectura en exteriores.',
                      style: TextStyle(
                        color: AppColors.textMutedOnDark,
                        fontSize: 12,
                        height: 1.4,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}