# GDScript y escenas · taller inicial

Usar Godot estándar 4.8 en todos los puestos de esta prueba. El editor incorporado alcanza. Si preferís un editor externo, mantené el proyecto abierto en Godot para inspeccionar escenas, errores y ejecución. El archivo de entrada es [project.godot](../lab/terrain/project.godot). Un proyecto Godot puede ser un subdirectorio del repo.

## Primer cambio reproducible

1. Abrí [brush.gd](../lab/terrain/brush.gd). Es RefCounted, se puede instanciar sin escena. Las anotaciones de tipo delimitan los valores de entrada. `PackedVector2Array` agrupa puntos homogéneos.
2. Cambiá en una rama el intervalo de 0,5 a 1. Ejecutá `godot --headless --path lab/terrain -s check.gd`. Para un recorrido de 16,25 ahora esperás 16 muestras. Deberían fallar los tres conteos de 32. Restaurá el valor y repetí antes de implementar otro cambio.
3. Abrí [main.tscn](../lab/terrain/main.tscn) y su script. `preload` carga scripts conocidos. `_ready` arma la cámara cuando el nodo está en el árbol. `_unhandled_input` recibe eventos que la UI no consumió. `_process` consolida vistas una vez por cuadro. Un componente físico usaría `_physics_process` para el paso de física.
4. En la vista remota inspeccioná un MeshInstance3D, el material común y el Label. Cambiá sólo la tonalidad, girá la cámara y confirmá que el volumen de una misma traza no cambie.

### Convenciones de la casa

- Archivos, señales y funciones en snake_case, tipos en PascalCase y constantes en MAYÚSCULAS. Tabulaciones para sangría. Escribir funciones pequeñas con nombres de dominio. Comentar unidades y decisiones difíciles.
- Tipar parámetros y retornos públicos. Usar `:=` si el tipo se deduce de forma inequívoca. El resultado de un Dictionary genérico o una intersección que admite null exige comprobar tipo o ausencia antes de acceder a campos.
- `@export` para ajustes que diseño controla. `@onready` para referencias del árbol ya disponible. Conectar señales una vez, desconectar al devolver objetos a un pool si siguen vivos, evitar rutas frágiles fuera de la escena.
- Separar definiciones y progreso. Un Resource cargado por ruta puede ser compartido por dos herramientas. Editar su potencia durante una partida puede alterar las dos. Guardar niveles en sesión y tratar catálogos como datos de sólo lectura. Probar dos instancias.
- Si un valor representa velocidad por segundo, multiplicar por delta. Si ya es desplazamiento de un evento, volver a multiplicar modifica la distancia con los FPS. Acumular fracciones en el modelo y redondear para mostrar.
- Al pausar, usar `get_tree().paused` y definir el modo de procesamiento del menú. Dejar `Engine.time_scale` positivo para cámara lenta. Si hay efectos temporales, restaurar el anterior al cancelar y probar salida a menú, foco y reanudación. Las señales todavía pueden invocar manejadores en pausa. Bloquear comandos de juego explícitamente.

### Ejemplo de catálogo propuesto

```gdscript
class_name ToolSpec
extends Resource

@export var tool_id: StringName
@export_range(0.5, 16.0, 0.5) var radius: float = 4.0
@export_range(0.01, 2.0, 0.01) var depth_per_sample: float = 0.12
```

Diseño puede crear dos .tres y comparar sin cambiar código. Si el balance vive en JSON para el simulador, definir un único formato autoritativo y un importador probado. Rechazar ids duplicados, números no finitos, claves faltantes y unidades desconocidas. El rango del Inspector ayuda a editar, pero los datos externos necesitan validación propia.

Referencias [gdstyle, gdtype, cache, input, node, time, engine](../evidence/sources.md). El fragmento de catálogo ilustra el contrato. Los scripts ejecutados están bajo [lab/terrain](../lab/terrain/README.md).
