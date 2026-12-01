# Especificación SDD: 002 - Perfil Infantil

**Identificador:** 002-child-profile  
**Nombre:** Perfil Infantil  
**Versión:** 1.0  
**Estado:** Aprobado  

## Objetivo y descripción
Permitir que el apoderado cree, consulte y actualice al menos un perfil infantil asociado a su cuenta autenticada. El perfil incluye nombre, edad (7-12 años) y avatar opcional.

## Actor involucrado
- Apoderado (usuario autenticado)

## Precondiciones y dependencias
- Usuario autenticado (RF-01/RF-02 completado).
- Colección `children` en Firestore con reglas de seguridad que filtran por `apoderadoUid`.

## Flujo principal
1. Desde el Panel del Apoderado, el usuario selecciona "Agregar perfil infantil".
2. Ingresa nombre del niño y edad (entre 7 y 12 años).
3. Sistema genera un `childId` único y guarda el documento en `children/{childId}` con el `apoderadoUid` del usuario actual.
4. El perfil queda asociado y disponible para iniciar sesiones de cepillado.
5. El usuario puede editar el perfil en cualquier momento.

## Flujos alternativos o de error
- Edad fuera de rango (7-12) → mensaje de validación.
- Nombre vacío → mensaje de validación.
- Error de Firestore → mensaje de error genérico.

## Reglas de negocio y restricciones
- Un apoderado solo puede crear/modificar perfiles asociados a su `apoderadoUid`.
- La edad debe estar entre 7 y 12 años.
- Firebase Security Rules deben restringir acceso: solo el dueño del `apoderadoUid` puede leer/escribir.

## Criterios de aceptación verificables
- [ ] Se puede crear al menos un perfil infantil asociado al apoderado.
- [ ] Los datos se guardan y recuperan desde Firestore.
- [ ] Se puede editar el perfil existente.
- [ ] Un apoderado no puede ver perfiles de otro apoderado (reglas de seguridad).

## Casos de prueba relacionados
- P-04: Crear y editar perfil infantil.
- P-10: Acceso a datos de otro apoderado (bloqueado por reglas de seguridad).

## Trazabilidad
- Relacionado con RF-03 (Perfil infantil).
- Commit ejemplo: `feat: crear perfil infantil`
