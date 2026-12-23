---
description: "Atiende la iteración en status: in progress de .cursor/plans/<slug>.review.md, detecta bucles/decisiones antes de tocar código, registra descartes en /tmp/pi-review-decisions.md, aplica fixes, corre pruebas y marca la iteración como done"
argument-hint: "[@contrato/@plan o slug] [filtro o instrucciones extra]"
---
Argumentos recibidos: ${@:-ninguno}

## 1. Determina el slug y localiza la iteración pendiente
El reporte de reviews vive en `.cursor/plans/<slug>.review.md` del root del workspace actual (`git rev-parse --show-toplevel`). Ya **no** se usa `/tmp/pi-review.md`: no lo leas ni lo modifiques.

1. **Slug:** si algún argumento es un `@archivo` o ruta a `<algo>.contract.md`/`<algo>.plan.md`/`<algo>.review.md`, o un slug suelto que exista en `.cursor/plans/`, ese es el slug. Si no hay argumento:
   - Si en `.cursor/plans/` hay exactamente **un** `*.review.md`, úsalo.
   - Si no hay ninguno pero hay exactamente **un** slug con contrato y/o plan, úsalo.
   - Si hay varios candidatos, **no adivines**: pregúntame cuál y no cambies nada.
2. **Log:** si `.cursor/plans/<slug>.review.md` no existe, avísame que primero hay que correr `/review` y no hagas cambios.
3. **Encabezado:** revisa la primera línea del log. Si el repo, la rama o el slug no coinciden con el repo actual, la rama actual o el slug, avísame y no cambies nada.
4. **Iteración a atender:** busca la iteración cuyo `status:` final sea `status: in progress`.
   - Si no hay ninguna iteración en `status: in progress`, o la última iteración es `NO_FINDINGS`, avísame y no cambies nada (ni código ni log).
   - Si hubiera más de una en `status: in progress`, avísame y no cambies nada.
   - Usa **solo esa iteración** como base (desde su encabezado `## Review #n` hasta su línea `status:`). Las iteraciones anteriores son solo historial.
5. **Aviso de bucle:** si la iteración pendiente es `Review #3` o posterior, avísame que puede haber un bucle en el ciclo `/review` ↔ `/fix-review` antes de seguir.

Alcance / instrucciones adicionales: lo que venga en los argumentos además del slug; si no hay, atiende todos los hallazgos accionables válidos.

## 2. Reglas obligatorias
1. **Ignora la sección `## Preexistente / Fuera de alcance (informativo)`** si aparece en la iteración; no toques código por esos puntos.
2. **Carga el historial de esta rama:** revisa `git rev-parse --show-toplevel` y `git branch --show-current`, y lee `/tmp/pi-review-decisions.md` si existe y corresponde a este repo y rama (si corresponde a otro repo o rama, trátalo como vacío y sobrescríbelo con el encabezado `# Repo: <root> | Rama: <branch>` cuando registres la primera decisión).
3. **Freno automático de bucle (ANTES de editar código):**
   Verifica cada hallazgo accionable contra `/tmp/pi-review-decisions.md`, las iteraciones anteriores del log y el diff actual. **Detente sin modificar código ni correr pruebas** si detectas cualquiera de estos casos:
   - Hay al menos un hallazgo etiquetado como `[decisión]`.
   - Un hallazgo pide revertir o contradecir un fix o política ya aplicada en pasadas anteriores (ping-pong).
   - Arreglarlo exige salirse del alcance del PR o cambiar comportamiento/SQL preexistente.
   En ese caso, explica brevemente qué está provocando el bucle o bloqueo y lista las opciones concretas para que el usuario fije la política antes de seguir. **Deja la iteración en `status: in progress`.**
4. **Resolución de hallazgos válidos (cuando no hay bucle ni `[decisión]`):**
   - Verifica en el código real si el problema existe de verdad.
   - Si es un falso positivo, no aplica al contexto o es un escenario poco realista: **no cambies la lógica**. Deja un comentario breve de 1 línea en el código solo si la restricción no es obvia al leerlo, y **registra el descarte en `/tmp/pi-review-decisions.md`** (archivo, qué se descartó y por qué) para que `/review` no vuelva a reportarlo.
   - Para los hallazgos válidos, aplica el fix más limpio y acotado posible sin refactors innecesarios, y registra en `/tmp/pi-review-decisions.md` cualquier política o tradeoff que quede fijo.
   - Corre las pruebas relevantes afectadas por los cambios.

## 3. Actualiza el estado de la iteración
- Si atendiste la iteración (fixes aplicados o hallazgos descartados y registrados) y las pruebas relevantes pasan: dentro de esa iteración, justo antes de su línea `status:`, agrega una línea corta `fix-review: <qué se corrigió o descartó>` y cambia su `status: in progress` a `status: done`.
- Si te detuviste por `[decisión]`, ping-pong o alcance, o si las pruebas siguen fallando y quedaron hallazgos sin resolver: **no** cambies el estado; déjala en `status: in progress` y dime qué falta.
- No modifiques otras iteraciones, el encabezado del log ni los separadores `---`. Vuelve a leer el log para verificar que solo cambió esa iteración.
- `done` solo significa que esa pasada ya se atendió; no significa que el código esté limpio. Eso lo confirma el siguiente `/review` con `NO_FINDINGS`.

Al terminar, entrega un resumen corto con:
- Número de iteración atendida y su estado final en `.cursor/plans/<slug>.review.md`.
- Qué hallazgos se corrigieron (archivo y cambio).
- Qué hallazgos se descartaron o fijaron como política (y confirmando que quedaron en `/tmp/pi-review-decisions.md`).
- Resultado de las pruebas corridas.
