# Gesto, economía y progresión

## Separar habilidad y recompensa

1. Extraer la trayectoria con contacto válido y calcular desplazamiento en el plano XZ de la montaña. Un mouse quieto aporta cero. Al salir del terreno, abrir el menú o perder foco, cancelar trazo y ritmo.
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
