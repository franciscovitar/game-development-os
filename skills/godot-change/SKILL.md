---
name: godot-change
description: Modificar un comportamiento acotado y demostrar su efecto en Godot.
---

1. Identificar la escena, el contrato y una condición que deba conservarse. Revisar estado de Git y versión exacta. Reproducir el síntoma con la menor cantidad de nodos posible.
2. Agregar un caso que falle por el motivo correcto, observar su fallo y aplicar el cambio mínimo. Para UI agregar captura antes y después en el dispositivo relevante o dejar la validación pendiente.
3. Ejecutar `python tools/verify.py`. Revisar logs, enlaces y UID. Para terreno comparar con referencia simple y medir por separado si cambió el camino crítico.
4. Revisar diff, recursos importados y rutas. Entregar [ficha](../../templates/task.md) con comandos, resultado, límites y cómo deshacer el cambio. Sin acceso a GPU conservar estado de render pendiente.
