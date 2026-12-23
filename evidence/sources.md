# Registro de fuentes · 23/12/2026

Cada clave lleva al original consultado y señala el uso que se le dio. Se leyeron secciones o extractos pertinentes, fichas de modelos, README y resúmenes de investigaciones según disponibilidad. No se auditó la implementación completa de terceros ni se descargaron modelos. Los tutoriales explican una forma de uso. Los foros aportan síntomas. Ninguno reemplaza una comprobación local.

Las páginas /stable/ pueden cambiar. Para reproducir la entrega consultar la versión 4.8 junto con el binario de [medición](bench.md). Revalidar fichas, licencias y compatibilidad antes de adoptar una dependencia. Verificar reglas de Valve de nuevo antes de comprometer fechas o dinero.

| Clave y enlace | Alcance de la consulta |
|---|---|
| [ver](https://godotengine.org/download/archive/) | Archivo oficial. 4.8 estable del 10/12/2026. Contrastar con binario. |
| [gl](https://docs.godotengine.org/en/4.8/tutorials/rendering/renderers.html) | Renderers. Comparar compatibilidad y funciones necesarias. |
| [node](https://docs.godotengine.org/en/stable/tutorials/best_practices/scene_organization.html) | Organización de escenas. Dependencias explícitas desde el padre. |
| [ut](https://docs.godotengine.org/en/stable/tutorials/best_practices/autoloads_versus_regular_nodes.html) | Autoloads. Evaluar ciclo de vida y alcance. |
| [cache](https://docs.godotengine.org/en/4.8/tutorials/scripting/resources.html) | Resources compartidos y caché. Distinguir catálogo de sesión. |
| [gdstyle](https://docs.godotengine.org/en/stable/tutorials/scripting/gdscript/gdscript_styleguide.html) | Guía idiomática, nombres y presentación de scripts. |
| [gdtype](https://docs.godotengine.org/en/stable/tutorials/scripting/gdscript/static_typing.html) | Tipado gradual. Contratos, inferencia y límites. |
| [time](https://docs.godotengine.org/en/stable/tutorials/scripting/pausing_games.html) | Pausa de árbol. Revisar modos de proceso y señales. |
| [engine](https://docs.godotengine.org/en/4.5/classes/class_engine.html) | Referencia 4.5 de time_scale como antecedente. Verificar en versión elegida. |
| [mesh](https://docs.godotengine.org/en/stable/classes/class_arraymesh.html) | ArrayMesh. Formato de arreglos y orientación de triángulos. |
| [mesh:1](https://docs.godotengine.org/en/stable/tutorials/3d/procedural_geometry/arraymesh.html) | Tutorial procedural. Construcción de superficies. |
| [geo](https://docs.godotengine.org/en/4.8/classes/class_geometry3d.html) | Geometry3D 4.8. Intersección de triángulo y rayo. |
| [dda](https://www.eecs.yorku.ca/~amana/research/grid.pdf#page=1) | Amanatides y Woo, 1987. Recorrido de grillas. Adaptación propia a XZ. |
| [height](https://docs.godotengine.org/en/stable/classes/class_heightmapshape3d.html) | HeightMapShape3D. Alternativa para cuerpos físicos. |
| [input](https://docs.godotengine.org/en/stable/classes/class_inputeventmousemotion.html) | MouseMotion. Agregación y huecos del trazo. |
| [joy](https://docs.godotengine.org/en/4.8/tutorials/inputs/controllers_gamepads_joysticks.html) | Mando 4.8. Zonas muertas y entrada. |
| [sh:1](https://docs.godotengine.org/en/4.8/tutorials/shaders/shader_reference/spatial_shader.html) | Shader espacial 4.8. Espacio de NORMAL en fragmento. |
| [gpu](https://docs.godotengine.org/en/stable/classes/class_multimesh.html) | MultiMesh. Instancias y límites de descarte por objeto. |
| [audio](https://docs.godotengine.org/en/stable/tutorials/audio/audio_buses.html) | Buses de audio y efectos. |
| [blender](https://docs.godotengine.org/en/stable/tutorials/assets_pipeline/importing_3d_scenes/available_formats.html) | Formatos de importación. GLB y dependencia del importador de Blender. |
| [gltf](https://docs.godotengine.org/en/4.8/classes/class_gltfdocument.html) | GLTFDocument. Escritura y lectura usada en la prueba. |
| [prof](https://docs.godotengine.org/en/stable/tutorials/performance/cpu_optimization.html) | Optimización CPU. Medir antes de portar. |
| [perf](https://docs.godotengine.org/en/4.8/tutorials/scripting/debug/the_profiler.html) | Profiler. Tiempos de cuadro y física. |
| [tests](https://docs.godotengine.org/en/stable/tutorials/editor/command_line_tutorial.html) | CLI. Importación y ejecución headless. |
| [gdfile](https://docs.godotengine.org/en/stable/classes/class_fileaccess.html) | FileAccess. Lectura y escritura de datos. |
| [dir](https://docs.godotengine.org/en/4.8/classes/class_diraccess.html) | DirAccess. Comprobar errores al renombrar. |
| [gdsave](https://docs.godotengine.org/en/stable/tutorials/io/saving_games.html) | Tutorial de guardado. Ejemplo orientativo, no cubre recuperación integral. |
| [vcs](https://docs.godotengine.org/en/stable/tutorials/best_practices/version_control_systems.html) | Archivos y exclusiones del proyecto. |
| [uid](https://godotengine.org/article/uid-changes-coming-to-godot-4-4/) | Cambios desde 4.4. Conservar UID de scripts. |
| [lfs](https://docs.github.com/en/repositories/working-with-files/managing-large-files/about-git-large-file-storage) | GitHub. Los punteros remiten a almacenamiento separado. |
| [ci](https://docs.github.com/en/enterprise-cloud%40latest/actions/reference/security/secure-use) | GitHub Actions. Revisar permisos, dependencias y SHA completo. |
| [legal](https://docs.godotengine.org/en/stable/about/complying_with_licenses.html) | Godot. Obligaciones y avisos al distribuir. |
| [asset](https://polyhaven.com/license) | Poly Haven. Alcance de CC0 sobre sus assets. |
| [forum](https://forum.godotengine.org/t/is-it-possible-to-provide-customized-mesh-data-to-the-shader/119482) | Foro Godot. Datos personalizados para shaders. Pista técnica. |
| [forum2](https://forum.godotengine.org/t/strange-patch-of-inverted-normals/55054) | Foro Godot. Normales invertidas al importar. Caso individual. |
| [demos](https://github.com/godotengine/godot-demo-projects) | Ejemplos del motor. Elegir rama compatible. |
| [terrain](https://github.com/TokisanGames/Terrain3D) | Terrain3D. Terreno especializado mediante extensión. |
| [gdquest](https://github.com/gdquest-demos/godot-design-patterns) | GDQuest. Patrones de juego y estados. |
| [game](https://github.com/godotengine/tps-demo) | TPS demo. Ejemplo de escenas 3D. |
| [testsrepo](https://github.com/bitwes/Gut) | GUT. Compatibilidad por versión y suites. |
| [tester](https://github.com/godot-gdunit-labs/gdUnit4) | GdUnit4. Integración en editor y pruebas de escena. |
| [lint](https://github.com/Scony/godot-gdscript-toolkit) | GDToolkit. Formato y lint. |
| [awesome](https://github.com/Calinou/awesome-godot) | Awesome Godot. Descubrimiento. Revalidar cada entrada. |
| [h:1](https://godotengine.org/article/godot-showcase-dogwalk/) | Entrevista DOGWALK. Experiencia de producción Blender y Godot. |
| [post:1](https://godotengine.org/article/godot-showcase-2dynamic-games-lumencraft/) | Entrevista Lumencraft. Destrucción personalizada en otra generación del motor. |
| [ml](https://huggingface.co/Qwen/Qwen2.5-Coder-7B-Instruct) | Qwen2.5 Coder 7B Instruct. Ficha y licencia de pesos. |
| [hf2](https://huggingface.co/datasets/wallstoneai/godot-gdscript-dataset) | wallstoneai. Ficha de corpus de GDScript, procedencia por revisar. |
| [hf2:1](https://huggingface.co/datasets/arunsrajan/godot4_training_data_sphinx_v2) | arunsrajan. Ejemplo de contaminación de instrucciones. |
| [learn](https://arxiv.org/abs/2507.09089) | METR, 2025. Experimento aleatorizado en proyectos maduros. |
| [m](https://metr.org/blog/2026-02-24-uplift-update/) | METR, actualización 24/02/2026. Sesgo de participación. |
| [feel](https://www.sciencedirect.com/science/article/pii/S1875952118300879) | Entertainment Computing, 2020. Intensidad audiovisual en RPG de acción. Resumen. |
| [qual:2](https://www.jesperjuul.net/text/juiciness.pdf#page=1) | Juul y Begy, FDG/DiGRA 2016. Feedback, percepción y desempeño. |
| [idle:1](https://research.monash.edu/en/publications/playing-to-wait-a-taxonomy-of-idle-games/) | Alharthi y colaboradores, CHI 2018. Taxonomía de idle games. |
| [a11y:1](https://learn.microsoft.com/en-us/gaming/accessibility/xbox-accessibility-guidelines/107/) | Xbox Accessibility Guideline 107. Alternativas de entrada. |
| [deck](https://partner.steamgames.com/doc/steamhardware/compat) | Valve. Compatibilidad y altura mínima de caracteres. |
| [direct](https://partner.steamgames.com/steamdirect) | Steam Direct. Tarifa y ventanas temporales. |
| [fee](https://partner.steamgames.com/doc/gettingstarted/appfee) | Steamworks. Recuperación de la tarifa y condiciones. |
| [slam](https://partner.steamgames.com/doc/gettingstarted/onboarding) | Onboarding. Espera, revisión y verificación. |
| [release](https://partner.steamgames.com/doc/store/releasing) | Lanzamiento. Página visible y pasos manuales. |
| [act](https://partner.steamgames.com/doc/marketing/upcoming_events/nextfest/june_2027) | Next Fest junio 2027. Fechas, requisitos y elegibilidad. |
| [playtest](https://partner.steamgames.com/doc/features/playtest) | Steam Playtest. AppID separado vinculado al producto. |
| [steam](https://partner.steamgames.com/doc/gettingstarted/contentsurvey) | Content Survey. IA previa y en ejecución. |
| [cloud](https://partner.steamgames.com/doc/features/cloud) | Steam Cloud. Sincronización de archivos. |
| [wl](https://partner.steamgames.com/doc/marketing/wishlist) | Listas de deseados. FAQ sobre umbral de visibilidad. |
