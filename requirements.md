# Requerimientos - HappyBee MVP

## Requerimientos funcionales seleccionados

| ID | Funcionalidad | Descripción |
|----|---------------|-------------|
| RF-01 / RF-02 | Usuarios y autenticación | Registro, inicio y cierre de sesión con Firebase Authentication (rol: apoderado). |
| RF-03 | Perfil infantil | Crear, consultar y actualizar al menos un perfil infantil asociado al apoderado autenticado. |
| RF-05 | Registro de cepillado | Guardar fecha, hora, duración, estado y asociación al perfil infantil. |
| RF-06 | Guía interactiva | Experiencia visual guiada de aproximadamente 2 minutos. |
| RF-07 | Técnica de cepillado | Instrucciones visuales del movimiento de barrido y orientación por zonas. |
| RF-08 | Evidencia mediante cámara | Captura de fotografía real, aleatoria y solo durante una sesión activa, previa autorización. |
| RF-26 | Panel del apoderado | Visualizar perfil, sesiones registradas y datos básicos de seguimiento. |

## Requerimientos no funcionales
- **Persistencia:** Los datos deben mantenerse al cerrar y volver a abrir la aplicación.
- **Seguridad:** Firebase Security Rules para proteger perfiles, sesiones y evidencias. Un apoderado solo puede acceder a sus propios datos.
- **Cámara real:** Debe usarse la cámara real del dispositivo Android. No se aceptan imágenes precargadas.
- **Plataforma:** Solo Android (APK release + AAB firmado).
- **Datos ficticios:** Para demostraciones, no se deben recopilar fotografías ni datos personales reales de menores.

## Fuera de alcance
No se exige: escaneo de alimentos, evaluación nutricional, catálogo de colaciones, citas odontológicas, servicios profesionales, pagos, suscripciones, notificaciones push, sincronización offline avanzada, dashboard estadístico avanzado, versión web ni versión iOS.
