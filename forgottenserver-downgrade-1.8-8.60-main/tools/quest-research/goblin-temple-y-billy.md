# Goblin Temple y Small Health Potion · Rookgaard 8.60

Pruebas en Astra con la copia local aislada de Mateuz TFS 1.8, protocolo 860, el OTBM ClientID y el `items.otb` del proyecto. Se usaron personajes de grupo 1, sin vocación, de nivel 8 al inicio y con cuenta Premium. El equipo y las posiciones de partida se prepararon en la copia de pruebas.

[Registro de Astra y TFS](resultados/goblin-temple-y-billy/evidencia.txt)

## Goblin Temple

La entrada en la zona Premium es el suelo `593` en `32002,32212,7`. Astra confirmó que la pala lo convierte en el agujero `594` y que al pisarlo se baja a `32002,32212,8`.

| UID | Cofre | Contenido comprobado en Astra |
| --- | --- | --- |
| 64123 | `31973,32209,12` | Bolsa con 50 Gold Coins, 5 Small Stones y Sandals. |
| 64124 | `31977,32209,12` | Bolsa con 4 Snowballs, una sartén (Pan) y un vial de leche. |

Los dos cofres rechazaron un segundo cobro por personaje. Al mirar el vial, Astra mostró `You see a vial of milk.`. El servidor conservó `FLUID_MILK` (6) en el objeto `2874` y el cliente lo recibió como subtipo 9. Así se comprobó la conversión del frasco especial del OTBM al vial utilizable de Mateuz.

El recorrido de entrada usó la cuerda en `32000,32208,10` para subir a `32000,32209,9`. Desde el piso 13, la escalera de `31975,32218,13` dejó al personaje en `31975,32217,12`, al sur de la sala final. Un minotauro bloqueó el avance en `31975,32214,12`. Se preparó al mismo personaje en esa casilla para continuar en una segunda sesión, donde cobró ambos cofres. Volvió a pie y usó la escalera de `32002,32212,8` para salir a `32002,32213,7` con la sartén en la bolsa.

[Guía 8.60 de Goblin Temple](https://tibia-wiki.com/8.60/en/quests/Goblin_Temple_Quest) · [Cantidades de los premios](https://tibia.gg/en/wiki/goblin-temple-quest)

## Small Health Potion

Billy aparece en `32040,32205,7`. Desde `32039,32205,7`, Astra comprobó `hi → pan → yes` con dos sartenes. Billy rechazó `yes please`. Con 1 oz de capacidad libre, conservó ambas sartenes y el personaje recibió el aviso de falta de espacio. Al dejar el escudo en el suelo, el mismo personaje confirmó con `yes` y recibió una Small Health Potion (`7876`) por una Pan (`3466`). El segundo canje también entregó una poción y el intento sin sartén no entregó otra.

Otro personaje cobró la bolsa del UID `64124` y volvió a entrar en una posición preparada junto a Billy. El NPC aceptó la sartén obtenida del cofre. Astra confirmó que retiró la sartén de la bolsa, sumó una poción al inventario y conservó el vial. El trayecto de superficie entre la salida de la cueva y la casa de Billy queda por recorrer con ese personaje.

[Guía 8.60 de Small Health Potion](https://tibia-wiki.com/8.60/en/quests/Small_Health_Potion_Quest)
