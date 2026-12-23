# Medición reproducible · 23 de diciembre de 2026

Godot 4.8.stable.official.6b1d9928d, Debian GNU/Linux 13 sin pantalla. Proyecto Compatibility, proceso CLI, tiempo de pared del entorno compartido. Sin GPU de referencia ni export release. Comparar implementaciones en el mismo equipo antes de trasladar resultados.

## Coste de construir posiciones

[bench.gd](../lab/terrain/bench.gd) mide en microsegundos desde la reserva y llenado hasta el retorno del array. Tres muestras iniciales descartadas, 50 útiles por condición, mediana de las posiciones 25 y 26 y P95 por rango 48. Tres ejecuciones independientes, mismo orden de variantes. Cada celda emite 6 posiciones. Los valores son **mediana / P95** en µs.

| Variante | Proceso 1 | Proceso 2 | Proceso 3 |
|---|---:|---:|---:|
| 32² referencia | 719 / 841 | 659 / 697 | 686,5 / 710 |
| 32² directa | 174,5 / 277 | 172 / 195 | 174 / 221 |
| 128² referencia | 11496 / 12497 | 10861,5 / 11542 | 11151,5 / 13670 |
| 128² directa | 2934,5 / 3409 | 2834 / 3293 | 2864,5 / 3152 |

La razón de las medianas centrales para un bloque es 686,5 / 174 ≈ 3,95. La versión directa evita el arreglo intermedio por celda y llamadas a point. Esta comparación cambia ambas cosas a la vez. Los 16 bloques iniciales coinciden posición por posición en [check.gd](../lab/terrain/check.gd). Se conserva la referencia simple para detectar regresiones.

**No extrapolar**. El objetivo de 60 FPS permite aproximadamente 16,67 ms para todo el cuadro. La medición excluye apuntado, desgaste, colores, normales, creación de ArrayMesh, transferencia y renderizado, sonido y UI. Cuatro bloques no tienen garantía de costar menos de 1 ms. La carga de este servidor, calentamiento y orden fijo limitan la generalización. Medir P95 y P99 completos en [QA](../playbooks/qa.md).

## Prueba de cruce de superficie

[rays.gd](../lab/terrain/rays.gd) excava 240 surcos reproducibles con semilla 20261223. Compara 100 rayos, cuatro verticales sobre límites o juntas y 96 inclinados, con buscar el primer contacto entre los 32.768 triángulos. Tolerancia de distancia 0,001 unidades locales. Dos desacuerdos en el recorrido de paso fijo y cero en el DDA. El segundo es el elegido para jugar.

El oráculo exhaustivo y el DDA comparten Geometry3D, de modo que validamos selección de celdas y orden, sin validar independientemente cada cálculo de intersección. Es una batería de regresión, no una tasa poblacional de errores. Agregar pruebas de silueta, zoom, oclusión, escalado y superficies casi paralelas en pantalla.

## Repetición

Desde la raíz ejecutar `python tools/verify.py` y luego tres veces `godot --headless --path lab/terrain -s bench.gd`. Para otra máquina guardar versión, CPU y GPU, modo de energía, renderer, resolución, fecha y commit. Separar tiempos de editor y exportación. Los números históricos no se usan como requisito de aprobación automática.

## Comprobación adicional de sensibilidad

Para controlar que la comparación no dependiera de la elección de una sola montaña, se repitió el muestreo sobre cinco semillas adicionales. Ejecutar por ejemplo `godot --headless --path lab/terrain -s rays.gd -- 1103`, sustituyendo el último entero. Sin argumento se mantiene la prueba inicial.

| Semilla | Desacuerdos por paso fijo | Desacuerdos por DDA | Rayos |
|---|---:|---:|---:|
| 20261223 | 2 | 0 | 100 |
| 1103 | 3 | 0 | 100 |
| 9227 | 3 | 0 | 100 |
| 2048 | 0 | 0 | 100 |
| 451 | 1 | 0 | 100 |
| 16479 | 3 | 0 | 100 |

El paso fijo también acertó todos los casos en una semilla. La elección del DDA se sostiene porque eliminó las discrepancias observadas en las demás sin cambiar el relieve. Los cuatro rayos verticales se repiten en todas las tandas. Hay 600 comparaciones, sin asumir 600 observaciones independientes. El verificador habitual conserva 100 para evitar duplicar la batería.

Como control negativo del taller de GDScript, al cambiar el intervalo a 1 en una copia temporal se observaron exactamente tres fallos de conteo (30, 60 y 144). Al restaurar 0,5 volvieron a pasar los 50 controles del modelo.
