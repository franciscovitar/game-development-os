# Primer día

1. Abrí el [laboratorio](lab/terrain/README.md). Probá lijar cinco veces el mismo punto, pasar una cresta y volver a mirarla desde el otro lado. Si el terreno o el puntero sorprenden, guardá la secuencia exacta.
2. Leé la [promesa del juego](projects/flat-everest/design.md) y elegí una tarea de la [cola de trabajo](projects/flat-everest/plan.md). Avisá qué escena o recurso vas a tocar.
3. En una rama, cambiá una sola cosa y compará antes y después. Completá la [ficha](templates/task.md). Revisá con otra persona en una copia limpia.

| Rol propuesto | Primera entrega | Cómo se integra |
|---|---|---|
| I1 · arte y UX | Un GLB de herramienta y dos muestras distinguibles sin color | [Pipeline](knowledge/presentation.md). Pivote, escala, licencia y captura 1280 × 800 |
| I2 · mecánicas, audio y balance | Dos respuestas sonoras al mismo trazo y una mejora configurable | [Progresión](knowledge/progression.md). Usar el volumen efectivo entregado por I3 |
| I3 · arquitectura | Tomar una traza, verificar apuntado y medir actualización completa | [Modelo](knowledge/terrain.md), [contratos](knowledge/architecture.md), [benchmark](evidence/bench.md) |
| I4 · QA y distribución | Reproducir en otra PC, anotar errores y preparar sesión ciega | [QA](playbooks/qa.md), [guion](playbooks/playtest.md). Sin datos personales en Git |

### Pruebas por rol

I1 puede [reimportar una herramienta](playbooks/delivery.md). I2 puede [comparar dos respuestas sonoras](playbooks/feel.md). I3 puede [reproducir la falla original del gesto](evidence/input-performance.md). I4 puede [capturar tiempos en una PC con ventana](playbooks/device.md). Los [resultados de la segunda revisión](evidence/review-2.md) explican qué sigue pendiente.

### Si venís de desarrollo web

Un nodo vive en un árbol y recibe eventos del motor. Una escena es una composición instanciable de nodos. Un Resource puede ser un catálogo editable por diseño. Un objeto RefCounted puede vivir sin escena, ideal para reglas. Un frame tiene presupuesto de tiempo y puede ocurrir en mitad de una interacción. El guardado persiste entre ejecuciones y la presentación se reconstruye.

Seguí una entrada en [main.gd](lab/terrain/main.gd), de `_unhandled_input` a `brush.stroke`, `field.pick`, `field.sand`, `pending` y `_process`. Poné un breakpoint en el cambio de altura y otro en `_refresh`. ¿Cuántas muestras producen una sola reconstrucción? Eso explica por qué separarlas.

### Acuerdo mínimo

El [estado](CHECKPOINT.md) dice qué se ejecutó. Las [decisiones](projects/flat-everest/decisions.md) explican por qué. El [registro de fuentes](evidence/sources.md) permite revalidar. Si dos documentos discrepan, reproducí con la versión fijada, explicá el conflicto en el PR y actualizá ambos. La documentación de una API se contrasta con el binario en uso.
