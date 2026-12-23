# QA · comprobar antes de integrar

## Reproducción mínima

En una copia limpia, desde la raíz, ejecutar `python tools/verify.py` o `python3 tools/verify.py`. Si no está en PATH, indicar el ejecutable con `GODOT`. En PowerShell, por ejemplo, `$env:GODOT = 'C:\Godot\Godot_console.exe'`, ajustando al nombre local. Usar Godot estándar 4.8 estable y Python 3.10 o posterior. Conservar la salida y el SHA. La primera importación genera .godot local.

El verificador controla destinos Markdown locales, simula balance, importa, arranca tres cuadros, ejecuta diez baterías de Godot, pruebas de arranque y un PCK aislado y exige marcadores de éxito además del código de salida. Para una nueva prueba actualizar conteos intencionalmente. No mide calidad visual ni audita enlaces externos. Si se incorpora CI, usar un runner desechable sin secretos, permisos de lectura, versiones verificadas y acciones externas fijadas a SHA completo. Ejecutar el mismo comando. Revisar el código de contribuciones externas antes de ejecutarlo en equipos privados. Exportar y desplegar por separado, con credenciales fuera de Git.

Usar el [ensayo de cuadro](device.md) para rendimiento, [el de contenido](delivery.md) para GLB, idiomas y paquete, y [la comparación de audio](feel.md) para sensación.

## Matriz manual

| Escenario | Cómo provocarlo | Resultado esperado |
|---|---|---|
| Borde | Raspar esquina de cuatro bloques y girar con Q/E | Sin grietas, huecos ni doble pago |
| Entrada | Mantener quieto, salir de ventana, volver y mover, alternar F | No unir segmentos a través del vacío |
| Menú de producción | Arrastrar sobre UI, pausar, desconectar mando, recuperar foco | Sin compra ni desgaste involuntario. Foco recuperable |
| Repetición | Jugar 15 minutos con y sin sonido, DPI bajo y alto | Anotar fatiga, ruido repetido, cursor oculto |
| Accesibilidad | 1280 × 800, 1920 × 1080, texto largo, sin color ni sonido | Se detectan herramienta, precio, acción y progreso |
| Persistencia | Truncar copia desechable, cambiar versión, negar escritura | Recuperación o aviso. Conservar original |
| Reinicio | Cambiar de sesión dos veces y volver a cargar | Sin eventos duplicados ni progreso heredado por error |
| Arte | Reimportar GLB y comparar pivote en vista lateral | La punta sigue en contacto. No cambia escala |
| Export | Arrancar fuera del editor con perfil limpio y sin conexión | No depender de rutas locales, SDK opcional ni herramientas instaladas |

## Rendimiento y release

Elegir una PC mínima real y otra habitual. Probar Deck físico si se anuncia compatibilidad. Guardar versión, renderer, drivers, resolución, VSync, energía y SHA. Para cada condición calentar 30 s, repetir tres veces una traza de 60 s y guardar tiempos individuales. Separar cámara quieta, trazo central, esquina de cuatro bloques y ayudantes con efectos. Medir mediana, P95, P99, máximo, memoria y porcentaje por encima de 16,67 ms. La media de FPS puede ocultar tirones. Usar profiler para localizar funciones y confirmar en exportación sin instrumentación.

Si bajar resolución resuelve el pico, investigar GPU y sobrepintado. Si persiste, desactivar reconstrucción visual con el mismo modelo, luego aislar colores, física, ayudantes y audio. Si el problema sólo aparece al entrar en una capa, comparar primera carga y repetición. Registrar el resultado negativo antes de cambiar arquitectura.

**Bloqueantes**. Pérdida de progreso, bloqueo reproducible, contenido no autorizado o un control esencial inaccesible requieren corrección o recorte. Para candidato conservar build identificada, versión de plantillas de export coincidente, prueba en segunda PC, migración de una copia y ruta de vuelta. Restaurar binario viejo con partida nueva puede destruir datos. Probar downgrade en copia o bloquear escritura.

Referencias [tests, ci, prof, perf, deck](../evidence/sources.md) · [ficha de error](../templates/bug.md).
