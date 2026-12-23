# Game Development OS

**Manual de trabajo y laboratorio de Godot para Flat Everest** · Español · Equipo de cuatro · 23 de diciembre de 2026

¿Podemos hacer que lijar una montaña en 3D sea tan satisfactorio que alguien quiera seguir sin prometerle una mejora? Antes de construir seis capas, probemos eso.

[Empezar por rol](START_HERE.md) · [Abrir laboratorio](lab/terrain/README.md) · [Ver próximos experimentos](projects/flat-everest/plan.md) · [Consultar evidencia](evidence/review-2.md)

### Segunda revisión

[Conclusiones y límites](evidence/review-2.md) · [Cambios medidos](evidence/input-performance.md) · [Probar audio](playbooks/feel.md) · [Medir en tu PC](playbooks/device.md) · [Blender y exportación](playbooks/delivery.md)

El laboratorio dibuja un relieve procedural, permite girar, acercar, lijar y medir volumen. Hay pruebas reproducibles del modelo, de la proyección del cursor, de la integración y de la recuperación de alturas. **G0 sigue abierto**. Faltan evaluación visual, hardware objetivo, integración artística y exportación. El juego comercial, sus originales y las cuentas de distribución quedan separados.

```sh
git clone https://github.com/franciscovitar/game-development-os.git
cd game-development-os
godot --headless --path lab/terrain --import
godot --editor --path lab/terrain
```

Con Godot 4.8 estándar también podés importar [project.godot](lab/terrain/project.godot) desde el gestor de proyectos y pulsar F5. Usá el botón izquierdo y mové el mouse sobre el relieve. Con **F** podés soltar el botón. Para verificar el conjunto desde la raíz, ejecutá `python tools/verify.py` con Python 3.10+ y Godot en PATH.

### Guías para tomar decisiones

| Necesito | Lectura y resultado esperado |
|---|---|
| Entender el juego | [Diseño y alcance](projects/flat-everest/design.md) → definir una sesión y sus límites |
| Separar responsabilidades | [Arquitectura](knowledge/architecture.md) y [patrones](knowledge/patterns.md) → decidir quién modifica qué |
| Escribir el primer script | [GDScript y escenas](knowledge/gdscript.md) → probar un cambio chico |
| Modificar la montaña | [Terreno y controles](knowledge/terrain.md) → conservar volumen y acertar con el cursor |
| Ajustar el ritmo | [Economía](knowledge/progression.md) y [prueba con personas](playbooks/playtest.md) → separar hipótesis y observación |
| Hacer que se sienta bien | [Arte, audio y accesibilidad](knowledge/presentation.md) → entregar un material reconocible |
| Guardar y optimizar | [Persistencia](knowledge/storage.md) y [mediciones](evidence/bench.md) → reproducir un fallo antes de cambiar tecnología |
| Llegar a la tienda | [QA y entrega](playbooks/qa.md) y [Steam](playbooks/steam.md) → decidir si avanzar |
| Trabajar con IA | [Guía de IA](knowledge/ai.md), [instrucciones](AGENTS.md) y [herramientas abiertas](evidence/ecosystem.md) → revisión humana con pruebas |
| Contribuir o retomar | [Flujo de equipo](CONTRIBUTING.md), [estado](CHECKPOINT.md) y [fuentes](evidence/sources.md) |

La documentación distingue decisiones del laboratorio, hipótesis de producto y requisitos de terceros. Todo lo que hace falta para trabajar está acá. El equipo puede usar un editor y Git sin suscripciones, cuentas de IA ni acceso a otros repositorios privados. No se concede una licencia de redistribución del proyecto en esta entrega. Las referencias externas mantienen sus propias condiciones.
