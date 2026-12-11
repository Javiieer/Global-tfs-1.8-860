# Grizzly Adams: filtro histórico del catálogo (8.60)

**Estado:** adaptación estática parcial; sin compilación ni prueba Astra.

Al revisar el catálogo de `data/npc/crystalserver/shops/mixed/grizzly_adams.lua`, retiré ocho ofertas posteriores al corte 8.60: Hollow Stampor Hoof (Client ID 12314), Stampor Horn (12312), Stampor Talons (12313), Werebadger Trophy (22101), Wereboar Trophy (22102), Werebear Trophy (22103), Werefox Trophy (27706) y Werehyaena Trophy (34219). Los productos Stampor aparecen en Update 8.70; los trofeos listados aparecieron entre Updates 10.80 y 12.40. No son contenido válido para el catálogo de un servidor 8.60.

No alteré otros artículos cuyo alta histórica no quedó demostrada en esta revisión. El diálogo y las opciones de tarea de Grizzly aún incluyen contenido moderno (por ejemplo, Stampors) y Paw & Fur continúa sin el registro de tareas 8.60, los helpers de inicio/listado, ni el contador genérico de muertes en Mateuz. Por eso este ajuste limpia seis ofertas del catálogo, pero no migra ni valida la misión Killing in the Name of… completa. Tampoco se verificaron storages, umbrales, recompensas, repetición ni interacción en Astra.

Fuentes consultadas:

- [Hollow Stampor Hoof, implementado en Update 8.70](https://tibia.gg/en/wiki/hollow-stampor-hoof)
- [Update 8.70 y Stampor Cave](https://tibia.gg/en/wiki/update-8-70)
- [Werebear Trophy, implementado en Update 10.80](https://tibia.gg/en/wiki/werebear-trophy)
- [Wereboar Trophy, Update 10.80](https://tibia.gg/en/wiki/wereboar-trophy)
- [Werebadger Trophy, Summer Update 2015 / 10.80](https://tibia-wiki.com/live/en/Items/Werebadger_Trophy)
- [Werefox Trophy, Update 11.50](https://tibia-wiki.com/15.00/en/Items/Werefox_Trophy)
- [Werehyaena Trophy, Update 12.40](https://tibia.gg/en/wiki/werehyaena-trophy)

