# Plan de Pruebas - HappyBee MVP

## Matriz mínima de pruebas funcionales

| ID | Escenario | Resultado esperado | Estado |
|----|-----------|-------------------|--------|
| P-01 | Registro con datos válidos | Cuenta creada en Firebase Authentication | Pendiente |
| P-02 | Inicio de sesión con credenciales válidas | Acceso a la app y perfil autorizado | Pendiente |
| P-03 | Inicio de sesión con credenciales inválidas | Acceso rechazado y mensaje comprensible | Pendiente |
| P-04 | Crear y editar perfil infantil | Datos guardados y recuperados desde Firestore | Pendiente |
| P-05 | Cerrar y volver a abrir la app | Los datos persisten y la sesión se gestiona correctamente | Pendiente |
| P-06 | Iniciar sesión de cepillado | Temporizador y guía visual comienzan correctamente | Pendiente |
| P-07 | Captura aleatoria durante sesión activa | Cámara real captura una fotografía tras autorización | Pendiente |
| P-08 | Permiso de cámara denegado | La sesión puede continuar/finalizar y queda sin evidencia | Pendiente |
| P-09 | Finalizar sesión | Se guarda fecha, duración, estado y perfil asociado | Pendiente |
| P-10 | Acceso a datos de otro apoderado | La solicitud se bloquea mediante reglas de seguridad | Pendiente |
| P-11 | Consultar panel e historial | Se muestran los registros del perfil autorizado | Pendiente |
| P-12 | Instalar APK release | La aplicación se instala y ejecuta en Android | Pendiente |

## Condiciones críticas (no negociables)
- Autenticación real con Firebase (no simulada).
- Persistencia real en Firestore (no datos locales simulados).
- Cámara real del dispositivo Android.
- Temporizador y guía interactiva funcionando.
- APK release instalable.
- AAB firmado.

Una falla de cámara debidamente manejada no debe impedir guardar la sesión sin evidencia.
