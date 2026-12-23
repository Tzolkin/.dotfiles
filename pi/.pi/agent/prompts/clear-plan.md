---
description: Archiva en Obsidian un plan terminado (contrato aprobado, plan implementado y review en NO_FINDINGS) juntando contrato, plan y log de reviews en un solo archivo <slug>.md
argument-hint: "<slug o ruta del plan>"
---
Archiva en Obsidian el plan terminado que yo decida limpiar. Argumento recibido: ${@:-ninguno}

## 1. Determina el slug
Los archivos viven en `.cursor/plans/` del root del workspace actual (`git rev-parse --show-toplevel`): contrato `<slug>.contract.md`, plan `<slug>.plan.md` y log de reviews `<slug>.review.md`.

- Si el argumento es un slug, un `@archivo` o una ruta a alguno de esos archivos, el slug es ese nombre sin la extensión (`.contract.md`, `.plan.md` o `.review.md`).
- Si no hay argumento: si hay exactamente **un** slug con contrato y/o plan en `.cursor/plans/`, úsalo; si hay varios, **no adivines**: pregúntame cuál y no muevas nada.

## 2. Revisa los requisitos (todos, antes de mover nada)
Lee los archivos y revisa cada requisito. Si **cualquiera** falla, dime cuáles fallaron y por qué, y **no muevas ni borres nada**.

1. **Contrato aprobado:** existe `.cursor/plans/<slug>.contract.md` y su frontmatter dice `status: approved`.
   - Si el plan no tiene `.contract.md` con el mismo slug, no lo archives: dime que los planes viejos sin contrato los archiva la rutina semanal del viernes.
2. **Plan implementado:** existe `.cursor/plans/<slug>.plan.md`, su frontmatter dice `status: implemented` **y** no queda ningún paso `- [ ]` sin marcar en su checklist de pasos (sección "Pasos"). Los checkboxes de criterios de aceptación del contrato **no** cuentan para esta revisión. Si falta `status: implemented` porque el plan se implementó antes de que existiera ese estado, dímelo; no lo agregues tú.
3. **Review limpio:** existe `.cursor/plans/<slug>.review.md`, su **última** iteración es `NO_FINDINGS` y ninguna iteración está en `status: in progress`. Revisa también que el encabezado del log (primera línea) corresponda a este repo y slug.

**No** exijas que el cambio ya esté integrado en `main`.

## 3. Determina el destino en Obsidian
Según el nombre de la carpeta del repo (último componente de `git rev-parse --show-toplevel`):

| Repo | Carpeta destino |
| --- | --- |
| `previewfirst` | `/home/pako/Documents/pako/Clients/PreviewFirst/Plans/` |
| `calendar` | `/home/pako/Documents/pako/Clients/Calendar/Plans/` |
| `savvytours` | `/home/pako/Documents/pako/Clients/Savvytours/Plans/` |
| `rpa-cblc` | `/home/pako/Documents/pako/Clients/RPA/Plans/` |

- Si el repo no está en la tabla, pregúntame dónde guardarlo y no muevas nada.
- El archivo destino es `<carpeta destino>/<slug>.md`. Si la carpeta destino no existe, créala.
- Si el archivo destino **ya existe**, no lo sobrescribas ni lo combines: avísame y no muevas ni borres nada.

## 4. Escribe el archivo combinado
Crea `<carpeta destino>/<slug>.md` con este orden, copiando cada archivo **completo y sin cambios** (incluido su frontmatter). Al inicio agrega un bloque de properties de Obsidian, al estilo de las notas de Brain, para poder buscar después en la carpeta:

```markdown
---
tags:
  - plans
  - <cliente en minúsculas, por ejemplo previewfirst>
  - combinado
cliente: <nombre de la carpeta del cliente, por ejemplo PreviewFirst>
slug: <slug>
tipo: combinado
autor: Pi /clear-plan
updated: <fecha de hoy, AAAA-MM-DD>
---

# Contrato

<contenido completo de <slug>.contract.md>

---

# Plan

<contenido completo de <slug>.plan.md>

---

# Reviews

<contenido completo de <slug>.review.md>
```

No pongas datos sensibles, montos ni nombres de personas en las properties. Los `---` son solo separadores visuales. El contrato, el plan y el log pueden traer sus propios `---` (frontmatter), así que las secciones se identifican por sus títulos `# Contrato`, `# Plan` y `# Reviews`.

## 5. Verifica y solo entonces borra los orígenes
1. Lee el archivo destino y confirma que existe y que empieza con el bloque de properties y contiene las tres secciones completas: el contrato, el plan y el log de reviews íntegros.
2. **Solo si la verificación pasa,** borra únicamente los tres archivos de origen: `.cursor/plans/<slug>.contract.md`, `.cursor/plans/<slug>.plan.md` y `.cursor/plans/<slug>.review.md`. Si la verificación falla, no borres nada y dime qué faltó.
3. No toques código, git (ni commits, ni staging) ni otros planes o logs.

Al terminar, respóndeme con un resumen corto: slug, resultado de cada requisito, ruta del archivo creado en Obsidian y los archivos de origen eliminados.
