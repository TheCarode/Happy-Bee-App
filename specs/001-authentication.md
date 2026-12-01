# Especificación SDD: 001 - Autenticación

**Identificador:** 001-authentication  
**Nombre:** Autenticación de Apoderado  
**Versión:** 1.0  
**Estado:** Aprobado  

## Objetivo y descripción
Permitir que el apoderado (padre/madre/tutor) se registre, inicie sesión y cierre sesión en la aplicación HappyBee utilizando Firebase Authentication con correo electrónico y contraseña. Este es el punto de entrada obligatorio antes de acceder a cualquier otra funcionalidad.

## Actor involucrado
- Apoderado (usuario autenticado)

## Precondiciones y dependencias
- Proyecto Firebase creado con Authentication habilitado (método: correo/contraseña).
- Aplicación Android registrada en Firebase Console.
- Archivo `google-services.json` configurado en el proyecto Flutter.

## Flujo principal
1. El usuario abre la app y ve la pantalla de bienvenida.
2. Selecciona "Iniciar sesión" o "Crear cuenta".
3. Si elige crear cuenta: ingresa nombre, correo y contraseña (≥6 caracteres).
4. Sistema valida y crea usuario en Firebase Authentication + documento en Firestore (`users/{uid}`).
5. Si elige iniciar sesión: ingresa correo y contraseña.
6. Sistema valida credenciales contra Firebase Authentication.
7. Si son válidas, redirige al Panel del Apoderado.
8. El usuario puede cerrar sesión desde el panel.

## Flujos alternativos o de error
- Correo ya registrado → mensaje: "Ya existe una cuenta con este correo."
- Contraseña incorrecta → mensaje: "Contraseña incorrecta."
- Correo inválido → mensaje: "Correo electrónico inválido."
- Sin conexión a internet → mensaje de error genérico de Firebase.

## Reglas de negocio y restricciones
- Solo se permite el rol "apoderado".
- La contraseña debe tener mínimo 6 caracteres.
- El correo debe ser único.
- Los datos deben persistir al cerrar y reabrir la app (sesión de Firebase).
- No se permiten credenciales hardcodeadas.

## Criterios de aceptación verificables
- [ ] Registro con datos válidos crea cuenta en Firebase Authentication.
- [ ] Inicio de sesión con credenciales válidas accede a la app.
- [ ] Inicio de sesión con credenciales inválidas es rechazado con mensaje comprensible.
- [ ] Cierre de sesión retorna a la pantalla de bienvenida.
- [ ] Al reiniciar la app, la sesión se mantiene activa.

## Casos de prueba relacionados
- P-01: Registro con datos válidos.
- P-02: Inicio de sesión con credenciales válidas.
- P-03: Inicio de sesión con credenciales inválidas.
- P-05: Cerrar y volver a abrir la aplicación (persistencia).

## Trazabilidad
- Relacionado con RF-01 / RF-02 (Usuarios y autenticación).
- Commit ejemplo: `feat: implementar autenticacion Firebase`
