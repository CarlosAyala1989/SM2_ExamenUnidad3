# IngresoUPT

Sistema de identidad digital y control de acceso para la Universidad Privada de Tacna.

## Arquitectura obligatoria

```text
Flutter → HTTPS/REST → Node.js → MySQL
```

La aplicación móvil nunca se conecta directamente a MySQL. El backend concentra autenticación institucional e intranet, sesiones, roles, geocerca, OTP/nonce, credenciales QR temporales, prevención de reutilización y auditoría. La contraseña y el CAPTCHA de la intranet no se persisten.

## Taller 02 · funcionalidad vertical

Se implementó la consulta del perfil de identidad digital mediante MVVM + repositorio y dominio ligero:

- Entidad y contrato en `domain/`.
- DTO, mapeador, fuente remota y repositorio concreto en `data/`.
- Estados, ViewModel sin dependencia de Flutter y vista en `presentation/`.
- Estados de carga, datos, vacío y error con reintento.
- API Node.js protegida por una sesión de demostración configurable.
- Tres pruebas unitarias del ViewModel ejecutables sin emulador.

## Configuración local del incremento

### Backend

```bash
cd api-seguridad-backend
cp .env.example .env
# Definir DEMO_SESSION_TOKEN con un valor temporal solo para desarrollo.
npm ci
npm test
npm start
```

El adaptador `memory` es exclusivo del taller. `PROFILE_SCENARIO` acepta `success`, `empty` o `error` para demostrar los cuatro estados sin usar información personal real.

### Flutter

```bash
cd aplicacion_estudiante
flutter pub get
flutter analyze
flutter test --coverage
flutter run \
  --dart-define=API_BASE_URL=http://10.0.2.2:3000 \
  --dart-define=DEMO_SESSION_TOKEN=<mismo-valor-local>
```

En producción, `DevelopmentSessionTokenProvider` debe sustituirse por un adaptador de almacenamiento seguro; no se debe compilar un token real dentro de la aplicación.

## Documentación del taller

- Decisiones: `docs/decisiones/`
- Arquitectura: `docs/arquitectura/`
- Definition of Done: `docs/equipo/DEFINITION_OF_DONE.md`
- Evidencias: `docs/evidencias/S02/`
- Pruebas de humo: `spikes/`

## Equipo

- Carlos Ayala Ramos — 2022074266 — `CarlosAyala1989`
- María del Rosario Delgado — 2026087688 — `rosario-code`
- Jefferson Rosas Chambilla — 2021072618 — `Ankluna72`

# SM2_ExamenUnidad3

## Examen práctico de Unidad III · Tipo 3

### Ítem 1: compilación después de pruebas

El workflow `.github/workflows/build.yml` trabaja con `aplicacion_estudiante` en los push y pull request dirigidos a `main`. El job `build` depende de `test`, que ejecuta `flutter analyze` y `flutter test`; después genera el APK y el AAB de release y publica ambos durante 7 días con el nombre `app-<versión>-<número de ejecución>`. Se fija Flutter 3.44.0, compatible con el SDK Dart declarado por la app.

Cambios realizados:

- Se agregó el workflow de análisis, pruebas, compilación y publicación del artefacto.
- La versión del artefacto se obtiene de `aplicacion_estudiante/pubspec.yaml`.
- Flutter 3.44.0 se usa en ambos jobs para que las herramientas sean consistentes.
- Se habilitó caché de Gradle para reducir las descargas del build Android.

Archivos afectados:

- `.github/workflows/build.yml`
- `README.md`

### Ítem 2: firma con GitHub Secrets

El job `build` reconstruye el keystore temporalmente en el ejecutor usando `KEYSTORE_BASE64`. Gradle lee `KEYSTORE_PATH`, `KEYSTORE_PASSWORD`, `KEY_ALIAS` y `KEY_PASSWORD` desde variables de entorno; luego `apksigner verify --print-certs` muestra el certificado y falla si encuentra `CN=Android Debug`.

Cambios realizados:

- Se configuró la firma release para usar el keystore de GitHub Secrets.
- Se excluyeron keystores y `key.properties` de Git.
- Se agregó la verificación del certificado del APK antes de generar el AAB.

Archivos afectados:

- `.github/workflows/build.yml`
- `.gitignore`
- `aplicacion_estudiante/android/app/build.gradle.kts`
- `README.md`

### Ítem 3: versión y número de compilación

El workflow calcula `versionName` desde la etiqueta `vX.Y.Z` cuando el evento viene de un tag; para ramas y pull requests usa la versión de `pubspec.yaml`. En ambos APK y AAB, `versionCode` toma `github.run_number`. La pantalla `Acerca de` lee `versionName` y `versionCode` del paquete Android en tiempo de ejecución con `package_info_plus` y se abre desde Bienvenida.

Archivos afectados:

- `.github/workflows/build.yml`
- `aplicacion_estudiante/pubspec.yaml`
- `aplicacion_estudiante/pubspec.lock`
- `aplicacion_estudiante/lib/features/app_info/presentation/views/acerca_de_page.dart`
- `aplicacion_estudiante/lib/features/login_estudiante/presentation/views/bienvenida_page.dart`
- `aplicacion_estudiante/lib/core/di/app_dependencies.dart`
- `docs/evidencias/U3/README.md`
- `docs/evidencias/U3/punto3-version-run5.png`
- `README.md`
