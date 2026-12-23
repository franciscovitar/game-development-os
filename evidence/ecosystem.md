# Qué adoptar, qué aprender y qué dejar afuera

Criterio de entrada. Comparar con conservar el motor sin extensiones, instalación limpia, licencia del recurso concreto, versión, costo de exportar, mantenimiento, fallos sin red y posibilidad de retirar la herramienta. La lista aportada por el equipo se usó para encontrar fuentes primarias. Stars, rankings y etiquetas de directorio no puntúan calidad. Las claves enlazan al [registro](sources.md).

| Candidato | Aporte y costo oculto | Dictamen y prueba de entrada |
|---|---|---|
| godot-demo-projects y TPS demo (demos, game) | Ejemplos oficiales de entrada, cámara y organización 3D. master puede acompañar desarrollo del motor y los assets pueden tener avisos propios | Leer rama compatible, aislar una idea en una escena nueva y verificar export. Evitar arrastrar un controlador de shooter al diorama |
| GDQuest patterns (gdquest) | Máquinas de estados útiles para herramientas con transiciones complejas. Añaden objetos y rutas | Empezar con enum. Comparar al introducir carga, sobrecalentamiento e interrupción concurrente |
| Terrain3D (terrain) | Terreno vía GDExtension C++ con herramientas especializadas. Incorpora versiones y binarios por plataforma, además de adaptar coordenadas y edición en caliente | Mantener campo propio para 128². En un mapa mayor reproducir la misma traza, volumen, guardado y export en ambos |
| GUT (testsrepo) | Suites y dobles en GDScript. La tabla consultada obliga a comprobar combinaciones concretas de motor y addon | Evaluar si se multiplican los dobles de Steam o inventario. Antes pasar una suite en editor y CLI de 4.8 |
| GdUnit4 (tester) | Herramientas de prueba integradas y soporte de varios lenguajes. Otro plugin para instalar y ajustar | Comparar con GUT en una sola escena, medir tiempo de diagnóstico. Elegir uno si mejora el flujo |
| GDToolkit (lint) | Linter y formateador independientes. El parser puede diferir del motor | Probar en una rama sobre un archivo representativo y revisar falsos positivos. No reformatear todo durante una entrega |
| Poly Haven (asset) | Assets CC0 bajo el alcance indicado. Texturas pesadas pueden romper presupuesto y estética | Usar sólo si complementan arte propio, registrar URL puntual, reducir resolución y medir. No extrapolar licencia a web, API o logos |
| Awesome Godot y foro (awesome, forum, forum2) | Índice y pistas de fallos. Un problema de normales importadas tiene causas distintas a una costura procedural | Primero probar una cara con orientación conocida, normales y cámara fija. Reproducir el fallo localmente antes de copiar correcciones |
| Pesos y datasets de Hugging Face (ml, hf2, hf2:1) | Alternativas para asistencia local, no necesarias en runtime. Costos de hardware, mantenimiento y control de datos | [Evaluación](../knowledge/ai.md). Sin descarga, entrenamiento ni inclusión en el juego |

**Dos casos de producción**. La experiencia de DOGWALK (h:1) es útil para discutir qué pasa cuando artistas iteran entre Blender y Godot. Extraemos una prueba de reimportación repetida con escala y material. Lumencraft (post:1) muestra un equipo que resolvió destrucción específica con tecnología propia sobre otra generación del motor. Es evidencia de que el costo de una solución especializada puede justificarse en otro producto. No permite estimar los FPS de nuestra malla ni obliga a escribir C++.

**Antes de incorporar código ajeno** registrar repo, ruta, SHA o versión, fecha, licencia del código y assets por separado, avisos a conservar, última prueba en el motor fijado y responsable. Si faltan derechos o exportación reproducible, retener la alternativa local. El laboratorio se escribió para este proyecto sin incorporar paquetes de terceros.
