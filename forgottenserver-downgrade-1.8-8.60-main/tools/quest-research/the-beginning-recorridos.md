# The Beginning · Recorridos del Tester Bot

El TSV de Mateuz cubrió `31965,32243,5:32105,32305,8`. El plan
`the-beginning-routes.json` calcula 17 tramos sobre el mapa Client ID
`b60ae639ec11a4339d12a1fbada6febf118b7b00a3ee9f4932b0e48334b1c91a`.
El escenario de Astra los encadena con los diálogos, la caza, los cofres
y el comercio de un personaje de nivel 1, vocación 0 e inventario vacío.

| Tramo | Entrada y comprobación que debe hacer el bot |
| --- | --- |
| Playa a Santiago | `31976,32277,7` → `32033,32273,6`. Comprobar inicio sin equipo y que el saludo abra la lección. |
| Abrigo | Llegar a `32032,32277,5` para usar el cofre UID 50080. Equipar el Coat y volver con Santiago para recibir el Club. |
| Sótano | Bajar por `32038,32273,7` y abrir la antorcha en el UID 50082. La trampilla de `32035,32285,8` baja al piso 9. Recoger tres patas y volver por la escalera 1948, que deja al jugador en `32035,32286,8`. Confirmar los 100 EXP de la entrega. |
| Zirella | Llegar a `32059,32269,7` y al árbol seco desde `32067,32280,7`. Comprobar traslado de la rama y entrega en el carro `32060,32270,7`. |
| Pala y cuerda | Abrir la puerta de `32058,32266,7` y usar el cofre UID 50093 desde `32058,32265,7`. La pala abre el suelo en `32067,32264,7`. La cuerda del UID 50094 se usa en `32067,32265,8` y deja al jugador en `32067,32266,7`. |
| Carlos y puente | Llegar a `32081,32267,7`, abrir el selector de atuendo y vender carne o jamón por 2 gp. El destino de la rampa norte, tras el tablero del piso 6, es `32075,32246,7`. |

La copia de pruebas carga Santiago, Zirella y Carlos con el sistema
Crystal y tasas x1. El Oráculo y el traslado a nivel 8 tienen su propia
comprobación. [Ficha del tutorial](the-beginning.md)
