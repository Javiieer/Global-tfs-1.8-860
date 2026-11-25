# The Beginning · Preparación para Tester Bot

El TSV de Mateuz cubrió `31965,32243,5:32105,32305,8`. El plan
`the-beginning-routes.json` calculó diez tramos sobre el mapa Client ID
`b60ae639ec11a4339d12a1fbada6febf118b7b00a3ee9f4932b0e48334b1c91a`.
Los tramos son comprobaciones de geometría. La lección completa queda
pendiente en Astra con un personaje nuevo de nivel 1, vocación 0 e
inventario vacío.

| Tramo | Entrada y comprobación que debe hacer el bot |
| --- | --- |
| Playa a Santiago | `31976,32277,7` → `32033,32273,6`. Comprobar inicio sin equipo y que el saludo abra la lección. |
| Abrigo | Llegar a `32032,32277,5` para usar el cofre UID 50080. Equipar el Coat y volver con Santiago para recibir el Club. |
| Sótano | Bajar por `32038,32273,7`. Abrir la antorcha en el UID 50082, combatir, recoger tres patas y volver por la escalera 1948. Confirmar los 100 EXP de la entrega. |
| Zirella | Llegar a `32059,32269,7` y al árbol seco desde `32067,32280,7`. Comprobar traslado de la rama y entrega en el carro `32060,32270,7`. |
| Pala y cuerda | Revisar el acceso al UID 50093 en `32059,32265,7`. Confirmar que la pala abre el suelo en `32067,32264,7` y que la cuerda del UID 50094 saca al personaje por `32067,32265,8`. |
| Carlos y puente | Llegar a `32081,32267,7`, cambiar atuendo y vender carne. Verificar rechazo si falta una lección y cruce con las lecciones completas. El destino de la rampa norte, tras el tablero del piso 6, es `32075,32246,7`. |

Antes de ejecutar el tutorial hay que comprobar que la instancia cargue
los tres NPC y use tasas x1. El Oráculo y el traslado a nivel 8 tienen su
propia comprobación. Las flechas y la lectura de la ventana de bienvenida
siguen como revisión visual en Astra. [Ficha del tutorial](the-beginning.md)
