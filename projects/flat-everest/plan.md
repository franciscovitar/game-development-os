# De experimento a demo

La estimación previa de 20–24 semanas con cuatro personas a 12–15 horas semanales equivale a 960–1.440 horas brutas si todos sostienen la dedicación. Es un escenario de capacidad. Medir las horas de integración, aprendizaje, correcciones y gestión en dos ciclos antes de prometer fecha. No convertir ese rango en compromiso de venta.

## Primera tanda de trabajo

Se mantienen los números del plan del equipo. Las evaluaciones de esta tabla se refieren sólo a la evidencia incluida en este repositorio. No se modificó ningún tablero externo.

| ID | Rol | Cómo comprobarlo | Situación |
|---|---|---|---|
| FE-001 | I3 | Clonar, importar y ejecutar versión fijada. Revisar necesidad de LFS | Laboratorio listo. Falta proyecto de producción |
| FE-002 | I3 | [API, señales](../../knowledge/architecture.md), normas y decisiones revisadas por equipo | Propuesta disponible |
| FE-003 | I3 | [Comparar dos métodos](../../evidence/bench.md) de apuntado y medir malla | [Gesto y CPU comprobados](../../evidence/input-performance.md), render pendiente |
| FE-004 | I1 | [Paleta 16×16 y material](../../knowledge/presentation.md) legible | Criterios. Falta arte final |
| FE-005 | I1 | HUD de altura, polvo, calor y planicie sin tapar cursor | Esquema. Laboratorio muestra volumen |
| FE-006 | I1 | Importar lima GLB y confirmar contacto al girar | [Blender y reimportación](../../playbooks/delivery.md) probados. Falta GLB de producción |
| FE-007 | I2 | [Reglas](../../knowledge/progression.md) de gesto, moneda y planicie | Candidatas por comparar |
| FE-008 | I2 | Dos sentidos y ritmos contra un terreno falso y luego el real | Trazo base probado. Falta ritmo jugable |
| FE-009 | I2 | [Probar sensibilidad](../../tools/balance.py) y comparar con sesiones | [Cuatro políticas y 240 escenarios](../../knowledge/progression.md). Faltan sesiones |
| FE-010 | I4 | [Matriz de riesgos](../../playbooks/qa.md) y [bug](../../templates/bug.md) | Preparados |
| FE-011 | I4 | [Prueba local](../../tools/verify.py) en copia limpia y luego en CI | Copia limpia y PCK verificados. CI alojada pendiente |
| FE-012 | I4 | Comparar capturas, bordes, tiempos, input y GLB en otra PC | Pendiente |
| FE-013 | I3 + equipo | Revisar evidencia de G0 con exportación jugable | Abierto |

**Camino crítico**. Mientras I3 mide el contacto, I1 e I2 pueden trabajar con una superficie y una marca falsas. I4 define las condiciones de prueba. Reservar en cada ciclo una integración jugable en una PC ajena. Si se bloquea FE-003, usar vista cenital fija para probar sonido y huella, y registrar que se perdió la prueba de oclusión.

## Decisiones de avance

| Puerta | Qué exige la propuesta | Si no pasa |
|---|---|---|
| G0 · técnica | Gesto continuo, GLB con escala correcta, controles accesibles, pruebas automatizadas reproducibles, validar 60 FPS en equipo elegido y exportación básica | Reducir efectos o alcance de cámara y medir otra vez |
| G1 · interacción | 5–10 personas externas, 5 minutos sin tienda, documentar si siguen sin incentivo y por qué | Iterar contacto, visibilidad y sonido antes de construir progresión |
| G2 · corte jugable | Nieve, compra con efecto, primer hallazgo, guardar y volver en otra sesión | Recortar catálogo, corregir pérdida de datos o confusión |
| G3 · demo | Dos materiales, ayuda, dos sorpresas y salida clara. Probar 15–20 min de recorrido frente a meta previa de mediana mayor a 20 min | Medir repetición voluntaria aparte. Revisar la meta si el final natural llega antes |
| G4 · congelamiento | Contenido completo acordado, regresión, accesibilidad, derechos y migraciones probadas | Congelar novedades y priorizar pérdidas, bloqueos, controles |
| G5 · publicar | Aprobaciones de plataforma y del equipo, candidato reproducible y plan de reversión | Posponer y comunicar internamente qué falta |

Una duración objetivo de 15–20 minutos y exigir más de 20 como única señal de éxito pueden empujar a rellenar la demo. Definir el denominador y el criterio antes de mirar datos. [Ensayo](../../playbooks/playtest.md) · [Distribución](../../playbooks/steam.md).
