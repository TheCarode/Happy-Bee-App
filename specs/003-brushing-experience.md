# Especificación SDD: 003 - Experiencia de Cepillado

**Identificador:** 003-brushing-experience  
**Nombre:** Guía de Cepillado Interactiva  
**Versión:** 1.0  
**Estado:** Aprobado  

## Objetivo y descripción
Ofrecer una experiencia visual guiada de aproximadamente 2 minutos durante el cepillado dental, con temporizador e instrucciones visuales por zonas de la boca.

## Actor involucrado
- Apoderado (configura e inicia la sesión)
- Niño (realiza el cepillado)

## Precondiciones y dependencias
- Perfil infantil creado (RF-03).
- Dispositivo con cámara funcional (para RF-08).

## Flujo principal
1. El apoderado selecciona un perfil infantil y toca "Iniciar cepillado".
2. Se inicia un temporizador de 120 segundos (2 minutos).
3. Cada 30 segundos se indica una zona de la boca a cepillar (superior derecha, superior izquierda, inferior derecha, inferior izquierda).
4. Se muestra guía visual con movimiento de barrido.
5. Al finalizar, se guarda la sesión con fecha, duración y estado.
6. Si el tiempo no se completa, el estado es "incompleta".

## Flujos alternativos o de error
- El usuario puede pausar/reanudar la sesión.
- El usuario puede finalizar antes de los 2 minutos (sesión incompleta).
- Si se cierra la app accidentalmente, la sesión no se guarda automáticamente.

## Reglas de negocio y restricciones
- Duración aproximada: 2 minutos (120 segundos).
- Zonas de cepillado: 4 zonas, 30 segundos cada una.
- La sesión no debe duplicarse por una única acción de finalización.
- Los datos se almacenan en Firestore (`brushing_sessions/{sessionId}`).

## Criterios de aceptación verificables
- [ ] Temporizador y guía visual inician correctamente.
- [ ] Se muestran instrucciones visuales por zonas.
- [ ] Al finalizar, se guarda fecha, duración, estado y perfil asociado.
- [ ] La sesión no se duplica al finalizar.

## Casos de prueba relacionados
- P-06: Iniciar sesión de cepillado.
- P-09: Finalizar sesión (se guarda fecha, duración, estado y perfil).

## Trazabilidad
- Relacionado con RF-05 (Registro de cepillado), RF-06 (Guía interactiva), RF-07 (Técnica de cepillado).
- Commit ejemplo: `feat: experiencia de cepillado con temporizador`
