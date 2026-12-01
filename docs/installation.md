# Instalación y Configuración - HappyBee

## Requisitos previos
- Flutter SDK instalado (versión 3.13.2 o superior).
- Android Studio con SDK de Android.
- Cuenta de Firebase (consola.firebase.google.com).
- Cuenta de GitHub.

## Pasos de instalación

### 1. Clonar el repositorio
```bash
git clone <URL_DEL_REPOSITORIO>
cd flutter_happybee
```

### 2. Instalar dependencias
```bash
flutter pub get
```

### 3. Configurar Firebase para Android
- Ir a [Firebase Console](https://console.firebase.google.com/).
- Crear un nuevo proyecto.
- Agregar una aplicación Android (paquete: `com.example.flutter_happybee`).
- Descargar `google-services.json`.
- Colocarlo en: `android/app/src/main/google-services.json`.

### 4. Habilitar servicios en Firebase
- **Authentication**: habilitar método "Correo electrónico/contraseña".
- **Firestore**: crear base de datos en modo de prueba o bloqueado (configurar reglas).
- **Storage**: habilitar almacenamiento.

### 5. Configurar firebase_options.dart
Editar `lib/firebase_options.dart` con los valores reales de tu proyecto Firebase:
- apiKey
- appId
- messagingSenderId
- projectId
- storageBucket

### 6. Ejecutar la aplicación
```bash
flutter run
```

### 7. Generar APK release
```bash
flutter clean
flutter pub get
flutter build apk --release
```
Ruta de salida: `build/app/outputs/flutter-apk/app-release.apk`

### 8. Generar AAB firmado
```bash
flutter build appbundle --release
```
Ruta de salida: `build/app/outputs/bundle/release/app-release.aab`
