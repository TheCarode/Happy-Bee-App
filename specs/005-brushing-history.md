# Especificación SDD: 005 - Historial y Panel del Apoderado

**Identificador:** 005-brushing-history  
**Nombre:** Panel del Apoderado y Historial  
**Versión:** 1.0  
**Estado:** Aprobado  

## Objetivo y descripción
Permitir que el apoderado visualice el perfil infantil, las sesiones de cepillado registradas y datos básicos de seguimiento (fecha, duración, estado, evidencia).

## Actor involucrado
- Apoderado (usuario autenticado)

## Precondiciones y dependencias
- Perfil infantil creado (RF-03).
- Al menos una sesión de cepillado registrada (RF-05).

## Flujo principal
1. El apoderado accede al Panel del Apoderado tras iniciar sesión.
2. Se muestran los perfiles infantiles asociados a su cuenta.
3. Al seleccionar un perfil, se muestra el historial de sesiones de cepillado ordenadas por fecha (más recientes primero).
4. Cada sesión muestra: fecha, hora, duración, estado (completada/incompleta) y si tiene evidencia fotográfica.
5. El apoderado puede volver a la lista de perfiles en cualquier momento.

## Flujos alternativos o de error
- No hay perfiles creados → se muestra opción para crear uno.
- No hay sesiones registradas → se muestra mensaje vacío con opción de iniciar cepillado.
- Error de conexión → mensaje de error y reintento.

## Reglas de negocio y restricciones
- El apoderado solo consulta y modifica perfiles y registros que le pertenecen (`apoderadoUid`).
- Firebase Security Rules aplican restricción a nivel de base de datos, no solo en la interfaz.
- Los datos persisten al cerrar y reabrir la app.

## Criterios de aceptación verificables
- [ ] Se visualiza el perfil infantil asociado.
- [ ] Se visualizan las sesiones registradas con datos básicos de seguimiento.
- [ ] Se puede acceder al historial desde el panel.
- [ ] Un apoderado no puede acceder a datos de otro apoderado.

## Casos de prueba relacionados
- P-11: Consultar panel e historial.
- P-10: Acceso a datos de otro apoderado (bloqueado).

## Trazabilidad
- Relacionado con RF-26 (Panel del apoderado).
- Commit ejemplo: `feat: panel del apoderado con historial`
