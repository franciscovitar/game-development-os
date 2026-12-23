# Terreno editable y contacto 3D

## Una topología, tres usos

El [campo](../lab/terrain/field.gd) define 128 × 128 **celdas**, por lo tanto 129 × 129 **alturas** compartidas. Una cuadrícula de 128 muestras sólo tiene 127 intervalos. Elegimos preservar los 4 × 4 bloques de 32 celdas. Son 16.641 float32, 66.564 bytes de alturas sin contenedores, 32.768 triángulos y 98.304 posiciones si se duplican vértices por cara. Con float32 XYZ, sólo esas posiciones suman aproximadamente 1,125 MiB. Colores, buffers del motor y GPU van aparte.

```text
A(i)   ─── B(i+1)       +X →
  │      ╱ │
  │    ╱   │            +Z ↓
C(i+129) ─ D(i+130)
```

Para una celda con coordenadas fraccionarias u,v, usar ABC si u+v ≤ 1 y BDC en la otra mitad. La altura en ABC es A(1−u−v)+Bu+Cv. En BDC es D(u+v−1)+B(1−v)+C(1−u). Con A=B=C=0 y D=1, el centro de la diagonal tiene altura 0. Una interpolación bilineal daría 0,25 y dejaría la herramienta flotando. En el extremo 128 se usa la última celda con fracción 1. Fuera del área se devuelve ausencia.

## Lijar y medir

Para una muestra, dentro del disco restar profundidad × (1−distancia²/radio²) y saturar en cero. Usar la diferencia observada tras escribir el float. Una celda unitaria contiene dos triángulos de área 1/2. La integral lineal de un triángulo es área por altura media de sus vértices. Por celda, A y D pesan 1/6, B y C pesan 2/6. Sumar sólo celdas incidentes al vértice modificado. Si duplicás la distancia física entre muestras en ambos ejes, el área se cuadruplica.

Un vértice interior puede tocar cuatro celdas. Para cada una añadir a un conjunto el bloque que la contiene. En (64,64) se modifican los cuatro vecinos. La geometría lee siempre el campo compartido. Si se usan normales suaves por diferencias finitas, ampliar la invalidación un vértice en torno al cambio. Un radio grande o varios ayudantes pueden ensuciar más de cuatro bloques por cuadro.

## Apuntar

- Proyectar el mouse con Camera3D. En el laboratorio los nodos del terreno tienen transformación identidad. Si se mueve la montaña, pasar origen y dirección a coordenadas locales con la inversa de la transformación y aplicar sólo la base a la dirección. Al comparar con objetos del mundo, medir distancia en un mismo espacio.
- La versión de referencia avanza 0,25 unidades y refina 14 veces tras ver un cruce. Puede atravesar una cresta completa entre muestras. Más refinamiento posterior no recupera un cruce omitido.
- La versión elegida limita el rayo al volumen del terreno, camina por las fronteras de las celdas XZ en orden (DDA) y prueba los dos triángulos de cada una. Si ambos dan contacto, el más alto está primero porque sólo admitimos rayos descendentes. Los ejes paralelos se tratan con paso infinito. Ver [comparación](../evidence/bench.md).
- La cámara debe permanecer por encima del relieve. Se descartan rayos casi horizontales. Si el juego admite cámara libre, terreno más alto que PEAK, obstáculos o escalas no uniformes, ampliar las pruebas antes de reutilizarlo.
- Para apoyar una lima, obtener la normal del triángulo tocado y orientar su eje largo con la proyección del movimiento sobre el plano tangente. Si esa proyección se anula, conservar la orientación previa. Suavizar el modelo visual sin retrasar el punto de contacto real. Esto todavía es trabajo de integración.
- HeightMapShape3D facilita contactos físicos si llegan personajes. Agrega otra representación que hay que sincronizar. Una malla desplazada sólo en GPU puede verse bien y dejar desactualizados cursor, volumen, guardado y ayudantes. Resolver qué copia es autoritativa antes de optar por ella.

## Entrada y costos

El [muestreador](../lab/terrain/brush.gd) conserva la distancia residual en pantalla normalizada a 180 unidades de alto. Una muestra cada 0,5 equivale a 2 píxeles con altura 720. Saltos mayores a 32 unidades normalizadas reinician el trazo. El primer punto sólo fija el origen. El motor puede agrupar movimientos por cuadro y emitir eventos sin movimiento. Ignorar los de desplazamiento cero y proyectar cada muestra por separado antes de modificar el campo. El método previo medía después de proyectar y permitía que la propia deformación generase más desgaste. Ver [ensayo y costos](../evidence/input-performance.md).

Registrar tiempos separados de apuntado, modificación, armado de buffers, envío a malla y frame. Agrupar cambios antes de dibujar. Si los ayudantes dominan, evaluar menos búsquedas por segundo y máximos por bloque. Si domina el envío, comparar regiones parciales con el costo de recalcular normales y límites. Postergar C++ hasta aislar el cuello y demostrar paridad con los tests.

Fuentes [mesh, mesh:1, geo, dda, height, input, prof](../evidence/sources.md).
