# Segunda investigación · referencias comprobables

Fecha de consulta 23/12/2026. Complementa [el registro inicial](sources.md). Los identificadores remiten a las decisiones del [informe](review-2.md). La fecha es la del relevamiento, los años citados corresponden a cada publicación. Puede haber varias secciones del mismo manual. No se las trata como corroboraciones independientes.

Las fuentes técnicas son secciones puntuales de manuales y documentación de API de Godot 4.8 salvo indicación distinta. Para estudios se indica el nivel de acceso. Usamos artículos de otras tareas para proponer ensayos, sin atribuir a este equipo resultados de otros juegos. Enlaces a ramas móviles y fichas comerciales necesitan una revisión nueva al adoptar una versión. No se copiaron activos, pesos ni implementaciones ajenas.

| ID y original | Sección consultada, función y límite |
|---|---|
| [M1](https://docs.godotengine.org/en/4.8/classes/class_inputeventmousemotion.html) | InputEventMouseMotion · nota sobre relative y eventos sin movimiento. Motiva el control de reposo. |
| [M2](https://docs.godotengine.org/en/4.8/classes/class_input.html) | Input.use_accumulated_input · agrupamiento por cuadro. Más eventos también cuestan CPU. |
| [M3](https://docs.godotengine.org/en/4.8/classes/class_viewport.html) | Viewport.push_input · in_local_coords. Inyección sintética sin pasar por todos los remapeos del sistema. |
| [M4](https://docs.godotengine.org/en/4.8/classes/class_camera3d.html) | Camera3D.project_ray_origin · coordenadas de pantalla. Ver DDA en el primer registro. |
| [M5](https://docs.godotengine.org/en/4.8/tutorials/rendering/multiple_resolutions.html) | Multiple resolutions · ajuste de escala. La normalización por alto es una decisión experimental nuestra. |
| [T1](https://docs.godotengine.org/en/4.8/classes/class_time.html) | Time · get_ticks_usec y reloj monotónico. Medición de duraciones. |
| [T2](https://docs.godotengine.org/en/4.8/classes/class_node.html) | Node · get_process_delta_time. Diferencias con segundos reales. |
| [T3](https://docs.godotengine.org/en/4.8/classes/class_displayserver.html) | DisplayServer · get_name, window_can_draw. Separar pruebas de medición gráfica. |
| [T4](https://docs.godotengine.org/en/4.8/tutorials/performance/general_optimization.html) | General optimization · bottlenecks. Acelerar CPU no predice la mejora en GPU. |
| [T5](https://docs.godotengine.org/en/4.8/classes/class_renderingserver.html) | RenderingServer.frame_post_draw. Alternativa para observar actualización de viewports. No equivale a emisión de luz por el monitor. |
| [T6](https://docs.godotengine.org/en/4.8/classes/class_arraymesh.html) | ArrayMesh.surface_update_vertex_region. Opción futura si la medición aísla transferencia. Sin adopción. |
| [B1](https://docs.blender.org/manual/en/4.3/addons/import_export/scene_gltf2.html) | Blender 4.3 · glTF 2.0, opción Y Up. Extracto del manual. Contrastado con el exportador instalado. |
| [B2](https://docs.godotengine.org/en/4.8/tutorials/assets_pipeline/importing_3d_scenes/import_configuration.html) | Import configuration · reimportación en editor. La prueba usa CLI y no abre el inspector. |
| [B3](https://docs.godotengine.org/en/4.8/tutorials/editor/command_line_tutorial.html) | CLI · --export-pack y --main-pack. En combinación con el experimento empaquetado. |
| [B4](https://docs.godotengine.org/en/4.8/tutorials/export/exporting_projects.html) | Exporting projects · filtros, PCK, templates y tipos de exportación. Distinguir recursos de ejecutable. |
| [B5](https://docs.godotengine.org/en/4.8/classes/class_fileaccess.html) | FileAccess · inclusión de formatos sin importar en export. Riesgo para JSON y datos futuros. |
| [B6](https://github.com/godotengine/godot/blob/master/.github/actions/godot-project-test/action.yml) | Motor open source, acción godot-project-test en master · extracto YAML de importación. Precedente, no dependencia ni validación de nuestro runner. |
| [L1](https://docs.godotengine.org/en/4.8/tutorials/i18n/localization_using_spreadsheets.html) | Localization using spreadsheets · carga de CSV, UTF-8 y registro de traducciones. |
| [L2](https://docs.godotengine.org/en/4.8/classes/class_translationserver.html) | TranslationServer.add_translation y get_loaded_locales. Uso en escena y control de ciclo de vida. |
| [L3](https://docs.godotengine.org/en/4.8/tutorials/best_practices/version_control_systems.html) | Version control · *.translation como archivo generado. |
| [L4](https://docs.godotengine.org/en/4.8/tutorials/ui/gui_using_fonts.html) | Using fonts · system fallback y restricciones de glifos. |
| [L5](https://docs.godotengine.org/en/4.8/tutorials/i18n/internationalizing_games.html) | Internationalizing games · límites de pseudolocalización con CJK. |
| [L6](https://partner.steamgames.com/doc/store/localization/languages) | Valve · tabla de nombres de idiomas para Steamworks. Distinguir es, es-419 y zh-CN. |
| [S1](https://docs.godotengine.org/en/4.8/classes/class_hashingcontext.html) | HashingContext.start y HASH_SHA256 · detección de cambios accidentales con API del motor. |
| [S2](https://docs.godotengine.org/en/4.8/classes/class_packedbytearray.html) | PackedByteArray.encode_u32 · campos numéricos de la cabecera. |
| [S3](https://docs.godotengine.org/en/4.8/classes/class_fileaccess.html) | FileAccess.flush · escritura de búfer y costo. No certifica recuperación tras pérdida de energía. |
| [S4](https://docs.godotengine.org/en/4.8/tutorials/inputs/handling_quit_requests.html) | Handling quit requests · notificación de cierre. Guardar también durante la sesión. |
| [S5](https://docs.godotengine.org/en/4.8/tutorials/io/saving_games.html) | Saving games · serialización binaria y alternativas legibles. |
| [A1](https://docs.godotengine.org/en/4.8/classes/class_audiostreamwav.html) | AudioStreamWAV · formato PCM de 16 bits. |
| [A2](https://docs.godotengine.org/en/4.8/classes/class_audiostreamplayer.html) | AudioStreamPlayer · volumen lineal y dB. Una misma ganancia no garantiza igual sonoridad. |
| [A3](https://docs.godotengine.org/en/4.8/classes/class_audiostreamgenerator.html) | AudioStreamGenerator · advertencia de rendimiento con GDScript. Razón para probar PCM pregenerado. |
| [A4](https://docs.godotengine.org/en/4.8/tutorials/audio/sync_with_audio.html) | Sync with audio · latencia de salida. Un reloj de juego y la mezcla tienen tiempos distintos. |
| [H1](https://pubmed.ncbi.nlm.nih.gov/27045915/) | Friston et al. (2016) · pointing and steering. Resumen PubMed, aparato y tareas específicos. |
| [H2](https://pubmed.ncbi.nlm.nih.gov/12195518/) | Audiotactile interactions in roughness perception (2002). Resumen PubMed, experimentos con superficies físicas. |
| [H3](https://pubmed.ncbi.nlm.nih.gov/18638461/) | Selective effects of auditory stimuli on tactile roughness perception (2008). Resumen PubMed. Efecto distinto según estímulo. |
| [H4](https://www.sciencedirect.com/science/article/pii/S2211949326000153) | Viccari et al. (2026) · The sound of the Roman Empire. Destacados del artículo. Resultados de aprendizaje y códice, sin extrapolar magnitudes. |
| [H5](https://www.sciencedirect.com/science/article/pii/S1071581918305251) | Cutting, Gundry y Cairns (2019) · Busy doing nothing? Resumen, encuesta de un juego móvil, 1.972 respuestas. |
| [H6](https://ieeexplore.ieee.org/document/10645671/) | Exploring Engagement in Idle Game Design, IEEE CoG (2024). Resumen de dos estudios preliminares. Falta de significación no prueba equivalencia. |
| [H7](https://research.utwente.nl/en/publications/dive-deeper-empirical-analysis-of-game-mechanics-and-perceived-va/) | Dive Deeper · resumen de experimento con 204 participantes en un juego serio. Transferencia limitada al entretenimiento comercial. |
| [H8](https://www.guillaumelevieux.com/siteperso/contents/papers/papers/cig2016.pdf#page=1) | Design Influence on Player Retention · resumen. Análisis temporal en un título de otra escala. Motiva registrar cuándo se sale. |
| [H9](https://gameaccessibilityguidelines.com/avoid-repeated-inputs-button-mashing-quick-time-events/) | Game Accessibility Guidelines · recomendación sobre entradas repetidas. Guía profesional, no estudio causal. |
| [H10](https://www.gamedeveloper.com/design/the-math-of-idle-games-part-i) | The Math of Idle Games, Part I · extracto de artículo profesional sobre crecimiento y generadores. No provee los parámetros de la simulación. |
| [P1](https://partner.steamgames.com/doc/sdk/api) | Steamworks SDK · SteamAPI_Init y contexto de lanzamiento. Probar inicialización y fallo. |
| [P2](https://store.godotengine.org/asset/godotsteam/godotsteam-gdextension/) | Ficha de GodotSteam GDExtension en la tienda del motor. Sólo describe capacidades. |
| [P3](https://github.com/GodotSteam/GodotSteam/blob/master/readme.md) | README upstream en GitHub · aviso de migración a Codeberg. No asumir que el espejo contiene la versión vigente. |
| [P4](https://docs.github.com/en/repositories/managing-your-repositorys-settings-and-features/customizing-your-repository/licensing-a-repository) | GitHub Docs · licencias de repositorios públicos. Requiere acuerdo de los titulares para definir la licencia. |
