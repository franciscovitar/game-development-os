# Registro de decisiones · 2026-12-23

Decisiones aplicadas al laboratorio. Llevarlas al producto exige comprobar sus supuestos en el proyecto real. Para cambiar una, escribir la sucesora con [esta plantilla](../../templates/decision.md) y enlazar el resultado.

| ID | Elección y motivo | Alternativa, costo y señal para revisar |
|---|---|---|
| D01 | Godot 4.8 estándar, GDScript y Compatibility para probar una PC amplia sin toolchain extra | Probar Forward+ con captura y tiempos idénticos si el aspecto depende de efectos ausentes. Medir en la GPU objetivo antes de migrar |
| D02 | Campo de alturas único y 16 mallas locales por sencillez, volumen y edición | Una malla completa simplifica pero reprocesa todo. Vóxeles si la mecánica exige cuevas o voladizos, con costo en memoria, extracción de superficie y guardados |
| D03 | Intersección de triángulos por recorrido de grilla. Dos desacuerdos con muestreo fijo en la prueba | Si hay objetos sólidos delante, comparar también el primer obstáculo. Una colisión actualizada puede servir si se necesitan cuerpos físicos |
| D04 | Modelo sin nodos, coordinación por escena, datos y efectos separados | Evitar bus global de inicio. Extraer servicio compartido sólo si dos escenas lo necesitan y queda claro cómo reiniciar |
| D05 | Dos ranuras de alturas versionadas para estudiar fallos | Guardado completo transaccional al incorporar economía. Reabrir con migración, múltiples perfiles o conflictos Cloud |
| D06 | Sin addons obligatorios. Godot CLI y Python estándar cubren esta batería | Incorporar framework si mejora depuración de escenas, informes o fixtures más de lo que cuesta mantener compatibilidad |
| D07 | Conocimiento y laboratorio públicos. Revisión separada de material comercial | Si se publica código propio bajo licencia abierta, acordar titularidad y alcance antes de añadir licencia. Un recurso descargable puede prohibir redistribuir el original |

Evidencia técnica en [benchmark](../../evidence/bench.md), [comparativa](../../evidence/ecosystem.md) y [auditoría](../../evidence/audit.md).
