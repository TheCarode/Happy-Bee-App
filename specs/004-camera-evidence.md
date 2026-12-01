# Especificación SDD: 004 - Evidencia mediante Cámara

**Identificador:** 004-camera-evidence  
**Nombre:** Captura de Evidencia con Cámara Real  
**Versión:** 1.0  
**Estado:** Aprobado  

## Objetivo y descripción
Capturar una fotografía real durante una sesión de cepillado activa como evidencia del cepillado, almacenándola en Firebase Storage con acceso restringido y guardando la referencia en Firestore.

## Actor involucrado
- Apoderado (autoriza el uso de la cámara)

## Precondiciones y dependencias
- Sesión de cepillado activa (RF-06).
- Permiso de cámara concedido por el usuario en Android.
- Firebase Storage habilitado.

## Flujo principal
1. Durante una sesión activa, después de los primeros 60 segundos, se habilita la opción "Tomar foto de evidencia".
2. El sistema solicita permiso de cámara al sistema operativo Android.
3. El usuario concede el permiso.
4. La cámara real captura una fotografía aleatoriamente durante la sesión activa.
5. La imagen se sube a Firebase Storage en la ruta `evidences/{childId}/{sessionId}.jpg`.
6. La URL de descarga y metadatos se guardan en Firestore (`brushing_sessions/{sessionId}`).
7. Se muestra indicador de "Evidencia capturada".

## Flujos alternativos o de error
- Permiso denegado → la sesión puede continuar/finalizar y queda sin evidencia (`estadoEvidencia: "denegado"`).
- Cámara no disponible → la sesión se guarda sin evidencia (`estadoEvidencia: "no_disponible"`).
- Error de subida a Storage → se intenta de nuevo o se marca como `no_disponible`.

## Reglas de negocio y restricciones
- La captura es solo durante una sesión activa.
- Requiere autorización previa del usuario (permiso del sistema operativo).
- No se deben recopilar fotografías ni datos personales reales de menores para demostraciones (usar datos ficticios).
- La evidencia se almacena en Firebase Storage con acceso restringido.
- Firestore almacena metadatos y referencia a la fotografía.

## Criterios de aceptación verificables
- [ ] La cámara real captura una fotografía tras autorización.
- [ ] El archivo se almacena en Firebase Storage.
- [ ] Los metadatos y referencia se guardan en Firestore.
- [ ] Si el permiso es denegado, la sesión se guarda sin evidencia.
- [ ] Una imagen precargada o animación NO reemplaza la integración de cámara real.

## Casos de prueba relacionados
- P-07: Captura aleatoria durante sesión activa.
- P-08: Permiso de cámara denegado.

## Trazabilidad
- Relacionado con RF-08 (Evidencia mediante cámara).
- Commit ejemplo: `feat: integrar camara del dispositivo` / `fix: gestionar permiso de camara denegado`
