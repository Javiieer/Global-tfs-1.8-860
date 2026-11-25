# Combat Knife, Rapier y Short Sword

El OTBM de Alkurius convertido a Client ID conserva los tres cofres, con AID 2000 y UIDs distintos. Mateuz valida la casilla y el contenido original de cada cofre, clona el premio y registra el cobro por personaje tras una entrega exitosa.

| Quest | Coordenadas | Cofre | Contenido |
| --- | --- | --- | --- |
| Combat Knife | `32102,32235,8` | UID 64119, tipo 2473 | Combat Knife 3292 |
| Rapier | `32099,32198,9` | UID 64120, tipo 2473 | Rapier 3272 |
| Short Sword | `32171,32197,7` | UID 64130, tipo 2472 | Cuaderno de Amber 2821 |

Amber aparece en la Academia en `32103,32182,8` según el spawn del mapa convertido. Su diálogo de Mateuz usa `hi`, `book` y `yes` para entregar la Short Sword 3294 a cambio del cuaderno.

Astra confirmó las tres entregas y el bloqueo del segundo cobro. Amber recibió el cuaderno y entregó la Short Sword, con ambos cambios comprobados en el inventario del explorador. Las pruebas usaron teletransporte directo a los puntos de interacción. [Clasificación de la ronda](resultados/pruebas-tesoros-rookgaard/clasificacion.csv)

## Combat Knife en Mateuz · 24 de noviembre de 2026

Se verificó en el mapa ClientID que el cofre `64119` de `32102,32235,8`
contiene una Combat Knife (`3292`), la única recompensa listada en la
referencia de 8.60. Se colocó a Admin Global en `32102,32234,8` antes de
iniciar sesión para probar el cofre en Astra.

- Primer uso. Astra mostró `You have found combat knife.` y apareció la daga
  en el inventario.
- Segundo uso con el mismo personaje. Astra mostró
  `You have already claimed this reward.` y bloqueó el segundo cobro.

## Rapier en Mateuz · 24 de noviembre de 2026

El mapa ClientID y el script de Mateuz coinciden con la recompensa de 8.60.
La caja `64120` en `32099,32198,9` contiene una Rapier (`3272`).
Se colocó a Admin Global en la casilla contigua `32099,32199,9` antes de
iniciar sesión para comprobar el cobro en Astra.

- Primer uso. Astra mostró `You have found rapier.` y se verificó la Rapier
  en la mochila.
- Segundo uso. Astra mostró `You have already claimed this reward.`.

## Short Sword en Mateuz · 24 de noviembre de 2026

Se probaron el cofre y el intercambio en Astra con Admin Global. Se colocó
al personaje junto al cofre del muelle y después en la sala de descanso
de la Academia para comprobar ambas interacciones.

- El cofre `64130` en `32171,32197,7` entregó el cuaderno (`2821`).
  Astra mostró `You have found book.` y bloqueó el segundo cobro.
- El cuaderno siguió en el inventario tras volver a iniciar sesión.
- Con Amber se usó `hi` → `book` → `yes`. Amber pidió su cuaderno,
  lo retiró del inventario y entregó una Short Sword (`3294`), visible
  en la mochila.

El 25 de noviembre se verificó el trayecto a pie y el canje con el mismo
personaje en una sesión. [Recorrido y registro de Astra](academia-rat-y-short-sword.md#short-sword-quest)

[Combat Knife 8.60](https://tibia-wiki.com/8.60/en/quests/Combat_Knife_Quest) · [Rapier 8.60](https://tibia-wiki.com/8.60/en/quests/Rapier_Quest) · [Short Sword 8.60](https://tibia-wiki.com/8.60/en/quests/Short_Sword_Quest)
