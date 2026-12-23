# FE-012 · ensayo en la máquina del equipo

Usá una copia del repo con Godot 4.8 estable. Primero ejecutá `python tools/verify.py` desde la raíz. En Windows, si el ejecutable se llama de otra forma, reemplazá godot por la ruta del binario de consola. La variable GODOT la usan los scripts Python. Para comprobar que el guion está sano en cualquier entorno, el verificador ya corre ambas variantes sintéticas.

## Sin instalar otro profiler

Desde terminal, en una PC con ventana gráfica, ejecutá las dos variantes por separado. Conservá el foco en el juego. No muevas la cámara, el mouse ni el tamaño de ventana durante la prueba.

```sh
godot --path lab/terrain -s frame_trial.gd -- --idle
godot --path lab/terrain -s frame_trial.gd
```

El [guion](../lab/terrain/frame_trial.gd) comienza una escena nueva en cada arranque. Usa 30 segundos de calentamiento y 60 de captura. La segunda variante simula una pasada periódica sobre la zona alta del terreno. El tiempo transcurrido determina la posición. El número de eventos puede cambiar con la máquina y la carga. Mirá la línea FRAME_TRIAL en la consola. El modo sin ventana es rechazado con estado 2. La opción de autoprueba sólo comprueba guion y cálculos y omite cifras de rendimiento.

Repetí tres veces cada variante alternando orden (quieto, gesto, gesto, quieto, quieto, gesto). Compará la misma resolución, mismo nivel de energía y misma sincronización. Registrá CPU, GPU, controlador, fuente de energía y SHA sin identificadores de equipo. Si hay una actualización, interrupción, cambio de foco o movimiento ajeno, marcá la repetición inválida. El guion interrumpe en cambios observados de foco o tamaño.

| Campo | Interpretación |
|---|---|
| fps_mean | Cuadros sobre tiempo acumulado |
| p50_ms, p95_ms, p99_ms, max_ms | Intervalos medidos entre señales process_frame con reloj monotónico, percentiles por rango superior |
| over_budget_pct | Fracción porcentual estrictamente mayor que 1/60 s. Con VSync puede oscilar en torno al umbral por redondeo y temporización |
| volume | Control de que hubo trabajo efectivo sólo con movimiento |
| renderer, resolution, vsync, engine | Contexto técnico a conservar para comparar |

No usar el porcentaje de excesos solo como semáforo. Revisar tirones largos y variabilidad entre repeticiones. Separar un cuello de CPU de resolución, sombras y partículas variando una sola cosa. Si la máquina mínima no alcanza el objetivo, reducir primero lo que la traza señale. Conservar la captura original fuera de Git y publicar sólo cifras agregadas pertinentes.

**Alcance real**. Esta prueba usa el motor local en modo proyecto. Falta repetir el recorrido en una build exportada, con la carga del contenido final. No mide latencia de extremo a extremo, ni tiempo exclusivo de GPU, ni certifica compatibilidad con Deck. [Fuentes T1–T4](../evidence/references-2.md).
