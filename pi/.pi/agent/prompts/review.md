---
description: Revisa cambios sin commit (Rails/JS) respetando decisiones previas y alcance, sin tocar código, y agrega el reporte como nueva iteración en .cursor/plans/<slug>.review.md
argument-hint: "[@contrato/@plan] [enfoque]"
---
Revisa los cambios sin commit del proyecto actual (`git branch --show-current`, `git status`, `git diff HEAD` y archivos nuevos sin rastrear).
Argumentos recibidos: ${@:-ninguno}
Enfoque de la revisión: lo que venga en los argumentos además del @contrato/@plan; si no hay, revisa errores de lógica, seguridad, consultas a la base de datos y casos borde.

## 1. Determina el slug y el log de reviews (antes de revisar)
El resultado de cada review se **agrega** como una iteración al log `.cursor/plans/<slug>.review.md` del root del workspace actual (`git rev-parse --show-toplevel`). Ya **no** se usa `/tmp/pi-review.md`: no lo escribas, no lo leas y, si existe, déjalo como está.

1. **Slug desde los argumentos:** si algún argumento es un `@archivo` o una ruta a `<algo>.contract.md` o `<algo>.plan.md`, el slug es ese nombre de archivo sin la extensión. También acepta un slug suelto en kebab-case si existe `.cursor/plans/<slug>.contract.md` o `.cursor/plans/<slug>.plan.md`.
2. **Sin argumento:** lista los archivos de `.cursor/plans/` y agrupa por slug los `.contract.md` y `.plan.md`.
   - Si hay exactamente **un** slug con contrato y/o plan, úsalo.
   - Si hay varios, **no adivines**: pregúntame cuál slug revisar y no escribas nada.
   - Si no hay ninguno, pregúntame el slug y no escribas nada.
3. **Log existente:** si `.cursor/plans/<slug>.review.md` ya existe:
   - Lee su primera línea (encabezado). Si el repo, la rama o el slug del encabezado no coinciden con el repo actual (`git rev-parse --show-toplevel`), la rama actual o el slug, **no agregues nada**: avísame qué dice el encabezado y pregúntame cómo seguir.
   - Revisa el `status:` de la **última** iteración. Si es `status: in progress`, **no agregues otra iteración**: avísame que primero hay que atender esa iteración con `/fix-review`.

## 2. Reglas obligatorias de la revisión
1. **No modifiques archivos del proyecto.** Solo inspecciona y corre pruebas si aplica (ej. `bin/rails test` o el comando de pruebas del proyecto). Lo único que escribes es el log `.cursor/plans/<slug>.review.md`.
2. **Lee las decisiones previas de esta rama:** revisa si existe `/tmp/pi-review-decisions.md` y si corresponde a este repositorio y rama actual. También respeta los comentarios explicativos en el diff y el historial de iteraciones anteriores del mismo log.
   - **Prohibido re-reportar** hallazgos ya descartados, con política fijada en `/tmp/pi-review-decisions.md` o justificados explícitamente en el código, salvo que un cambio nuevo haya roto esa premisa.
3. **Solo bloquea regresiones del diff actual:**
   - Si el contexto incluye un `.contract.md` o `.plan.md`, respeta estrictamente su **Fuera de alcance** e **Invariantes**.
   - Reporta como hallazgos accionables únicamente problemas **introducidos o agravados por el diff actual**.
   - Si detectas deuda o bugs preexistentes fuera de alcance, NO los mezcles con los hallazgos accionables: ponlos aparte al final de la iteración bajo `## Preexistente / Fuera de alcance (informativo)` (máximo 1 línea por punto; esto no impide emitir `NO_FINDINGS` si no hay regresiones propias del diff).
4. **Etiqueta tradeoffs como `[decisión]`:** si un hallazgo no tiene salida local limpia porque arreglar A rompe B o exige cambiar lógica/SQL fuera de alcance, márcalo como `[decisión]` en lugar de `[alta]`/`[media]`, describiendo en corto ambas opciones y su tradeoff.
5. **Convergencia (2ª pasada en adelante):** si el log ya tiene iteraciones anteriores o `/tmp/pi-review-decisions.md` ya tiene entradas para esta rama, reporta únicamente regresiones reales de lógica, integridad de datos o seguridad (evita repetir observaciones de estilo o "specs débiles") para converger rápido a `NO_FINDINGS`.
6. **Checklist técnica:**
   - Rails: controladores, modelos, migraciones (reversibles, índices, null/defaults), N+1 y strong parameters.
   - JS/CSS: manejo de errores, estados asíncronos, accesibilidad y estilos rotos.

## 3. Formato del reporte
- Bullets planos por prioridad (sin tablas): `- [prioridad] ruta/archivo.ext:línea — problema y causa` (prioridades: `alta`, `media`, `baja`, `decisión`).
- Termina con un veredicto corto.
- Si no hay hallazgos accionables ni `[decisión]` en el diff actual, el contenido del reporte es solo `NO_FINDINGS` (la sección informativa de preexistentes puede ir después si aplica).
- Dentro del reporte no escribas líneas que empiecen con `## Review #` ni líneas sueltas `---` o `status: ...`, porque delimitan las iteraciones.

## 4. Guarda la iteración en el log
1. **Número de iteración:** n = 1 + número de encabezados `## Review #` que ya tenga el log (si el log no existe, n = 1).
2. **Si el log no existe,** créalo (y `.cursor/plans/` si hace falta) empezando con este encabezado en la primera línea:
   ```markdown
   # Log de reviews | Repo: <git rev-parse --show-toplevel> | Rama: <git branch --show-current> | Slug: <slug>
   ```
3. **Agrega al final** del log (sin borrar ni reescribir iteraciones anteriores) la nueva iteración con este formato. Si el log ya tenía iteraciones, pon antes una línea `---` con una línea en blanco arriba y abajo:
   ```markdown
   ## Review #n — [@<slug>.contract.md | @<slug>.plan.md]
   <reporte con el formato de la sección 3, o NO_FINDINGS>
   status: in progress
   ```
   - En el encabezado de la iteración menciona solo los archivos que existan: si no hay contrato, `[@<slug>.plan.md]`; si no hay plan, `[@<slug>.contract.md]`.
   - La línea `status: ...` va al final de la iteración, sola.
4. **Estado inicial:**
   - Si el reporte tiene hallazgos o `[decisión]`: `status: in progress` (la atiende `/fix-review`).
   - Si el reporte es `NO_FINDINGS`: `status: done` (no hay nada que corregir).
5. **Aviso de bucle:** si n es 3 o mayor, avísame que puede haber un bucle en el ciclo `/review` ↔ `/fix-review`, pero escribe la iteración de todos modos.
6. **Verifica** leyendo el log que las iteraciones anteriores siguen intactas y que la nueva quedó con el número y estado correctos.

Además de guardar, muéstrame en pantalla el mismo reporte, el número de iteración, su estado y la ruta del log.
