# Cómo colaborar

1. Desde main actualizado por avance rápido, crear una rama corta, por ejemplo `git switch -c feat/fe-003-contacto`. Acordar quién modifica la escena principal y quién las escenas hijas. No mezclar un cambio visual con una migración de archivos.
2. Versionar .gd, .gd.uid, .tscn, .tres, .import cuando corresponda y project.godot. Excluir .godot, builds, credenciales, datos de usuarios y archivos temporales. Mover recursos desde el editor y revisar referencias tras reimportar.
3. Este laboratorio usa texto. Para originales grandes en producción, revisar acceso y cuota LFS, instalar Git LFS en todos los puestos y acordar tipos antes de agregarlos. Ejemplo opcional `git lfs track "*.blend"` y versionar .gitattributes. Verificar que otra copia reciba contenido real. Migrar el historial de archivos existentes es otra decisión. [vcs, uid, lfs](evidence/sources.md).
4. Ejecutar [QA](playbooks/qa.md), agregar rutas puntuales, revisar `git diff --cached --check` y `git diff --cached`. Preparar PR con el resultado y límites. Para archivos públicos verificar procedencia, avisos y ausencia de información privada antes del push.
5. Una segunda persona verifica el caso afectado y que exista una forma de volver al estado anterior. Si cambió el formato de partida, proteger las nuevas generaciones antes de revertir binarios. Actualizar [estado](CHECKPOINT.md) y decisiones con la evidencia aceptada.

Para sumar conocimiento enlazar la ruta apropiada desde la portada y explicar una decisión que cambia. Evitar duplicar manuales externos. Si se modifica un supuesto o una API, indicar dónde volver a comprobarlo.
