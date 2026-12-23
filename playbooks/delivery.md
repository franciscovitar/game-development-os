# Antes de pasar recursos al juego comercial

Referencias [B1–B6, L1–L6 y P1–P4](../evidence/references-2.md). Probar siempre en copia limpia. La importación previa puede ocultar archivos faltantes.

## I1 · Blender y pivote

Desde la raíz, con Blender y Godot en PATH o con las rutas de ejecutables en las variables BLENDER y GODOT, ejecutar `python tools/art_check.py`. Es opcional y todo se genera en un proyecto temporal. [El generador](../tools/blender_fixture.py) parte de una escena vacía. [El inspector](../tools/inspect_glb.gd) evalúa las mallas importadas por el editor de Godot.

| Paso reproducido | Resultado observado |
|---|---|
| Exportar GLB con convención +Y arriba | Hoja 4 × 0,2 × 0,8, mínimo (0, 0, −0,4), mango centrado en X=4,75 y materiales presentes |
| Modificar y reimportar sobre la misma ruta | Centro del mango en X=5. Si conserva 4,75, se usó una copia anterior |
| Desactivar conversión de eje deliberadamente | Altura de la hoja 0,8 y mínimo Y=−0,4. Se rechazó por geometría, como se esperaba |

El resultado de tres etapas sólo cubre esa pieza geométrica en Blender 4.3.2 y Godot 4.8. Para una lima nueva, acordar el ancla de contacto, ajustar el patrón esperado a la nueva escala, conservar un cambio negativo y verificar una captura lateral, UV, textura y sombra. La presencia de un material no acredita que el color o la textura sean correctos.

## I1 e I4 · idiomas

La fuente es [localization.csv](../lab/terrain/localization.csv), UTF-8 sin BOM. Conservar identificadores, placeholders y archivo .import. Las traducciones binarias se regeneran al importar. En una copia sin caché el registro inicial en project.godot intentó leer binarios inexistentes y el proceso terminó con estado cero pese a los errores. La escena ahora registra sus traducciones al entrar y las retira al salir. Al pasar a múltiples escenas simultáneas, mover esa responsabilidad al dueño común para no perder traducciones al cerrar una.

```sh
godot --headless --path lab/terrain --import
godot --path lab/terrain --language es
godot --path lab/terrain --language en
godot --path lab/terrain --language zh_Hans
```

Cerrar cada ventana antes de abrir la siguiente. Se cruzan tres idiomas, tres tamaños (800 × 600, 1280 × 800 y 1920 × 1080) y dos modos en [18 estados](../lab/terrain/locale_test.gd). Se comprueba el encabezado, instrucción, valor numérico y encaje general. Aún hay que verificar todos los glifos en el sistema final, tipografías y permisos, texto largo y calidad del chino simplificado con una persona competente. El formato decimal sigue fijo en el laboratorio.

Valve identifica chino simplificado como schinese y español latinoamericano como latam. Sus etiquetas de API no coinciden con los nombres internos de esta muestra. Mapear explícitamente schinese → zh_Hans, english → en y latam → es mientras haya un solo español. Antes de declarar español de España, revisar el voseo. Mantener selección manual si el ajuste de plataforma falla.

## I3 e I4 · paquete y distribución

El [verificador](../tools/verify.py) exporta un PCK temporal con [perfil Windows](../lab/terrain/export_presets.cfg), lo abre con el mismo motor sin pantalla desde otra carpeta y vuelve a ejecutar integración e idiomas desde res://. Si falta una traducción regenerada, un preload o un archivo imprescindible, revisar el log de importación. Este paquete de laboratorio incluye pruebas. Antes de distribuir un juego, restringir el contenido a recursos requeridos y comprobar por separado JSON y archivos leídos por ruta. Nunca incluir claves o datos de jugadores.

La prueba local no crea un .exe. Para un candidato, instalar las plantillas exactas de la versión del editor, revisar la configuración de exportación, exportar la build completa y arrancarla en Windows en una cuenta limpia sin el editor. Comparar primera carga, retomar, pausa, cambiar idioma, mando, foco y salida. Ensayar actualización sobre una copia de save antiguo. Ver [matriz de QA](qa.md).

**Integración de Steam**. Mantener un adaptador local con inicio sin servicios. Hay una ficha pública de GodotSteam, pero el README consultado remite a Codeberg. Antes de elegir un binario verificar origen, versión y arquitecturas soportadas. Probar aparte la build lanzada desde el cliente, una instalación sin conexión y un fallo de inicialización. Conservar la partida local incluso si no se pudieron actualizar logros. Probar Cloud antes de anunciarlo. Revisar licencias de cada recurso y acordar con los titulares qué se puede reutilizar desde un repositorio público. No se habilitó ninguna cuenta ni se instaló el SDK.
