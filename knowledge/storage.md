# Guardado que se pueda recuperar

## Prueba mínima disponible

[Snapshot](../lab/terrain/snapshot.gd) alterna dos archivos locales de alturas con un solo escritor. La v2 contiene 16 bytes de cabecera (marca, versión, generación y cantidad), 66.564 de alturas y 32 de resumen SHA-256 de cabecera y datos. La lectura admite una ranura v1 válida sin resumen. La siguiente escritura crea v2 en la otra ranura, la cierra y vuelve a comprobar su contenido. Nunca se modifica el original durante esa migración.

[La batería](../lab/terrain/storage_test.gd) reproduce fallos en una carpeta temporal. La primera ampliación detectó siete fallos de aserciones en cadena, no siete defectos independientes. Hoy cubre 26 comprobaciones, incluidos alteración finita, generación modificada, migración, versión futura, truncado y conflicto.

| Situación | Conducta |
|---|---|
| No existen archivos | Estado inicial vacío |
| Sólo una copia pasa validaciones y la otra tiene daño reconocible | Recuperar la sana y escribir después sobre la dañada |
| Sólo hay archivos dañados | Bloquear escritura y conservar para diagnóstico |
| Número de generación idéntico con alturas distintas | Bloquear. Evitar elegir por orden del nombre |
| Formato desconocido o archivo existente que no abre | Bloquear incluso si existe otra copia legible |

El resumen ayuda ante alteraciones accidentales, sin garantizar autenticidad ni resolver conflictos remotos. No detecta corrupción antigua que aún parezca válida en v1. Aumenta el costo de cálculo y lectura. Se necesita probar cortes de energía, disco lleno y migración con perfiles antes de usar esto en producción. Si el juego guarda más datos, [ensayar las reglas completas](../playbooks/qa.md) antes de reutilizar el formato. Fuentes [S1–S5](../evidence/references-2.md).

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
