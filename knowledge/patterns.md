# Principios y patrones con criterio de salida

Para revisar una función, anotá qué decisión toma, qué información necesita, quién debería conocerla y qué cambia si el diseño pivota. Esta revisión de responsabilidades sirve más que exigir una clase por cada verbo.

| Problema en Flat Everest | Principio o patrón útil | Alternativa simple y límite |
|---|---|---|
| El HUD estima precios y diverge del cobro | Experto en información y responsabilidad única. Economy cotiza y vuelve a validar | Una función pura si existe una sola fórmula. Verificar que saldo insuficiente no modifique nada |
| La mano y el ayudante duplican deformación | Controlador y alta cohesión. Ambos entregan un trazo al campo | Compartir la operación, conservar políticas distintas de autor y recompensa |
| Cinco limas sólo cambian números | Composición por Resource y configuración | Evitar cinco subclases. Agregar Strategy cuando cambie la operación, por ejemplo pulir contra un plano objetivo |
| Una herramienta nueva rompe la anterior | Sustitución. Toda estrategia devuelve delta real y respeta suelo | Si una añade material, declarar otro contrato. Rompe la monotonía de altura y guardados |
| Audio, partículas y HUD se actualizan juntos | Observer por señales una vez confirmado el estado | Llamada directa para obtener respuesta síncrona. Evitar que el orden de listeners determine el pago |
| El menú pausa el juego al mismo tiempo que hay un golpe | State con transiciones permitidas y estado previo | Un enum y match hasta que cada estado tenga entrada, salida y lógica propia |
| Se quiere reproducir una sesión | Command con parámetros serializables, tiempo e id | Guardar trazas cortas para depurar. Grabar todo indefinidamente eleva costo y privacidad |
| El SDK de plataforma no está disponible en pruebas | Inversión de dependencias y Adapter. Inyectar servicio local desde la raíz | Ninguna referencia a Steam en el cálculo de polvo. Validar desconexión |
| Hay que escoger la siguiente cima | Iterar el array primero. Separar política de búsqueda del movimiento | Cachear máximos por bloque cuando el profiler lo justifique. Invalidar al modificar un borde |
| Las virutas cortan el frame | Pool limitado o partículas. Reiniciar reproducción, posición y vida al reutilizar | Medir instancias directas primero. Un pool sobredimensionado reserva memoria y complica el estado |
| Se pierde estado al cambiar escena | Dueño persistente con ciclo de vida explícito | Evitar Singleton para cada objeto. Probar dos sesiones independientes |

## Un caso de diseño paso a paso

Mala dependencia. El botón lee un nodo por ruta absoluta, resta 60 y emite partículas. El teclado repite lo mismo. Cuando el costo sube a 108, el botón conserva 60.

Cambio mínimo. Un único comando de compra recibe el id. Busca una definición válida, calcula precio con el nivel actual, comprueba saldo, aplica débito y aumento juntos y devuelve un resultado. Tanto el botón como el teclado mandan ese comando. La vista se redibuja con el saldo confirmado. Si se repite el id de una solicitud ya procesada, devolver el resultado almacenado mientras sea necesario proteger el reintento.

Prueba. Con 60 de saldo y dos solicitudes simultáneas para el mismo primer nivel sólo debe quedar un nivel y saldo cero. Con catálogo desconocido se conserva todo. Si existen botones distintos de compra, restringí el contrato público a cotizar, comprar y consultar. La vista no necesita acceso de escritura al inventario.

## Cuándo abstenerse

Para este diorama de una sola escena de juego no se observó necesidad de ECS, contenedor de inyección, microservicios, bus distribuido ni base de datos remota. Si cambia la escala, registrar el cuello medido, la alternativa más chica y la forma de volver atrás. [Plantilla](../templates/decision.md) · [Ejemplos abiertos](../evidence/ecosystem.md).
