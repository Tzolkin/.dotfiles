---
description: "Implementa un plan desde .cursor/plans/ respetando estrictamente su alcance y marca status: implemented al terminar con pruebas en verde"
argument-hint: "<ruta-del-plan> [instrucciones extra]"
---
Lee el archivo de plan indicado en el primer argumento: $1
Instrucciones adicionales (si hay): ${@:2}

Reglas obligatorias:
1. **Respeta estrictamente el alcance del plan:** limita los cambios exclusivamente a los archivos, objetos y objetivos definidos en el plan. **No** agregues refactors, limpiezas ni cambios ajenos salvo que sean estrictamente indispensables para que el cambio funcione.
2. **Respeta la sección "Fuera de alcance e invariantes":** si durante la implementación descubres que hace falta tocar algo fuera de alcance o cambiar el diseño, detente y avísame antes de hacerlo.
3. **Avanza paso a paso y actualiza el plan:** marca con `- [x]` cada paso del archivo del plan conforme lo completes.
4. **Valida con pruebas:** corre los tests/specs indicados en el plan (y cualquier prueba directamente afectada). No des por terminado un paso si las pruebas fallan.
5. **Marca el plan como implementado:** solo cuando **todos** los pasos del plan estén en `- [x]` y las pruebas indicadas pasen, agrega `status: implemented` al frontmatter del archivo del plan (entre sus `---` iniciales). Si ya existe una línea `status:` en el frontmatter, cámbiala a `status: implemented`. Conserva el resto del frontmatter tal cual, incluido `isProject: true`. Si te detuviste antes de terminar, quedaron pasos sin marcar o alguna prueba falla, **no** agregues ese estado.

Al terminar, entrega un resumen corto con:
- Archivos modificados y qué se implementó.
- Resultado exacto de las pruebas corridas.
- Si el plan quedó con `status: implemented` en su frontmatter (o por qué no).
- Cualquier pendiente o decisión que haya quedado abierta.
