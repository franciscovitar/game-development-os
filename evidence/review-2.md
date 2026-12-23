# ¿Alcanza Game Development OS para construir Flat Everest?

**23/12/2026 · segunda revisión.** Sí para empezar un prototipo en equipo y detectar errores antes de producir contenido en serie. La decisión de financiar seis capas o fijar un lanzamiento todavía depende de evidencia del juego real. Recomiendo cerrar la búsqueda general y abrir una investigación puntual únicamente cuando cambie una decisión concreta.

[Arranque por rol](../START_HERE.md) · [Pruebas de entrada y rendimiento](input-performance.md) · [Referencias y nivel de acceso](references-2.md) · [Estado siguiente](../CHECKPOINT.md)

## Qué se intentó refutar

Partimos del [cierre de la primera entrega](https://github.com/franciscovitar/game-development-os/tree/82115298da6d31a1676fca5587a14998da9ec18f), su [auditoría](audit.md), el diseño técnico v1.1 y el plan v1.0 del equipo. Pregunta rectora para cada área: ¿qué seguiría fallando aunque pasaran todas las pruebas anteriores? Priorizamos pérdida de trabajo, mediciones engañosas, riesgo de fatiga y dependencias que bloquean a otro rol.

Se revisaron API de versión fija, secciones de documentación, proyectos abiertos y estudios originales según el [registro de la segunda ronda](references-2.md). Se probaron variantes locales sin modificar datos de personas ni usar cuentas de distribución. Los ensayos técnicos usan Godot 4.8 estable, Linux sin pantalla y Blender 4.3.2 en segundo plano. No se reclutaron jugadores. Las recomendaciones de diseño son hipótesis salvo donde se indique un resultado ejecutado.

## Conclusiones para tomar decisiones

1. **Medir el gesto antes de deformar.** Un rayo geométricamente correcto puede cobrar de más al volver a apuntar después de modificar la montaña. Sobre los mismos gestos, 135 incumplimientos de 405 pasaron a cero. Cambia cuánto material se retira. I2 debe volver a calibrar el precio de las mejoras. [Comparación y límites](input-performance.md).
2. **Conservar el campo y el render por bloques por ahora.** Una pasada tocó siete bloques. Actualizar el color una vez por cara redujo la mediana del tramo largo de 7,426 a 6,491 ms. El P99 subió de 8,887 a 9,295 ms. Evitar un port a C++ o una actualización parcial de buffers hasta medir en la máquina mínima. Ambas alternativas añaden mantenimiento y pruebas de paridad. Ver T1–T6.
3. **Separar precio y desgaste.** En el simulador, sumar los excedentes de los bonos hizo que la duración central cambiara apenas un segundo al variar su coincidencia. Un tope rígido llegó a penalizar la coincidencia. Probar la suma contra el producto en trazas humanas antes de adoptar una regla. [Experimento](../knowledge/progression.md).
4. **Probar la sensación antes de ampliar el árbol de mejoras.** La nueva variante sonora permite comparar una señal fija y otra ligada al trabajo. El estudio H7, con 204 participantes en un juego serio, no encontró mejora de duración o experiencia al añadir mecánicas en ese contexto. No demuestra que las mejoras sobren en un incremental. Justifica medir qué aportan a esta interacción. [Guion](../playbooks/feel.md).
5. **Verificar la ruta completa de contenido.** El intercambio Godot → Godot de la primera entrega omitía el exportador de Blender. La prueba nueva detectó el eje equivocado y distinguió una edición reimportada. Un segundo problema apareció al clonar sin caché de traducciones. Validar el paquete en un directorio separado ahora cubre ambos extremos de la cadena de recursos, con modelos de prueba y sin validar la apariencia final. [Producción](../playbooks/delivery.md).
6. **Proteger el trabajo que ya existe.** La nueva versión de alturas distingue ausencia, daño y conflicto. Recupera una ranura sana y bloquea escrituras ante incertidumbre. Falta un guardado integral que preserve terreno, polvo y hallazgos como una unidad. [Formato y recuperación](../knowledge/storage.md).

## Auditoría material

COVERED se limita a la prueba indicada. PARTIAL implica evidencia insuficiente para el producto completo. OPEN requiere pruebas o decisiones todavía ausentes. NOT_APPLICABLE excluye alcance sin demanda actual. Las claves apuntan al [registro con fecha, URL, rol y profundidad](references-2.md).

| Pregunta | Estado y evidencia | Qué podría cambiar la decisión |
|---|---|---|
| ¿Un mismo trazo recto cobra igual? | COVERED en 135 combinaciones. [Prueba](../lab/terrain/input_probe.gd), M1–M5 | I3 probar curvas reales, pérdida de foco y zoom extremo. La normalización por alto es una elección |
| ¿Hay 60 FPS y buena respuesta? | PARTIAL. [Medición de CPU](input-performance.md), T1–T6, H1 | I4 ejecutar [ensayo gráfico](../playbooks/device.md) en PC mínima y registrar tirones. Sin GPU no se puede cerrar |
| ¿Se conserva la geometría y el color? | COVERED para las referencias sintéticas. [Test](../lab/terrain/colors_test.gd) y [rayos](bench.md) | I1 comparar siluetas, luz real y herramienta colocada. La prueba numérica comparte parte del motor |
| ¿Se pueden actualizar los assets? | PARTIAL. [Ida desde Blender](../tools/art_check.py), B1–B2 | I1 repetir en su archivo de producción y acreditar derechos |
| ¿El paquete carga en tres idiomas? | COVERED en el laboratorio con un PCK de prueba. [Verificador](../tools/verify.py), B3–B6, L1–L6 | I4 probar ejecutable desde Windows sin editor ni fuente instalada. El texto chino necesita revisión humana |
| ¿Se protege una partida completa? | PARTIAL. [26 casos de alturas](../lab/terrain/storage_test.gd), S1–S5 | I3 inyectar fallo entre compra, desgaste e hito. Ensayar conflicto y disco lleno |
| ¿La cadencia evita fatiga? | OPEN. H1–H3 y H9, [alternativas](../playbooks/feel.md) | I2 medir esfuerzo, abandono y control con personas. Un modo sin clic aún exige mover la mano |
| ¿El audio o una curiosidad aportan valor? | PARTIAL. A1–A4, H2–H4. [18 controles](../lab/terrain/sound_test.gd) | I1 e I2 evaluar sonido audible y recuerdo diferido. Sin escucha ni datos humanos |
| ¿La progresión soporta estilos diferentes? | PARTIAL. [Simulación](../tools/sensitivity.py), H5–H8 y H10 | I2 reemplazar tasas supuestas por sesiones consentidas. Conservar también abandonos y pausas |
| ¿Compensa instalar otro framework, modelos o un SDK? | PARTIAL. [Comparación previa](ecosystem.md) y P1–P3 | Mantener herramientas actuales hasta medir pérdida de tiempo o necesitar una función de plataforma. No se probó compatibilidad de plugins |
| ¿Se puede aprobar distribución o demanda? | OPEN. [Lista de entrega](../playbooks/steam.md), P1–P4 | I4 y responsable de producto validar titularidad, build, presentación, tráfico y costos. Ni un playtest ni esta investigación estiman ventas |
| ¿Se necesitan multijugador, entrenamiento de modelos o backend en vivo? | NOT_APPLICABLE para G0/G1 | Reabrir si cambia la experiencia elegida o aparece una necesidad operativa concreta |

## Cuándo dejar de investigar

El cuello actual es evidencia de ejecución externa. Otra colección de patrones no corrige los problemas de tacto, tiempos de cuadro, retorno de jugadores o derechos. Conservar esta revisión mientras las pruebas de una copia limpia sigan pasando. Revisar una sección si cambia de versión el motor, aparece un fallo reproducible, un rol no puede completar su tarea con la guía, la plataforma cambia requisitos o las sesiones contradicen una decisión.

**Orden recomendado**. I3 e I4 miden el equipo real. I1 integra la lima de producción. I2 compara sonido y esfuerzo. Si la gente comprende la interacción y quiere seguir, construir una sola compra con guardado y restauración completos. Si no, mejorar primero la marca, el contacto y los controles. En ambos casos, registrar la decisión y el caso que podría invalidarla antes de aumentar alcance.
