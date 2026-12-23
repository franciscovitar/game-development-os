---
name: architecture-review
description: Revisar decisiones y límites de responsabilidad para una tarea de Godot.
---

1. Leer [contratos](../../knowledge/architecture.md) y la tarea. Dibujar el camino desde el evento hasta estado y presentación. Identificar dueño de cada dato mutable y quién puede reiniciarlo.
2. Escribir el fallo que rompería la decisión, por ejemplo cobro doble al tocar un borde o una señal que sigue viva tras reiniciar. Preparar prueba mínima.
3. Comparar conservar diseño, cambio mínimo y alternativa estructural en costo de implementación, pruebas, rendimiento, reversión y colaboración. Comprobar si los datos realmente obligan a una abstracción.
4. Entregar [decisión](../../templates/decision.md) con evidencia, riesgo residual y disparador para reabrir. Verificar que otra persona pueda implementar la interfaz sin consultar una conversación privada.
