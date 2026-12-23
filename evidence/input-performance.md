# Segunda ronda · separar el gesto del terreno

23/12/2026. Godot 4.8.stable.official.6b1d9928d en Linux, sin ventana. Prueba propia. [Referencias de las API y los estudios](references-2.md).

## FE-003 y FE-008 · el defecto que las primeras pruebas no encontraron

El primer laboratorio pasó los casos geométricos de rayos y el conteo de muestras sobre una recta XZ. Al encadenarlos apareció un problema. Cada evento proyectaba el píxel contra una superficie que acababa de bajar. La distancia entre los contactos incluía tanto movimiento de la mano como desplazamiento de la intersección por la pendiente. En una cresta el rayo puede saltar de una cara a otra. Cuantos más eventos entran, más veces se vuelve a proyectar. Incluso sin movimiento físico, Godot puede emitir un evento con desplazamiento nulo (M1). Cuantizar sólo después de esa operación dejaba que la propia deformación financiara el trazo siguiente.

Se usó [input_probe.gd](../lab/terrain/input_probe.gd) sobre la [base original](https://github.com/franciscovitar/game-development-os/tree/82115298da6d31a1676fca5587a14998da9ec18f) y sobre la corrección. La prueba anterior de integración llamaba directamente al manejador en una ventana headless de 64 × 64. El nuevo ensayo fija el tamaño y entrega eventos al Viewport (M3). Repetir con el mismo archivo de prueba sobre la base, porque allí todavía no existía.

- Matriz de 1100 × 720, 1280 × 800 y 1920 × 1080, distancias 136, 100 y 175, tres alturas de pasada y cinco segmentaciones. Reiniciar el campo para cada combinación.
- Un mismo tramo horizontal de 1/6 de la altura visible con 10, 30, 60, 144 o 240 desplazamientos tras el anclaje. Después, diez eventos de desplazamiento cero. Son eventos por trazo, no FPS medidos.
- Tres condiciones por serie. Hay desgaste, el volumen varía como máximo 0,1% frente a 10 desplazamientos en la misma configuración y los eventos quietos suman exactamente cero. El primero de los cinco casos es su propia referencia. Este control detecta inestabilidad, no define la potencia correcta.

| Control | Fallos antes | Fallos después |
|---|---:|---:|
| Contacto produce desgaste | 0/135 | 0/135 |
| Consistencia entre segmentaciones | 78/135 | 0/135 |
| Reposo sin cobro | 57/135 | 0/135 |
| Total | 135/405 | 0/405 |

Ejemplo puntual, altura 720, distancia 136, trazo de 120 px a la altura proyectada de la cumbre. Volúmenes en unidades cúbicas locales, sin incluir lo retirado en reposo.

| Desplazamientos | Inicial | Corregido |
|---:|---:|---:|
| 10 | 440,534 | 181,128 |
| 30 | 1348,399 | 181,128 |
| 60 | 2035,649 | 181,128 |
| 144 | 4460,378 | 181,128 |
| 240 | 3631,391 | 181,128 |

**Decisión**. [Muestrear primero en pantalla](../lab/terrain/main.gd), ignorar eventos sin desplazamiento y proyectar cada muestra sobre el campo actual. Si falla el contacto, descartar esa muestra sin interpolar XZ entre caras. Se evita cobrar por un salto de profundidad. A 720 px hay una muestra cada 2 px y se reinicia ante saltos mayores a 128 px. La cámara cancela el gesto al cambiar de orientación, distancia o tamaño de ventana.

**Costo y límites**. Hay más consultas de rayo por evento rápido. La densidad por metro varía con zoom y pendiente. Dos curvas que el sistema operativo reduce a una misma cuerda no se distinguen. Desactivar acumulación puede aumentar carga de CPU, tampoco repara por sí solo el bucle de realimentación (M2). El cambio altera profundamente el ingreso potencial. Antes de fijar precios, medir volumen por segundo activo con distintos niveles de zoom, trazos curvos y pausas. Un control negativo útil es hacer oscilar la cámara con la mano inmóvil. No extrapolar a pantallas táctiles ni mando.

## ¿Dónde se gasta el tiempo?

Se comparan dos commits que ya comparten el gesto corregido. [A, colores originales](https://github.com/franciscovitar/game-development-os/commit/e8fd776c22315a34d6aebd8e8ecf1dc3ee01219f) y [B, colores por cara](https://github.com/franciscovitar/game-development-os/commit/ddeb9b8f3cafd7c3ce26150762d54ccbe367f481). El código de A se ensayó en una copia mínima con el mismo proyecto, campo, vista, brocha y benchmark. B reutiliza la dirección de luz, tonos y color por cara. Los 16 bloques antes y después de una deformación coinciden exactamente en [32 comparaciones de colores](../lab/terrain/colors_test.gd). No demuestra igualdad de imágenes en GPU.

Ejecutar en cada revisión **desde su raíz**:

```sh
godot --headless --path lab/terrain -s scene_bench.gd
```

Orden de seis procesos A B B A A B. Por proceso y longitud, 5 calentamientos y 100 muestras. Inicio con terreno fresco a cada repetición, un evento horizontal dispara la lógica de contacto y se llama al método de actualización. El reloj monotónico mide desde el manejador hasta retornar de reconstruir lo pendiente, incluido el HUD. Se excluyen crear el campo, render real, entrada del sistema operativo y espera de pantalla. El HUD de esos dos commits precede la localización. Las cifras son medianas de tres estadísticas por proceso en microsegundos. Cada celda de tiempos muestra P50 / P95 / P99. Los percentiles se calculan sobre la suma medida en cada repetición.

| Movimiento | Bloques | A | B | Cambio de P50 |
|---|---:|---:|---:|---:|
| 12 px | 4 | 3015 / 3355 / 4982 | 2366 / 2645 / 2831 | −21,5% |
| 60 px | 4 | 3960 / 4326 / 5057 | 3300 / 3729 / 4152 | −16,7% |
| 120 px | 7 | 7426 / 8077 / 8887 | 6491 / 7451 / 9295 | −12,6% |

En el caso de 120 px la mediana de la vista pasó de 4859 a 3893 µs. El P99 total empeoró 408 µs, en un entorno compartido con sólo tres procesos por versión. Los P95 totales individuales fueron 7936, 8077 y 8594 en A frente a 7641, 7451 y 7193 en B. Conservar B por simplicidad, equivalencia de datos y mejora central. Reabrir si el P99 en hardware objetivo empeora repetidamente. Evitar prometer un ahorro fijo por cuadro o multiplicar por cuatro el dato histórico de posiciones del [primer ensayo](bench.md). Un gesto ya tocó siete bloques.

## Próxima decisión medible

Probar el [ensayo gráfico](../playbooks/device.md) en equipo objetivo. El estudio de Friston y colaboradores (H1) observó sensibilidad en tareas de apuntado y seguimiento a latencias del orden de 16 ms en su aparato. Latencia desde mover la mano hasta ver el cambio, tiempo de CPU y duración entre cuadros son magnitudes distintas. Una pantalla de 60 Hz con cola de presentación puede responder tarde aunque el contador marque 60. Si hay que aislarlo, comparar con cámara externa de alta velocidad la entrada y la primera marca visible, manteniendo sincronización y hardware constantes.
