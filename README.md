
# BatoiLOGIC · App Móvil de Reparto (Flutter)

Aplicación móvil multiplataforma desarrollada en **Flutter (Dart)** para los repartidores de la empresa de distribución **BatoiLOGIC**, en el marco del Proyecto Intermodular de 2º DAM (Curso 2026/2027).

- **Autores:** Adrián Becerra Pérez y Jose Juan Alemany Marquez
- **Módulo:** Programación Multimedia y Dispositivos Móviles (PMDM) — 1ª Evaluación
- **Criterios cubiertos:** `RA2a` (Arquitectura), `RA2b` (Ciclo de vida), `RA2g` (Despliegue en AVD)

---

## 1. Alcance de la 1ª Evaluación

Siguiendo la memoria del diseño en Figma (página 9), esta primera entrega implementa las dos pantallas iniciales del flujo del repartidor con datos estáticos (*mock data*):

- **Pantalla 6 · Acceso del repartidor (`LoginScreen`):**
  Interfaz en modo oscuro de alto contraste optimizada para lectura en exteriores, formulario con validación estática de credenciales, control de intentos fallidos (máximo 3 intentos) y diálogo de ayuda contextual.

- **Pantalla 7 · Ruta del día (`RutaScreen`):**
  Vista general de la jornada (`Ruta 07 · Alcoy centro`) con cabecera identificativa, 3 indicadores KPI (`14 ENTREGAS`, `27 km`, `16:35 FIN EST.`), previsualización del mapa con la próxima parada, menú de acciones rápidas, lista dinámica de próximas entregas (`SIGUIENTE` / `PENDIENTE`), aviso de estado de tráfico y barra de navegación inferior (`Ruta`, `Escáner`, `Perfil`).

---

## 2. Arquitectura de la Aplicación (PMDM: RA2a)

El proyecto sigue una arquitectura en tres capas desacopladas dentro de `lib/` para separar la interfaz de usuario, la lógica de negocio y el acceso a datos:

### Capa Core (`lib/core/`)

- `constants/app_colors.dart`: Paleta oficial BatoiLOGIC (azul marino oscuro, turquesa de acento y colores semánticos).
- `theme/app_theme.dart`: Configuración global de `ThemeData` (Material 3).

### Capa de Acceso a Datos (`lib/data/`)

- `models/pedido.dart`: Modelo `Pedido` y enumeración `EstadoPedido`.
- `models/repartidor.dart`: Modelo `Repartidor`.
- `models/ruta.dart`: Modelo `Ruta` del día.
- `repositories/mock_reparto_repository.dart`: Repositorio de datos estáticos con marcas `// TODO:` para la futura integración con SQLite y API REST.

### Capa de Lógica de Negocio (`lib/logic/`)

- `controllers/app_lifecycle_manager.dart`: Observador global del ciclo de vida mediante `WidgetsBindingObserver`.
- `controllers/login_controller.dart`: Lógica de autenticación estática y contador de intentos fallidos.

### Capa de Interfaz de Usuario (`lib/ui/`)

- `screens/login_screen.dart`: Pantalla 6 (Acceso del repartidor).
- `screens/ruta_screen.dart`: Pantalla 7 (Ruta del día y lista de comandas).
- `widgets/kpi_card.dart`: Tarjeta reutilizable de indicadores KPI.
- `widgets/pedido_list_item.dart`: Elemento de lista de entrega (`SIGUIENTE` / `PENDIENTE`).
- `widgets/ruta_mapa_preview.dart`: Vista previa del trazado de ruta y próxima parada.

### Punto de entrada (`lib/main.dart`)

Inicialización de la aplicación y enlace del observador de ciclo de vida.

### Evolución prevista (`// TODO:`)

El código incluye marcas `// TODO:` documentando la transición hacia las siguientes evaluaciones:

- **2ª Evaluación (RA2f):** Persistencia de sesión con SharedPreferences, almacenamiento local de comandas en SQLite para modo offline, y navegación a las pantallas 8 (Detalle de comanda) y 9 (Gestionar entrega).

- **3ª Evaluación (RA2c, RA2d, RA2e):** Conexión asíncrona (`async/await`) con la API REST, integración real de Google Maps y envío periódico de geolocalización GPS mediante `Timer`.

---

## 3. Gestión del Ciclo de Vida (PMDM: RA2b)

Se ha implementado el control del ciclo de vida tanto a nivel de aplicación global como a nivel de widget:

### Nivel de Aplicación (`AppLifecycleManager` + `BatoiLogicApp`)

Implementa el mixin `WidgetsBindingObserver` registrándose en `initState()` y liberándose en `dispose()`. Intercepta `didChangeAppLifecycleState(AppLifecycleState state)` para registrar en consola los cambios entre `resumed`, `inactive`, `paused`, `hidden` y `detached` (preparado para pausar/reanudar el envío GPS y guardar estado al pasar a segundo plano).

### Nivel de Widgets (`StatefulWidget`)

- **`LoginScreen`:** Inicializa los `TextEditingController` en `initState()` y los libera explícitamente en `dispose()` para evitar fugas de memoria.
- **`RutaScreen`:** Carga la ruta asignada al repartidor autenticado en `initState()` y libera los recursos de pantalla en `dispose()`.

---

## 4. Credenciales y Datos Estáticos de Prueba

Para probar la aplicación en el emulador sin conexión a servidor externo, `MockRepartoRepository` dispone de los siguientes registros:

### Usuarios de prueba

| ID Empleado | Contraseña | Nombre | Vehículo asignado |
|---|---|---|---|
| `REP-001` (por defecto) | `1234` | Adrián Becerra | `TR-07 · 8154 LRP` |
| `REP-002` | `1234` | Jose Juan Alemany | `TR-12 · 2471 MBC` |

### Pedidos cargados en Ruta 07 · Alcoy centro

- `#BL-10482` · Abdul Rehman — C/ Sant Nicolau, 18 · 2.º B (11:20 · SIGUIENTE)
- `#BL-10477` · Iñaki Roselló — C/ Sant Llorenç, 7 · Bajo (11:35 · PENDIENTE)
- `#BL-10479` · Kike Navarro — Av. País Valencià, 42 · 4.º A (11:50 · PENDIENTE)
- `#BL-10478` · Guillem Ordiñana — Pl. d’Espanya, 3 · 1.º (12:05 · PENDIENTE)
- `#BL-10481` · Pablo Samuel — C/ Alameda Camilo Sesto, 14 (12:25 · PENDIENTE)

---

## 5. Pruebas de Despliegue en AVD (`PMDM: RA2g`)

La aplicación ha sido compilada y verificada en Android Studio sobre el emulador **Pixel 7 Pro (API 37.2)** sin desbordamientos visuales (*overflow*):

### Pantalla 6 · Acceso del repartidor (Login)

- **Estado inicial:**

  ![Login inicial](docs/screenshots/01_login_inicial.png)

- **Validación de error (control de intentos):**

  ![Login error](docs/screenshots/02_login_error.png)

### Pantalla 7 · Ruta del día y pedidos

- **Vista resumen (KPIs, mapa y entrega siguiente):**

  ![Ruta resumen](docs/screenshots/03_ruta_resumen.png)

- **Lista completa de entregas desplegada:**

  ![Ruta lista](docs/screenshots/04_ruta_lista_completa.png)

### Gestión del ciclo de vida (`PMDM: RA2b`)

- **Trazas `PAUSED` y `RESUMED` en Logcat:**

  ![Ciclo de vida](docs/screenshots/05_ciclo_vida_logcat.png)

---

## 6. Flujo de Ramas y Metodología Git

El desarrollo se ha organizado mediante tablero Kanban y ramas independientes por actividad fusionadas progresivamente sobre `develop` y `main`:

- `main`: Rama estable de entrega final.
- `develop`: Rama de integración continua de funcionalidades.
- `feature/T1-arquitectura-inicial`: Estructura de capas (`core`, `data`, `logic`, `ui`) y `TODOs` base.
- `feature/T2-modelos-repositorio-estatico`: Entidades `Repartidor`, `Pedido`, `Ruta` y `MockRepartoRepository`.
- `feature/T3-tema-y-colores`: Paleta corporativa y `AppTheme`.
- `feature/T4-T5-pantalla-login`: Maquetación en modo oscuro y validación con límite de intentos.
- `feature/T6-T7-pantalla-ruta-pedidos`: Cabecera, KPIs, mapa estático, menú de opciones y lista dinámica de pedidos.
- `feature/T8-ciclo-de-vida`: Implementación de `WidgetsBindingObserver` y ciclo de vida de widgets.
- `feature/T9-T10-pruebas-avd-y-readme`: Capturas en AVD y documentación completa del proyecto.

