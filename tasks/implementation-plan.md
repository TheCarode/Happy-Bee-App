# Plan de Implementación - HappyBee MVP

## Resumen
Plan de trabajo de 15 días dividido en 6 hitos, conforme a la ficha de actividad CP-430-0.

## Hito 1 · Días 1–2: Análisis y diseño
- Definir MVP y requerimientos seleccionados (RF-01, RF-02, RF-03, RF-05, RF-06, RF-07, RF-08, RF-26).
- Crear `requirements.md`.
- Crear especificaciones SDD (001 a 005).
- Definir arquitectura y modelo de datos (Firestore).
- Crear `implementation-plan.md` y `test-plan.md`.
- Propuesta inicial de marca: logo, tipografía, paleta HEX.
- Evidencia: repositorio inicial, requirements.md, specs, architecture.md, database-model.md.

## Hito 2 · Días 3–5: Base y autenticación
- Crear proyecto Flutter.
- Configurar Firebase (Authentication, Firestore, Storage).
- Implementar registro, login, logout y protección de rutas.
- Configurar Firebase Security Rules.
- Evidencia: video/capturas de registro e inicio de sesión, usuarios en Firebase Auth, commits.

## Hito 3 · Días 6–8: Perfil y datos
- Crear, consultar y actualizar perfil infantil.
- Guardar y recuperar datos desde Firestore.
- Configurar reglas de seguridad.
- Evidencia: demostración CRUD, documentos de Firestore, prueba de acceso autorizado/no autorizado.

## Hito 4 · Días 9–11: Experiencia y cámara
- Construir guía de cepillado de 2 minutos con temporizador.
- Movimientos visuales por zonas.
- Captura aleatoria con cámara real.
- Manejo de permisos y fallas de cámara.
- Evidencia: video continuo de sesión en dispositivo real, archivo en Storage y referencia en Firestore.

## Hito 5 · Días 12–13: Integración y pruebas
- Completar panel e historial.
- Validar persistencia y reglas de acceso.
- Ejecutar matriz de pruebas (P-01 a P-12).
- Corregir defectos.
- Evidencia: matriz de pruebas, capturas del panel, README y manual actualizados, release candidate.

## Hito 6 · Días 14–15: Distribución y defensa
- Generar APK release y GitHub Release.
- Generar AAB firmado.
- Material de marca: ícono 512×512, feature graphic 1024×500, 6 capturas, ficha comercial.
- Preparar defensa individual (10-12 minutos).
- Evidencia: enlaces a repositorio y Release, APK, AAB firmado, manual de marca, material de Google Play.
