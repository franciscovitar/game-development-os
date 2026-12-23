# Estado vigente · segunda investigación · 23/12/2026

**Listo para trabajar en el prototipo. G0 permanece abierto.** [Informe y auditoría](evidence/review-2.md) · [referencias nuevas](evidence/references-2.md) · [plan FE-001 a FE-013](projects/flat-everest/plan.md). La versión exacta se obtiene con `git rev-parse HEAD`.

## Reproducir la entrega

Desde la raíz con Python 3.10+ y Godot estándar 4.8 estable, ejecutar `python tools/verify.py`. Linux sin ventana, Godot 4.8.stable.official.6b1d9928d. Pasaron 690 verificaciones de Godot en diez baterías (50 modelo, 6 integración, 100 rayos, 26 guardado, 24 ritmo, 18 idiomas, 11 GLB, 18 audio, 405 entrada y 32 colores). Hay 10 aserciones Python del modelo base y 293 de sensibilidad. Son comprobaciones del software, varias sobre una misma trayectoria. No son observaciones independientes de jugadores.

Por separado se comprueban los arranques de sonido y del ensayo de cuadro, rechazo del modo gráfico sin pantalla y apertura de PCK desde carpeta aislada. Las pruebas de integración e idiomas repetidas en el paquete no se vuelven a sumar. Con Blender 4.3.2, `python tools/art_check.py` reprodujo tres etapas, incluido rechazo intencional del eje equivocado. Ver [producción](playbooks/delivery.md).

## Decisiones para retomar

- I3 conserva muestreo en pantalla seguido de proyección por cada contacto y color por cara. [Evidencia](evidence/input-performance.md). Guardado v2 aislado con lectura de v1. No hay partida comercial integrada.
- I2 debe recalibrar el ingreso tras corregir la potencia efectiva. [Comparar suma de extras y producto](knowledge/progression.md) con acciones de las mismas personas antes de fijar precios.
- I1 e I4 verifican la herramienta final, idiomas y rendimiento en [una PC acordada](playbooks/device.md). Falta ejecutable Windows, prueba gráfica y de audio real, segunda máquina y CI alojada.
- Después de G0, I2 e I4 realizan [sesiones sin tienda](playbooks/playtest.md) y una [comparación sonora](playbooks/feel.md) independiente. Si pasan, construir una sola compra reversible y guardarla con terreno e hitos.

Sin participantes ni evidencia de demanda, 60 FPS, compatibilidad de Steam o diversión. Volver a investigar cuando aparezca una decisión que cambie la implementación, la experiencia o el costo.
