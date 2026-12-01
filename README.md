# HappyBee

App móvil para apoyar a niños de 7 a 12 años en la formación de hábitos de higiene bucal, con herramientas de seguimiento para sus apoderados.

## Descripción
HappyBee es una aplicación Android desarrollada con Flutter y Firebase que permite a los apoderados (padres/madres/tutores) crear perfiles infantiles, guiar sesiones de cepillado de 2 minutos, capturar evidencia fotográfica con la cámara real y hacer seguimiento de los cepillados desde un panel dedicado.

## Tecnologías
- **Flutter** + Dart
- **Firebase Authentication** (correo y contraseña)
- **Cloud Firestore** (base de datos)
- **Firebase Storage** (fotografías de evidencia)
- **Firebase Security Rules** (seguridad de datos)
- **Plugin camera** (cámara real de Android)
- **Provider** (manejo de estado)

## Estructura del repositorio
```
happybee/
├── requirements.md
├── specs/
│   ├── 001-authentication.md
│   ├── 002-child-profile.md
│   ├── 003-brushing-experience.md
│   ├── 004-camera-evidence.md
│   └── 005-brushing-history.md
├── tasks/
│   ├── implementation-plan.md
│   └── test-plan.md
├── docs/
│   ├── architecture.md
│   ├── database-model.md
│   ├── installation.md
│   ├── user-manual.md
│   └── brand-guidelines.md
├── assets/
│   └── brand/
│       ├── logo/
│       ├── typography/
│       └── brand-guidelines.md
├── assets/
│   └── icon/
│       └── happybee.png
├── lib/
│   ├── main.dart
│   ├── firebase_options.dart
│   ├── theme/app_theme.dart
│   ├── models/
│   ├── services/
│   ├── providers/
│   └── screens/
├── android/
└── README.md
```

## Instalación rápida
Consulta `docs/installation.md` para los pasos detallados de configuración de Firebase y ejecución del proyecto.

## Requerimientos implementados
- RF-01 / RF-02: Autenticación (registro, login, logout)
- RF-03: Perfil infantil (CRUD)
- RF-05: Registro de cepillado (fecha, hora, duración, estado)
- RF-06: Guía interactiva de 2 minutos
- RF-07: Técnica de cepillado por zonas
- RF-08: Evidencia con cámara real
- RF-26: Panel del apoderado

## Distribución
- APK release: `flutter build apk --release`
- AAB firmado: `flutter build appbundle --release`

## Licencia
Proyecto educativo - Módulo CP-430-0 Desarrollo de Aplicaciones Móviles.
