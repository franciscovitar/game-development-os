# Gesto, economía y progresión

## Separar habilidad y recompensa

1. Muestrear el gesto en pantalla normalizada. Proyectar cada muestra válida sobre el plano XZ de la montaña. Usar XZ para localizar el contacto y probar ritmo por separado. Un mouse quieto aporta cero. Al salir del terreno, abrir el menú o perder foco, cancelar trazo y ritmo.
2. Probar el [modelo de ritmo](../lab/terrain/feedback.gd) aparte del desgaste base. Ignora movimientos menores a 2 unidades desde el ancla. Una inversión tiene producto escalar menor a −0,6 entre direcciones normalizadas. Medios ciclos de 0,15 a 0,6 s con variación relativa de hasta 25% suben el factor hasta ×3. El primer giro sólo inicia el reloj. Un descanso lo corta. Son parámetros experimentales, sensibles a zoom, forma de la trayectoria y muestreo.
3. Aplicar potencia al desgaste antes del tope de suelo. Obtener polvo del volumen que efectivamente desapareció. Fracciones se acumulan. Si se muestra un entero, redondear sólo la presentación. Un ayudante recibe el remanente de material, sin duplicar el cobro.
4. En cada zona de meseta predefinida, calcular la dispersión de **todas** sus alturas en X y Z. [spread](../lab/terrain/feedback.gd) calcula la desviación estándar poblacional por Welford. Con alturas 5,3,5,3 da 1. Con cuatro 5 da 0. Un plano inclinado penaliza, que es deseable si buscamos horizontalidad. Si el objetivo fuera pulir una pared, usar residuo respecto del plano local.
5. Mantener fija la máscara mientras se trabaja. Filtrar sólo puntos cercanos al máximo puede excluir pozos y aparentar planicie. Candidato de bono continuo entre ×1 y ×5 según dispersión, con saturación, trabajo mínimo y validación de área restante. Separar el hito único de estrellas. Registrar el id pagado en el guardado. La desviación global puede ocultar un pincho, por lo que el cierre también exige rango máximo y tolerancia de altura.

El laboratorio interactivo aplica potencia fija. [Las 24 comprobaciones](../lab/terrain/feedback_test.gd) cubren reglas aisladas con puntos sintéticos. Para integrar, muestrear la cadencia por tiempo activo de contacto y congelar el factor entre muestras de un mismo evento. Probar trayectorias reales, curvas, movimiento diagonal, ratón de alta tasa y mando. Ofrecer lijado libre desde el comienzo y comparar un control alternativo de baja repetición.

## Experimento FE-009

Desde la raíz, ejecutar `python tools/balance.py`. Cada segundo se remueve una cantidad base de 1 sobre un lote ficticio de 2.000. Cada mejora comprada multiplica extracción por 1,25 hasta 8 niveles. Precio = techo(60 × 1,8^nivel). Se compra tan pronto alcanza el polvo, a lo sumo una vez por segundo. El ayudante opcional aporta desde nivel 2. Sin ingresos offline. El volumen es ilustrativo y no fue calibrado con la montaña.

| Escenario ejecutado | Primera compra (s) | Final (s) | Mejoras |
|---|---:|---:|---:|
| Sin comprar | — | 2000 | 0 |
| Base | 60 | 925 | 5 |
| Actividad a la mitad | 120 | 1848 | 5 |
| Ritmo ×3 constante | 20 | 309 | 5 |
| Planicie ×5 constante | 12 | 539 | 8 |
| Ambos constantes | 4 | 181 | 8 |
| Precios con razón 2,2 | 60 | 1039 | 4 |
| Ayuda +1 u³/s desde nivel 2 | 60 | 687 | 5 |

**Lectura**. La máxima combinación multiplica el ingreso inicial por 15, pero sólo multiplica por 3 el desgaste antes de compras. Al comprar antes, la ventaja se realimenta. Subir todos los precios castigaría también al principiante. Comparar primero una bonificación de planicie pagada una vez por zona, una curva con rendimientos decrecientes y la versión sin cambios.

**Qué falta para que sirva como predicción**. Medir segundos activos, volumen por segundo, tiempo real con bono, compras elegidas y tiempo de lectura. Conservar juntos ritmo y planicie de la misma persona, porque pueden competir. Reproducir cada sesión con ambas tarifas. Mostrar diferencias individuales y cuántos quedan sin comprar. Una mediana de cinco personas no permite proyectar ventas. La taxonomía de juegos idle [idle:1](../evidence/sources.md) ayuda a pensar cuánto trabajo delegar, sin fijar la duración óptima.

## Segunda prueba · ¿qué pasa si los bonos coinciden?

Ejecutar `python tools/sensitivity.py`. El primer experimento comparaba extremos. Esta vez se conservan cinco segundos de ritmo ×3 y cinco de planicie ×5 en cada ciclo de 20. Se superponen durante 0, 2 o 5 segundos. Cada combinación se inicia en las 20 posiciones posibles del ciclo. Son 240 escenarios deterministas de cuatro políticas, sin participantes. Medianas en segundos. Cada par indica primera compra / fin del lote.

| Regla de ingreso | Sin coincidencia | 2 s juntos | 5 s juntos |
|---|---:|---:|---:|
| Producto r × f | 24,5 / 523,5 | 16,5 / 483 | 12,5 / 429,5 |
| Tomar el mayor | 24,5 / 523,5 | 27,5 / 539 | 30,5 / 567,5 |
| Producto con tope 5 | 24,5 / 523,5 | 27,5 / 539 | 30,5 / 567,5 |
| Sumar extras r + f − 1 | 24,5 / 523,5 | 26 / 524,5 | 26,5 / 524,5 |

**Mecanismo**. Sin compras ni agotamiento, a tasa base 1 se obtienen 50 unidades monetarias por ciclo si nunca se solapan. Al juntar un segundo de cada bono, el producto entrega 15 más 1 durante el segundo liberado, frente a 3 más 5 por separado. Cada segundo superpuesto añade 8. Con tope 5 se reciben 5 más 1, perdiendo 2. Sumar sólo los extras entrega 7 más 1 y conserva el ingreso. Los instantes de compra y el truncado final todavía alteran el tiempo. Mantener el desgaste físico multiplicado por r y ajustar sólo la moneda por unidad efectivamente retirada. Ver [implementación](../tools/balance.py).

**Contraejemplo**. El máximo y el tope coinciden en la tabla porque sólo se usan extremos. Con r=2 y f=2, el máximo da 2 y el producto acotado da 4. Por eso también hay pruebas intermedias. El diseño de la secuencia cambia el orden de los pulsos. Rotar el inicio no cubre todas las secuencias posibles ni separa todo efecto de orden. Tampoco se modela tiempo de decisión, fatiga o material variable.

**Decisión**. Ensayar la suma si queremos que acertar ambas cosas a la vez no domine la economía. Conservar el producto si sincronizarse es precisamente el desafío y la recompensa se reconoce. No aplicar el tope por defecto si premia separar los aciertos. Validar con trazas por persona y repetir la comparación con las mismas acciones. La [corrección del gesto](../evidence/input-performance.md) obliga a recalibrar la relación entre volumen y polvo. Los segundos de esta tabla no predicen minutos de demo.
