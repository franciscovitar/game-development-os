# Guardado que se pueda recuperar

## Prueba mínima disponible

[Snapshot](../lab/terrain/snapshot.gd) escribe en dos ranuras locales alternadas. Cada una contiene marca, versión, generación y cantidad, seguidas por las alturas. Primero se valida el tamaño de archivo, luego el rango de los valores y la longitud. La siguiente escritura usa la ranura inactiva, se cierra y se relee. Si una versión es desconocida se bloquea la escritura. El [test](../lab/terrain/storage_test.gd) usa una carpeta temporal propia bajo user:// y simula truncado, NaN y versión futura.

**Límites**. Un cambio de bits que siga siendo una altura válida puede pasar. No hay detección de todo tipo de corrupción, garantía de durabilidad ante corte eléctrico, coordinación de escritores, migración ni Cloud. Si ambos slots son inválidos el ejemplo devuelve vacío. En el producto hay que distinguir partida inexistente de partida ilegible y preservar los archivos para recuperación. No conectar automáticamente el ejemplo a datos de usuarios.

## Formato candidato del producto

Usar un solo snapshot lógico por perfil. Metadatos en JSON validados y mapa binario con longitud acotada si el perfilado justifica esa complejidad. Una opción inicial es un único JSON con alturas dentro, más fácil de inspeccionar. Medir tamaño y tiempo real antes de comprimir. Separar archivos exige una generación compartida y publicar el manifiesto al final.

| Grupo | Qué guardar | Qué validar |
|---|---|---|
| Identidad | schema_version, generation, mountain_id, content_version, ciclo | Versión conocida, ids permitidos, política ante versión futura |
| Terreno | dimensiones, diagonal, escala y alturas | 129 × 129 para esta versión, finitas, sin valores negativos ni fuera del modelo |
| Progreso | polvo, estrellas, niveles, ayudas, zonas pagadas, hallazgos, prestigio | Cantidades válidas e ids únicos, transición coherente de desbloqueos |
| Preferencias | Volúmenes, accesibilidad y controles por separado | Poder recuperar controles sin borrar el avance |

Guardar al terminar compra o capa, al salir ordenadamente y por intervalo con límite de frecuencia. Copiar después de liquidar la acción. Escribir temporal en el mismo directorio, cerrar, reabrir, comprobar, preservar copia anterior válida y publicar la nueva versión comprobando cada error. Simular un fallo entre cada paso y reabrir. Un rename aislado no garantiza el comportamiento de toda la secuencia en cada plataforma. En error de disco, conservar la sesión y avisar con opción de reintentar.

### Ensayo de migración y nube

Mantener una partida sintética por versión. Cargar una copia, migrar v1→v2, validar y volver a cargar. Repetir no debe duplicar estrellas. Si antes había 128 puntos y ahora hay 129, definir remuestreo y tolerancia de volumen, o conservar el esquema anterior. Nunca reinterpretar los índices. Bloquear sobrescritura si se abre una versión futura.

Steam Cloud sincroniza archivos y puede poner en conflicto dos generaciones locales. Evitar temporales y ajustes específicos del hardware. Probar PC A sin conexión, PC B con avance diferente y regreso de A. Una generación mayor en dos ramas independientes no garantiza más progreso. Preservar ambas, mostrar hitos y ofrecer elección explícita. Separar demo y juego completo hasta acordar conversión.

Referencias [gdfile, dir, gdsave, cloud](../evidence/sources.md).
