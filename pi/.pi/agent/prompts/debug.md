---
description: Depura un error (Rails/JS) reproduciéndolo antes de editar
argument-hint: "<error o síntoma>"
---
Depura: $@

1. Reproduce el error (prueba, request, consola o comando) y guarda la salida relevante.
2. Aísla la causa con evidencia: stack trace, logs (`log/development.log`, consola del navegador), datos en PostgreSQL o MongoDB.
3. En Rails revisa rutas, migraciones pendientes, callbacks y consultas; en JavaScript revisa errores en consola y peticiones de red.
4. Explícame la causa antes de editar nada.
5. Propón el arreglo mínimo, aplícalo solo si estoy de acuerdo y vuelve a reproducir para confirmar que quedó resuelto.
