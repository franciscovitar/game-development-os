# Laboratorio de relieve · Godot 4.8

Importá este directorio en el gestor de proyectos de Godot estándar, elegí la escena principal y pulsá F5. No hay addons ni descargas de recursos. Al abrir desde terminal, ejecutá `godot --path lab/terrain` desde la raíz del repositorio.

| Acción | Efecto |
|---|---|
| Arrastrar con botón izquierdo | Desgastar la superficie. El primer punto sólo fija el origen |
| F | Alternar entre mantener y lijado libre con movimiento |
| Q / E | Girar la cámara por pasos |
| Rueda | Acercar o alejar |
| R | Reiniciar la escena y descartar el relieve actual |

Los tonos representan altura y orientación local. La cifra del HUD es volumen geométrico acumulado en unidades cúbicas. Podés bajar un sector sin bajar la cumbre si queda otra punta. La escena es temporal. [Snapshot](snapshot.gd) se ejercita por separado y no guarda la sesión del jugador.

### Reproducir sin pantalla desde la raíz

```sh
godot --headless --path lab/terrain --import
godot --headless --path lab/terrain -s check.gd
godot --headless --path lab/terrain -s rays.gd
godot --headless --path lab/terrain -s integration.gd
godot --headless --path lab/terrain -s storage_test.gd
godot --headless --path lab/terrain -s feedback_test.gd
godot --headless --path lab/terrain -s glb_test.gd
godot --headless --path lab/terrain -s bench.gd
```

[Pruebas del modelo](check.gd) · [Rayos contra referencia](rays.gd) · [Escena](integration.gd) · [Archivos temporales](storage_test.gd) · [Resultados y límites](../../evidence/bench.md)

**Ejercicio para I3.** En una rama cambiá el radio de 4 a 8 en [main.gd](main.gd). Con profundidad fija, compará volumen por metro sobre terreno uniforme y bloques tocados cerca de una esquina. ¿Qué pasa si querés una brocha más ancha sin aumentar el ingreso? Ensayá reducir profundidad según la razón de áreas y medí el error por discretización. Descartá el cambio si arruina el control fino.

**Fuera del ejemplo** quedan la economía real, los sonidos, la cámara suave, el menú, el mando, el tratamiento artístico y la exportación comercial. No uses la sesión sin pantalla como aprobación visual.
