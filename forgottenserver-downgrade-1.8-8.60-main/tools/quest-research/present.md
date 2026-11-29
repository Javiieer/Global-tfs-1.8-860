# Present Quest en Rookgaard

| Paso | Coordenadas | Identificador |
| --- | --- | --- |
| Cofre junto a la palanca de Bear Room | `32149,32105,11` | UID 64117, cofre 2472 |
| Seymour, Academia de Rookgaard | `32103,32195,7` | Diálogo `hi`, `present`, `box`, `yes` |

El mapa convertido contiene una mochila 2854 con un Present 2856, una taza 2881, un plato 2905 y una jarra 7243. Mateuz clona la mochila con su contenido y guarda el cobro por personaje después de entregarla. El Seymour de Mateuz cambia el Present por un Legion Helmet 3374.

La guía histórica ubica el cofre junto a la palanca de Bear Room y describe el canje en la Academia. [Present Quest para 8.60](https://tibia-wiki.com/8.60/en/quests/Present_Quest)

La primera ronda en Astra confirmó el cobro único. La mochila quedó en la ranura 10 y el siguiente intento comprobó que el bot podía abrirla. Seymour empieza con la oferta de inscribirse como estudiante. El perfil envía una palabra preliminar antes de pedir el canje, como describe la guía. [Primera ronda](resultados/prueba-present/primera-ronda/observaciones.jsonl)

En la ronda final, el mismo personaje volvió a intentar el cofre en una sesión nueva y recibió el aviso de que ya lo había cobrado. Seymour aceptó el Present y el perfil comprobó que desapareció del inventario y apareció el Legion Helmet. El bot se trasladó por teletransporte al cofre y a la Academia. [Ronda de canje](resultados/prueba-present/observaciones.jsonl)

## Revisión del mapa de Mateuz · 24 de noviembre de 2026

Se volvió a comprobar el cofre `64117` en `32149,32105,11` en el
ClientID del servidor. La mochila contiene el Present, la taza, el plato
y la jarra. Seymour pide el Present (`2856`) y entrega un Legion Helmet
(`3374`). El contenido y el canje coinciden con la referencia de 8.60.

La evidencia de Astra corresponde a las dos sesiones previas de Quest Scout
Eight. La primera confirmó la entrega y el bloqueo del segundo cobro. La
segunda confirmó que el canje retiró el Present y entregó el casco. En esta
revisión se cotejaron esos registros con el mapa y los scripts del servidor.

## Recorrido de las ruinas a la Academia

Astra confirmó el contenido del cofre, el camino de vuelta y el canje con
Seymour. Con 10 oz libres, el NPC conservó el regalo y aceptó el mismo
canje después de liberar capacidad. [Evidencia](bear-room-y-present-astra.md#present-quest)
