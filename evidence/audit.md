# Auditoría inicial · 23/12/2026

Estado histórico. Consultar [segunda auditoría](review-2.md) para el alcance vigente.

Alcance de esta revisión. Convertir un diseño 3D y un plan de cuatro roles en decisiones aplicables, reducir riesgos del primer prototipo y dejar un método reproducible. La referencia de producto es el diseño técnico v1.1 y el plan de desarrollo v1.0. Esta síntesis se puede usar independientemente. No contiene los originales.

**Criterio**. Cubierto indica respuesta reproducida para el alcance indicado. Parcial significa evidencia indirecta o verificación de sólo una parte. Abierto requiere una prueba o decisión real. Las claves se resuelven en [fuentes](sources.md). Los resultados del laboratorio pueden invalidarse al cambiar escala, diagonal, versión o renderer.

| Pregunta | Cobertura y evidencia | Vacío más importante y responsable |
|---|---|---|
| ¿Encajan los bordes y el volumen? | Cubierto para la grilla actual. [Modelo](../lab/terrain/check.gd), mesh | I3 repetir si cambia escala, suavizado o formato |
| ¿El mouse acierta en los surcos? | Cubierto para 100 rayos sintéticos. [Contraste](bench.md), geo, dda | I3 observar cursor real, pivote, silueta y oclusión |
| ¿Hay 60 FPS? | Parcial. Tres procesos sólo para posiciones, prof, perf | I3 + I4 medir frame completo en PC acordada. Prioridad G0 |
| ¿Se puede integrar arte? | Parcial. [GLB](../lab/terrain/glb_test.gd), gltf, blender, forum2 | I1 verificar archivo de Blender y reimportación. Prioridad G0 |
| ¿La mano se cansa? ¿Se entiende la marca? | Abierto. feel, qual:2, a11y:1 son indirectas | I2 + I4 [sesiones externas](../playbooks/playtest.md) antes de tienda |
| ¿El ritmo y la planicie rompen la progresión? | Parcial. [Escenarios](../knowledge/progression.md), idle:1 | I2 estimar tiempo real con ambos bonos, incluir simultaneidad con ayudas |
| ¿Se recupera una partida? | Parcial. Dos slots de alturas, gdfile, cloud | I3 integrar cartera, migraciones, errores de disco y conflicto offline |
| ¿Se puede coordinar sin herramientas privadas? | Parcial. [Ruta por rol](../START_HERE.md), scripts autocontenidos | I4 repetir en otro SO y validar aprendizaje con el equipo |
| ¿Conviene instalar addons o un modelo? | Parcial. [Alternativas](ecosystem.md), ml, hf2, learn, m | I3 sólo medir si aparece un cuello concreto. Ninguno obligatorio |
| ¿Se puede vender y publicar? | Parcial en requisitos de plataforma, abierto en demanda. direct, steam, act, wl | I4 validar interés, derechos, prueba de distribución y decisión de inversión |
| ¿Hay retorno financiero predecible? | Fuera del análisis técnico. Una demo aislada carece de comparación comercial | Antes de financiar, actualizar comparables por precio, fecha y exposición. Incluir horas y costos |

## Contraejemplos que cambian la decisión

- Suelo válido con ingreso cero. Si el juego cobra por distancia en lugar de volumen, se puede cultivar polvo sobre superficie agotada. La prueba de suelo protege sólo el modelo. Queda verificar la cartera.
- Una GPU potente puede ocultar costos de efectos. Una prueba sin pantalla puede ocultarlos todos. Confirmar en hardware real antes de anunciar requisitos.
- La publicación de un ejemplo no concede permisos sobre originales de terceros. Para el juego revisar [procedencia](../templates/asset.md) y avisos.
- Más minutos pueden surgir por confusión o inactividad. Más polvo por segundo puede acortar una demo aunque la respuesta se sienta mejor. Informar abandono y motivo junto a cada métrica.
- No se evaluaron multijugador, generación en vivo, backend ni versión móvil. No son necesarios para probar la hipótesis actual. Reabrir si cambia el alcance.

**Prioridad de la próxima revisión**. Primero resolver G0 en otra máquina. Después observar G1. Aplazar optimización nativa, entrenamiento de modelos y campaña hasta que una medición o decisión los justifique.
