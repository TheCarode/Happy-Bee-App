# Modelo de Datos - Firestore

## Colecciones

### users/{uid}
| Campo | Tipo | Descripción |
|-------|------|-------------|
| uid | string | ID de autenticación de Firebase |
| email | string | Correo electrónico del apoderado |
| nombre | string | Nombre completo del apoderado |
| rol | string | Siempre "apoderado" |
| createdAt | timestamp | Fecha de creación |

### children/{childId}
| Campo | Tipo | Descripción |
|-------|------|-------------|
| childId | string | ID único del perfil infantil |
| apoderadoUid | string | UID del apoderado dueño del perfil |
| nombre | string | Nombre del niño |
| edad | number | Edad (7-12 años) |
| avatarUrl | string? | URL de la foto de perfil en Storage |

### brushing_sessions/{sessionId}
| Campo | Tipo | Descripción |
|-------|------|-------------|
| sessionId | string | ID único de la sesión |
| childId | string | ID del perfil infantil asociado |
| apoderadoUid | string | UID del apoderado |
| fecha | timestamp | Fecha y hora de la sesión |
| duracion | number | Duración en segundos |
| estado | string | "completada", "incompleta", "sin_evidencia" |
| evidenciaUrl | string? | URL de la foto en Firebase Storage |
| estadoEvidencia | string | "capturada", "pendiente", "no_disponible", "denegado" |

## Reglas de Seguridad (Firestore)
- `users/{uid}`: solo el usuario autenticado con ese uid puede leer/escribir.
- `children/{childId}`: solo lectura/escritura si `resource.data.apoderadoUid == request.auth.uid`.
- `brushing_sessions/{sessionId}`: solo lectura/escritura si `resource.data.apoderadoUid == request.auth.uid`.
