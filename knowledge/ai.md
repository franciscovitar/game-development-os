# Delegar programación sin perder el diseño

## Reparto recomendado

- IA autónoma dentro de una rama acotada. Redactar casos límite, generar datos sintéticos, localizar referencias, proponer una función aislada, comparar trazas y documentar reproducción.
- IA con revisión de otra persona. Contratos entre roles, evolución del save, cambios de dependencias, shaders y perf. Requerir test previo y medición posterior. En escenas complejas preferir cambios manuales en editor y diffs chicos.
- Decisión humana. Qué sensación es divertida, dirección artística, qué recortar, si el rendimiento alcanza, permisos, costos, publicación, credenciales, acuerdos y licencias.

## Ejemplo de encargo a Claude, Codex u otro asistente

> Leé AGENTS.md, CHECKPOINT.md y el contrato de FE-003. Reproducí el caso de un borde compartido desde la raíz. Cambiá sólo field.gd y su prueba si encontrás un desacuerdo verificable. Mantené el formato de alturas, la diagonal y el retorno de sand. Mostrá antes y después, pruebas, límites y cómo revertir. Si no aparece el fallo, entregá la traza mínima y dejá el código intacto.

Separar quien propone y quien revisa. Pedirle al revisor que empiece por el caso que invalidaría la solución, sin mostrarle una conclusión deseada. Si dos asistentes están de acuerdo y el motor falla, manda la ejecución. Para revisar sólo arquitectura usar [esta guía](../skills/architecture-review/SKILL.md).

## Cuánto cuesta realmente

Para una API, registrar por tarea entrada no cacheada, lecturas y escrituras de caché y salida, multiplicar cada cantidad por su precio vigente por millón y dividir por un millón. Sumar reintentos, tiempo de revisión y corrección. En suscripciones separar pago fijo, cuotas y tiempo bloqueado. Evitar cargar todo el repo en cada tarea. Usar rutas, un ejemplo, la restricción y una prueba. Mantener la opción de completar el trabajo sin consumo pago.

En el experimento aleatorizado temprano de METR participaron 16 personas con experiencia en sus proyectos y 246 tareas. Las herramientas de aquel período aumentaron el tiempo medio estimado alrededor de una quinta parte. La actualización posterior advierte sesgos de selección, entre ellos quién está dispuesto a trabajar sin IA. Diferencias de motor, experiencia y generación de modelos impiden transferir una cifra al equipo. Fuentes [learn y m](../evidence/sources.md).

Prueba interna sugerida. Emparejar tareas semejantes por dificultad y persona. Alternar con y sin IA, registrar minutos hasta PR aceptable, revisiones, errores reabiertos y gasto incremental. No medir líneas por hora. Si una persona aprende Godot con la herramienta, anotar también si puede explicar y corregir el cambio al día siguiente.

## Pesos abiertos y datos

Qwen2.5-Coder-7B-Instruct (ml) es un candidato con ficha Apache 2.0, elegido como referencia concreta para una eventual prueba local. No se afirma que sea el líder actual ni que domine Godot 4.8. A 4 bits, siete mil millones de parámetros implican unos 3,5 GB sólo de pesos ideales. Escalas, contexto y runtime suman memoria. Verificar licencia de la variante, hardware, latencia y procedencia de cualquier cuantización. No cargar código remoto ni claves en un ensayo.

La ficha de wallstoneai (hf2) rotula su corpus, pero eso no resuelve los permisos por fragmento ni la compatibilidad con nuestra API. En otra colección de instrucciones (hf2:1) hay texto de licencia presentado como código para explicar. Esto demuestra un problema concreto de calidad en una muestra, sin permitir estimar la tasa del conjunto. Antes de entrenar, auditar origen, permisos, duplicados, versión y separación de evaluación. Por ahora conviene recuperar la sección oficial pertinente y ejecutar el resultado.

Prueba de admisión para cualquier modelo. En una copia aislada comparar una compra con saldo insuficiente, un trazo que cruza cuatro bloques, una pausa con efecto activo y un guardado truncado. Mismo contexto y tiempo. Registrar parseo, comportamiento, llamadas inventadas, ediciones fuera de alcance y minutos de revisión. Rechazar si reduce costo aparente a cambio de pérdida de datos o cambios no pedidos.
