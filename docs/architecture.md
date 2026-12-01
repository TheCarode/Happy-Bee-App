# Arquitectura - HappyBee MVP

## Visión general
La aplicación sigue una arquitectura en capas simples separando la interfaz de usuario, la lógica de negocio (proveedores) y los servicios de Firebase.

## Capas
1. **Capa de presentación (screens/)**: Pantallas de Flutter (Welcome, Login, Register, ChildProfile, BrushingSession, ParentDashboard).
2. **Capa de estado (providers/)**: Manejo de estado con Provider (AuthProvider, ChildProvider, BrushingSessionProvider).
3. **Capa de modelos (models/)**: Clases de datos (UserModel, ChildModel, BrushingSessionModel) con serialización a Map para Firestore.
4. **Capa de servicios (services/)**: Integración con Firebase (FirebaseService, StorageService, CameraService).
5. **Capa de tema (theme/)**: Colores y tipografía corporativa de HappyBee.

## Flujo de datos
1. Usuario interactúa con la UI (Screen).
2. Screen notifica al Provider correspondiente.
3. Provider llama al Servicio de Firebase.
4. Servicio lee/escribe en Firestore, Authentication o Storage.
5. Los cambios se reflejan en la UI mediante los Streams de Provider.

## Seguridad
- Firebase Security Rules restringen acceso por `apoderadoUid`.
- No se almacenan credenciales ni keystore en el repositorio.
