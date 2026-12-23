# G1 · comprobar si lijar se siente bien

El [protocolo base](playtest.md) conserva la sesión sin tienda. Usá esta comparación aparte para que haber probado dos variantes no condicione la primera impresión. [Evidencia H1–H10 y A1–A4](../evidence/references-2.md).

## Preparar una comparación justa

Después de importar el proyecto, desde la raíz y con una salida de sonido real:

```sh
godot --path lab/terrain -s feel_trial.gd -- fixed
godot --path lab/terrain -s feel_trial.gd -- adaptive
```

Cerrá la ventana antes del segundo comando. El arranque normal sigue siendo silencioso. [El generador](../lab/terrain/friction.gd) prepara una onda de ruido filtrado con semilla fija, mono, PCM 16 bits y 22.050 Hz. Se sintetiza una vez para evitar generar audio en cada frame. En los dos modos la fricción aparece sólo con volumen removido, con ataque y caída progresivos. La diferencia experimental es el tono. En fixed se mantiene constante. En adaptive varía entre 0,82 y 1,18 según la tasa suavizada de extracción. Se conserva ganancia, aunque la sonoridad percibida puede cambiar. El silencio al perder foco, la salida y la señal se verificaron sin escucha humana.

1. Ajustar un volumen cómodo al inicio. Misma computadora, mouse, auriculares y posición de cámara. Etiquetar A y B sin contar cuál se espera que funcione mejor.
2. Alternar AB y BA entre participantes. En cada versión empezar con relieve nuevo, barrer la cima, recuperar una zona aplanada y soltar. Probar primero 60–90 segundos por variante, con descanso y permiso para detenerse.
3. Observar si perciben cuándo se sale la herramienta, si compensan moviéndose más rápido y si el sonido persiste sin contacto. Preguntar “¿En qué momento sentiste que raspaba más?” antes de pedir preferencia. Registrar errores, molestia, control y motivo. Un sonido agradable que oculta errores necesita otro ajuste.
4. Si hay preferencia consistente sin más esfuerzo ni errores, repetir en una sesión larga. Si los comentarios apuntan a cansancio o repetición, comparar la mejor variante contra silencio y contra una grabación propia antes de contratar una biblioteca de audio. Para evaluar material, fijar el tono y variar únicamente el timbre.

**Qué se probó y qué falta**. [El test](../lab/terrain/sound_test.gd) controla 18 propiedades de señal y estado. Dos arranques sintéticos comprueban el ciclo de escena. Ninguno mide la latencia audible del dispositivo, el agrado ni la fatiga. El modelo toma polvo removido por segundo, así que un multiplicador de herramienta también cambiaría el tono. Si eso da señales falsas de velocidad, separar recorrido de la mano y resistencia del material antes de acoplar economía.

## Evitar dos conclusiones tentadoras

**Más efecto siempre ayuda.** Los experimentos H2 y H3 encontraron interacción entre sonido y rugosidad en superficies físicas, con resultados que dependen del estímulo y del momento. Acá media un mouse y falta el tacto de la lija. Una respuesta inmediata puede ayudar a distinguir estados, pero no hay evidencia local de que deba ser más fuerte. Para quien no usa sonido, mantener una marca visual igualmente informativa.

**Más minutos siempre implican más interés.** La encuesta H5 de 1.972 jugadores de un título móvil separa formas de participación como volver a consultar y socializar. H6 comparó juegos y plataformas sin diferencias estadísticamente significativas en algunos resultados. No prueba que automatizar este juego mantenga su atractivo. Separar segundos activos, espera elegida, retorno y razón de cierre. Cuando termina la ventana de observación con alguien todavía jugando, marcar “seguía jugando” y no registrarlo como abandono en ese instante. H8 inspira este tratamiento. Cinco sesiones sirven para encontrar problemas y no para ajustar un modelo de supervivencia.

## Alternativa de menor esfuerzo y hallazgo educativo

F permite jugar sin sostener el botón. Todavía exige movimiento repetitivo. Probar con otra persona una alternativa de barrido continuo activado por tecla o mando con dirección controlable. Comparar cuánto remueve por minuto, precisión y esfuerzo. Un modo alternativo que rinde sistemáticamente menos puede convertir la accesibilidad en una penalización. La alternativa de barrido sigue pendiente de implementación.

Si se conserva el concepto de aprender al descubrir, preparar una sola curiosidad verificada, opcional y breve sobre un hallazgo. Comparar dos sesiones con el mismo premio, una con ficha y otra sin ficha, alternando el contenido entre personas para reducir el efecto del tema. Preguntar al día siguiente qué recuerdan sin nombrar el objeto. Registrar si se leyó, si interrumpió el gesto y si el recuerdo era previo. H4 encontró una asociación entre uso del códice y conocimiento posterior en un juego histórico. El sonido no elevó por sí solo el aprendizaje ni las consultas. Quien abre una ficha puede tener interés previo. Evitar prometer una mejora educativa por esa correlación.
