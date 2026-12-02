# HappyBee 🐝

App móvil para apoyar a niños de 7 a 12 años en la formación de hábitos de higiene bucal, con herramientas de seguimiento para sus apoderados.

**Repositorio:** https://github.com/TheCarode/Happy-Bee-App

## Descripción

HappyBee es un MVP Android desarrollado con Flutter y Firebase. El apoderado puede crear una cuenta, administrar el perfil de un niño, iniciar una sesión guiada de cepillado y consultar el panel de seguimiento. La sesión se mantiene iniciada al cerrar y volver a abrir la app, hasta que el usuario cierra sesión explícitamente.

## Tecnologías

- **Flutter** + **Dart**
- **Firebase Authentication** (correo y contraseña)
- **Cloud Firestore** (perfiles, usuarios y sesiones)
- **Firebase Storage** (evidencia fotográfica — pendiente de activar)
- **Firebase Security Rules** (acceso por apoderado)
- **Plugin `camera`** (cámara real del dispositivo)
- **Provider** (manejo de estado)

## Estado del MVP

| Requerimiento | Estado |
| --- | --- |
| RF-01 / RF-02 — Registro, login y logout con Firebase Auth | Implementado |
| RF-03 — Perfil infantil (crear/consultar/actualizar) | En desarrollo |
| RF-05 — Registro de sesiones de cepillado | En desarrollo |
| RF-06 / RF-07 — Guía interactiva y técnica por zonas | Implementado |
| RF-08 — Evidencia con cámara real y permisos | Captura aleatoria implementada; Storage pendiente de activar |
| RF-26 — Panel del apoderado | Implementado |
| Persistencia de sesión al reiniciar la app | Implementado |

## Configuración de Firebase

- Proyecto: **HappyBee** (`happybee-6bf4f`)
- App Android: `com.example.flutter_happybee`
- ID de app: `1:308745418410:android:645d515158412c6abd02d3`
- Archivo de configuración del cliente: `lib/firebase_options.dart`
- Proveedor habilitado: **Correo electrónico/contraseña**
- Reglas de Firestore publicadas: cada apoderado solo accede a su propio documento `users/{uid}` y a sus `children` y `brushing_sessions`.
- Firebase Storage requiere plan **Blaze** para habilitarse; actualmente no está activo. Si la subida falla, la sesión se guarda en Firestore con `estadoEvidencia: "no_disponible"`.

### Cuenta de demostración

Se creó una cuenta ficticia para pruebas: `apoderado.demo@happybee.test`.
Por seguridad no se registra la contraseña en este repositorio. No se usan datos personales reales de menores.

## Instalación

```bash
flutter pub get
flutter run
```

Requisitos: Flutter SDK, Android Studio (SDK/emulador o dispositivo físico) y conexión a Internet.

## Comandos de compilación

```bash
flutter clean
flutter pub get
flutter build apk --release
flutter build appbundle --release
```

Salidas esperadas:

- `build/app/outputs/flutter-apk/app-release.apk`
- `build/app/outputs/bundle/release/app-release.aab`

## Seguridad y credenciales

- No se incluyen archivos de servicio privados, contraseñas, tokens, keystore ni claves de firma en este repositorio.
- `android/app/key.properties`, `*.jks` y `*.keystore` están excluidos por `.gitignore`.
- El keystore de firma release debe guardarse fuera del control de versiones.

## Metodología y documentación

El proyecto sigue **Spec-Driven Development (SDD)**. La documentación (`requirements.md`, `specs/`, `tasks/`, `docs/`) se incorporará en los siguientes hitos junto con el manual de marca basado en la paleta corporativa HappyBee.

## Licencia

Proyecto educativo — Módulo CP-430-0 Desarrollo de Aplicaciones Móviles.
