# Estado del proyecto · 23/12/2026

**G0 abierto.** Primera entrega pública de documentación y laboratorio. El historial Git identifica la versión exacta. Leer [inicio](START_HERE.md), [tareas FE-001 a FE-013](projects/flat-everest/plan.md) y [decisiones](projects/flat-everest/decisions.md).

## Repetir

Desde la raíz ejecutar `python tools/verify.py` con Godot 4.8 estándar y Python 3.10+. La batería comprende 50 comprobaciones de geometría y muestreo, 100 comparaciones de rayos, 6 de integración sintética, 12 de persistencia, 24 de ritmo y dispersión y 11 de GLB. El simulador de Python agrega 10 aserciones y 8 escenarios. [Datos de referencia](evidence/bench.md).

## Próximo bloque

1. I3 e I4 deben acordar una PC de referencia, importar, girar, alternar F, probar bordes y medir tiempos completos de cuadro. Registrar renderer, hardware y SHA.
2. I1 debe probar la lima desde Blender contra la referencia geométrica. I2 puede comparar sonido en paralelo. Conservar la variante sin efectos como control.
3. Completar FE-012 y revisar FE-013 con evidencia de render, GLB y export. Mantener pendiente G1 hasta tener sesiones externas.

El laboratorio carece de tienda y guardado integrado. No se validaron GPU, sensación, compatibilidad de tienda, demanda ni presupuesto comercial. [Auditoría y responsables](evidence/audit.md).
