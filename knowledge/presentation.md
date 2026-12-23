# Dirección visual, interacción y sonido

## FE-004 a FE-006 · primera entrega

El objetivo es distinguir qué se puede lijar, dónde pega la lima y qué cambió. Hacé primero dos muestras en escala de grises a tamaño de juego. Si la nieve sólo se distingue por ser blanca, agregá forma de viruta y patrón. Si el hielo se pierde al apagar reflejos, probá grietas y una respuesta sonora distinta.

**Paleta candidata 16 × 16**. Reservar filas para niveles de luz de un mismo material y columnas para familia. Registrar el índice por material. Muestrear el centro de cada texel, con filtrado nearest para una paleta de celdas. Revisar sangrado a distancia y la importación de color. Mantener una muestra neutra para comparar con el modelo de iluminación. No hay paleta definitiva aprobada.

### Maqueta funcional del HUD

```text
[altura + tendencia]                   [polvo] [estrellas]
                  zona libre para la cima
                   ○ huella del contacto
[ritmo / temperatura]   [planicie]     [herramienta] [pausa]
```

Al empezar, ocultar lo aún bloqueado si distrae. Al comprar, enseñar diferencia de huella y precio. Si hay saldo insuficiente, explicar cuánto falta. Usar icono, forma y texto además del color. Probar con texto español largo y números grandes, pantalla chica, foco visible y captura sin HUD. Los mensajes de humor pueden esperar a que termine el gesto.

### Blender → Godot

1. Trabajar con fuente editable en el espacio de arte autorizado. Acordar una unidad de escala, eje vertical, extremo que toca la roca y orientación hacia delante. Exportar un cubo patrón junto al primer prop en una prueba. Registrar dimensiones antes y después.
2. Aplicar rotación y escala previstas en la copia de exportación y revisar normales, UV, material y nombre. Exportar sólo la selección a GLB. La importación directa de .blend depende de Blender instalado y su versión. El GLB reduce esa dependencia entre puestos.
3. Importar en una escena contenedora del juego. Mantener offsets, colisión o script en el contenedor para sobrevivir reimportaciones. Probar contra bloque plano, cresta y borde con cámara girada. Hacer una segunda exportación con una modificación visible y comprobar que no rompe referencias.
4. Archivar licencia y autoría en la [ficha](../templates/asset.md). Para archivos binarios grandes y cambiantes evaluar LFS antes de subirlos. Un archivo GLB comprimido puede contener texturas sujetas a restricciones propias.

**Prueba automatizada**. [glb_test.gd](../lab/terrain/glb_test.gd) construye una lima de dos sólidos, exporta un GLB temporal, lo importa y revisa material, desplazamiento, escala y pivote. La hoja ocupa X de 0 a 4, su base toca Y=0 y el mango se centra en X=4,75. El script borra la copia temporal. Esta prueba entre dos operaciones de Godot deja abierta la validación del artista desde Blender.

### Materiales y VFX

El laboratorio usa colores por cara y luz calculada en CPU para aislar la malla. Como siguiente variante, separar bandas de altura de la orientación. En un shader espacial, llevar posición local o mundial coherente a fragmento. NORMAL del fragmento se expresa normalmente en vista. Si se compara con el eje vertical del mundo sin convertirla, puede cambiar la nieve al rotar la cámara. Probar con cámara que gira y terreno quieto.

En triplanar, obtener tres proyecciones YZ, XZ y XY. Calcular pesos a partir del valor absoluto de la normal en el mismo espacio, elevar a un exponente y dividir por su suma protegida contra cero. Mezclar texturas con esos pesos. Para un diorama facetado, comparar con color de vértice y un solo ruido. Tres lecturas por mapa y por capa pueden costar más que su aporte visual. Una textura normal necesita reorientar cada muestra antes de combinar. Empezar sin ella.

Separar virutas cercanas, polvo y destello de hito. Emitir sólo si hay volumen efectivo. Tope de partículas, duración corta, reducción de movimiento, opción sin destellos y control de sacudida. Para muchos objetos iguales comparar MultiMesh con instancias simples. Su descarte espacial agrupado puede desperdiciar trabajo si están muy dispersos.

### Sonido y accesibilidad

Usar buses independientes para música, fricción, impactos y UI. Mantener un loop de fricción que cruza suavemente entre materiales. Modular volumen con trabajo efectivo por segundo y un rango pequeño de tono con velocidad, limitando picos. Al perder contacto hacer un fundido corto. Reservar voces limitadas para eventos puntuales. Reproducir durante cinco minutos con auriculares y parlantes y preguntar por fatiga. Probar sin sonido que se entienda el estado.

En producción mapear acciones en InputMap. Mando con cursor virtual, zona muerta y sensibilidad regulable. Para teclado ofrecer desplazamiento sostenido. Permitir alternar o mantener, remapear, pausar y jugar sin exigir cadencia rápida. Probar navegación de tienda sin mouse y desconectar mando en plena compra.

Fuentes [blender, sh:1, gpu, audio, joy, a11y:1, deck](../evidence/sources.md).
