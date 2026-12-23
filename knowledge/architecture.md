# Arquitectura para cuatro personas

**Regla operativa**. El terreno sabe cuánto material salió. La economía sabe cuánto vale. La UI muestra lo ocurrido. El audio puede apagarse sin alterar ninguno de los otros tres.

```mermaid
flowchart LR
  A[Mouse o mando] --> B[Control de contacto]
  B --> C[Coordinador de sesión]
  H[Ayudante] --> C
  C --> D[Campo de alturas]
  D -->|Volumen y bloques afectados| C
  C --> E[Economía e hitos]
  C -->|Estado confirmado| F[HUD y audio]
  C -->|Bloques únicos| G[Vista de terreno]
  C -->|Copia consistente| S[Guardado local]
```

## Contratos para FE-002

| Productor → receptor | Entrada y salida | Invariante verificable |
|---|---|---|
| Cámara → campo | Origen y dirección locales → punto local o null | Primer triángulo tocado. Una muestra sin contacto no modifica el campo |
| Brocha → cámara → campo | Muestrear en pantalla normalizada y convertir cada acierto a XZ. Radio y profundidad positivos en unidades locales | Sin desplazamiento no hay desgaste. No unir con una línea dos superficies separadas en profundidad |
| Campo → sesión | [sand](../lab/terrain/field.gd) devuelve `removed` en u³ y `dirty` como conjunto de índices de bloque | Sin remoción no se cobra. La suma coincide con la diferencia de volumen |
| Sesión → economía propuesta | id de acción, autor, volumen efectivo y modificadores capturados al empezar | Una liquidación por id. Un ayudante no hereda el ritmo de la mano |
| Sesión → vista propuesta | `balance_changed(dust)`, `finding_revealed(id)`, lista de bloques | El consumidor puede faltar o reaparecer, consulta el estado inicial al entrar |
| Sesión → archivo propuesto | Generación, versión y copia completa tras cerrar el paso | Nunca combinar terreno anterior con cartera posterior |

En el [laboratorio](../lab/terrain/main.gd), el nodo raíz coordina, construye geometría y muestra el contador. Es un atajo explícito para aprender. Separá TerrainView al introducir shaders y HUD al incorporar tienda. Dejá el modelo ejecutable sin cargar un viewport. Acordá identificadores en inglés y mensajes localizables antes de crear contenido en serie.

## Orden de un paso del juego

1. Traducir eventos a intenciones. Si un menú consume el gesto, cancelar la brocha. Girar o perder foco también rompe continuidad.
2. Procesar acciones en un orden estable, por ejemplo mano y después ayudantes por id. Cada una ve lo que queda de material. Mientras el modelo cambia, ningún receptor de una señal debería poder iniciar una compra anidada.
3. Liquidar cada delta una vez. Si hay compra comprobar saldo y límite de nivel, debitar y aplicar como una sola operación. Ante fallo, devolver un motivo y conservar el estado.
4. Evaluar hallazgos por cruce de umbral y nivel final después de todas las modificaciones. Publicar cambios. Reunir bloques sucios y reconstruir cada uno como máximo una vez por frame.
5. Sacar copia consistente si toca guardar. En equipos lentos medir cuánto tarda. Si se mueve la escritura a otro hilo, pasar datos independientes y dejar nodos y vistas en el hilo principal.

## Qué hacer con los autoloads del diseño

Un autoload persiste entre escenas. Eso ayuda con audio o preferencias y también puede filtrar datos de una partida a la próxima. Propuesta para evaluar con el equipo, basada en [organización de escenas y autoloads](../evidence/sources.md) (node, ut).

| Componente previsto | Empezar por | Cuándo ampliarlo |
|---|---|---|
| GameState | Session recién creada por partida | Si atraviesa escenas, el dueño pasa a ser la raíz persistente. Probar reinicio dos veces |
| EventBus | Señales tipadas entre componentes conectados por su padre | Eventos de ciclo global que cruzan escenas. Documentar emisor, orden, payload y baja de listeners |
| SaveManager | Adaptador con directorio inyectado | Persistencia entre escenas o perfiles. Un solo escritor por perfil |
| AudioManager | Reproductor por gesto y pool limitado de impactos | Música continua entre pantallas o mezcla compartida |
| TimeManager | Pausa del árbol y reloj activo de sesión | Cámara lenta y golpes superpuestos requieren prioridad y restauración |
| TelemetryManager | Ningún envío. Planilla manual de prueba | Opt-in, datos mínimos, destino y borrado definidos por separado |
| Steam | Interfaz con implementación local vacía | Integrar en una rama cuando haya AppID, export y necesidad comprobable |

Usar una escena raíz ligera que instancia terreno, herramientas, HUD, audio y ayudantes. I1 edita escenas visuales separadas. I2 edita catálogos y reglas. I3 mantiene integración, unidades y formato. I4 mantiene fixtures y exportación. Cambiar conjuntamente una interfaz y sus consumidores en un PR pequeño.

**Prueba de arquitectura**. Sustituí audio por silencio y asegurate de conservar saldo. Cambiá mouse por una lista de puntos y verificá el mismo relieve. Cargá una partida nueva y comprobá que no queden señales duplicadas. Si cualquiera exige abrir toda la aplicación, revisá esa dependencia primero.
