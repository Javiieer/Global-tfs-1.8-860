# Pick Quest en Rookgaard

| Paso | Coordenadas en Mateuz | Objeto |
| --- | --- | --- |
| Small Axe del mapa convertido | `31974,32220,8` | Client ID 3462, recogida directa del suelo |
| Al Dee | `32063,32180,7` | `hi`, `pick`, `yes` |
| Uso relacionado en Bear Room | `32149,32110,11` | Pick 3456 sobre suelo AID 104 |

El mapa convertido ya contiene varias Small Axes y Al Dee de Mateuz tiene el intercambio clásico de una Small Axe por un Pick. El piloto recoge el hacha existente y verifica su consumo y la entrega del pico mediante el mismo diálogo que un jugador. La quest usa botín normal y un canje repetible, como describe la guía. [Pick Quest de Tibia 8.60](https://tibia-wiki.com/8.60/en/quests/Pick_Quest)

El primer intento de canje detectó un error en el saludo de Al Dee. El NPC enviaba una tabla al manejador de diálogos de Mateuz, que espera texto. Se conservó el contenido del saludo en una cadena para que el NPC pueda iniciar la conversación. [Registro de recogida](resultados/prueba-pick/recogida/observaciones.jsonl)

Tras el reinicio de la instancia aislada, el mismo explorador conservó el hacha, habló con Al Dee y recibió el pico. Astra observó el consumo del hacha y la entrega del pico. Los dos pasos se probaron en sesiones separadas y los traslados de prueba se hicieron por teletransporte. [Registro del canje](resultados/prueba-pick/observaciones.jsonl)

## Prueba en Mateuz · 24 de noviembre de 2026

- Admin Global recogió una Small Axe (`3462`) del suelo en `31974,32220,8`
  y se comprobó que seguía en su inventario al volver a entrar.
- Con Al Dee se usó `hi` → `pick` → `yes`. El NPC respondió
  `Splendid! Here, take your pick.`. El hacha desapareció de la mochila y
  el Pick (`3456`) apareció en el equipo.

Se ubicó al personaje de prueba en la cueva y junto al mercader antes
de iniciar cada sesión. La prueba cubrió la recogida y el canje en Astra.
