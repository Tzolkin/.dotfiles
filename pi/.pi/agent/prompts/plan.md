---
description: Investiga el proyecto en solo-lectura y escribe un plan en .cursor/plans/<nombre>.plan.md (desde un contrato o solicitud)
argument-hint: "<@contrato.contract.md o contexto y solicitud>"
---
Analiza la siguiente solicitud y su contexto en el proyecto actual:
$@

Reglas obligatorias:
1. **Si el contexto incluye un contrato (`.contract.md`):**
   - Léelo completo primero y verifica su frontmatter. Si `status` sigue en `draft` (no `approved`), avísame y pregúntame si prefieres cerrar el contrato antes de planear.
   - Usa el mismo slug `<kebab-name>` del contrato para el plan (`.cursor/plans/<kebab-name>.plan.md`).
   - Hereda y respeta estrictamente su **Alcance**, **Fuera de alcance**, **Reglas de negocio**, **Invariantes** y **Criterios de aceptación**; no los modifiques ni los amplíes.
2. **Solo lectura sobre el código del proyecto:** investiga el repositorio (`git status`, archivos relevantes, tests existentes), pero **no modifiques ningún archivo de código**.
3. **Único destino válido del plan:** escribe el plan directamente en `.cursor/plans/<kebab-name>.plan.md` en el root del workspace actual (crea `.cursor/plans/` si no existe). Elige un nombre corto, descriptivo y en `kebab-case` (o el mismo del contrato). Nunca escribas en `~/.cursor/plans/`.
4. **Frontmatter obligatorio:**
   ```yaml
   ---
   isProject: true
   ---
   ```
5. **Secciones obligatorias del plan:**
   - **Objetivo:** qué problema resuelve y resultado esperado (y referencia al `.contract.md` si aplica).
   - **Alcance (archivos a tocar):** lista concreta de archivos/objetos que sí se modificarán y qué cambio lleva cada uno.
   - **Fuera de alcance e invariantes:** qué NO se debe tocar, qué no se debe refactorear y restricciones de arquitectura del proyecto.
   - **Pasos (todos):** checklist accionable con `- [ ]` en orden de ejecución.
   - **Pruebas a correr:** comandos exactos de specs/tests para validar el cambio y cubrir los criterios de aceptación.
6. Si falta un dato crítico o hay una ambigüedad que cambie el diseño, aclárala antes o regístrala explícitamente en el plan como decisión abierta.

Al terminar, respóndeme con un resumen breve del plan y la ruta exacta del archivo creado (por ejemplo `.cursor/plans/mi-plan.plan.md`) lista para pasarla a `/implement-plan`.
