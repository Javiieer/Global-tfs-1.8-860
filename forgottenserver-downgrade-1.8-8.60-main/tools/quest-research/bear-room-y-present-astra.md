# Bear Room y Present Quest en Astra

Prueba del 25 de noviembre de 2026 en una copia local de Mateuz TFS 1.8, con
el mapa ClientID y el catálogo de ítems de Mateuz. Los personajes de prueba
eran del grupo 1. El [tester de Astra](astra-qa/README.md) leyó los objetos
visibles, registró las transiciones de piso y cotejó los mensajes con el
inventario. El personaje de recorrido empezó en las ruinas con espada,
escudo, pico, cuerda y pociones de prueba.

La versión del OTBM probado tiene SHA256
B60AE639EC11A4339D12A1FBADA6FEBF118B7B00A3EE9F4932B0E48334B1C91A.
El inventario estático de todo el archivo devolvió 2.379 objetos con AID o UID
y ningún UID repetido. Los UIDs 64113–64117 aparecen una vez cada uno.

## Bear Room Quest

| Paso | Coordenadas | Verificación |
| --- | --- | --- |
| Entrada norte de Rookgaard | 32095,32138,7 | Recorrido desde las ruinas, con cuatro descensos por el camino al barro. |
| Barro y llave | 32149,32110,11 y 32150,32112,12 | El pico abrió el barro y Astra descendió un piso. El cofre UID 64113 entregó la Copper Key 4601 una vez. La escalera devolvió al personaje a 32149,32111,11. |
| Palanca y roca | 32148,32105,11 y 32145,32101,11 | El AID 5638 retiró la roca. Al volver a usar la palanca desde el centro, la roca reapareció. |
| Puerta | 32145,32100,11 | El AID 4601 rechazó el uso directo y se desbloqueó con la llave del cofre. |
| Cofres de Bear Room | 32141,32097,11 · 32144,32096,11 · 32146,32097,11 | Los UIDs 64114, 64115 y 64116 entregaron Chain Armor, Brass Helmet y una bolsa con 40 gp y 12 flechas. Los tres rechazaron el segundo cobro. |
| Salidas | 32145,32100,11 y 32141,32096,11 | Se cruzó la puerta de vuelta. El pasaje alterno bajó por la rejilla a 32141,32096,12 y subió por la escalera de 32135,32102,12. |

La referencia de 8.60 describe el pico, la llave 4601, ambas salidas y los
tres premios. [Guía 8.60](https://tibia-wiki.com/8.60/en/quests/Bear_Room_Quest) · [Entrada de las ruinas](https://tibiacommand74.com/quests/bear-room/)

## Present Quest

El cofre UID 64117 en 32149,32105,11 entregó una mochila con Present, taza,
plato y jarra. El segundo cobro fue rechazado. El mismo personaje caminó de
la cueva a la Academia y habló con Seymour desde 32103,32196,7. Hizo el
canje con hi → student → box → yes. Astra comprobó que salió un Present del
inventario y entró un Legion Helmet.

En un caso independiente, Seymour rechazó el canje con 10 oz libres y conservó
el regalo. Tras soltar el escudo, el personaje pudo confirmar de nuevo con
yes. Se retiró el regalo y se entregó el casco en la misma conversación.
[Guía de Present Quest para 8.60](https://tibia-wiki.com/8.60/en/quests/Present_Quest)

## Alcance del recorrido

En la repetición automatizada del 25 de noviembre, un personaje de grupo 1 recorrió Bear Room,
cobró los cofres y volvió con el regalo a la Academia. Seymour rechazó el canje con 28,3 oz libres.
El personaje conservó el regalo. Al volver a conectarlo en `32103,32196,7`, el tester abrió la
mochila del premio, liberó capacidad al dejar su Copper Shield y completó el canje por un
Legion Helmet. La primera ejecución quedó registrada como `25360312bb2e4858ac5216ea3f94cec2`
y el canje retomado como `fc6003df7e894db9bf39eec341064481`. El escenario incorpora ese reintento.
Queda por repetir la versión actual del escenario de punta a punta en una sola conexión.

El tester hizo la caminata desde las ruinas hasta el barro. Una primera
ejecución había dejado abierto el agujero en el servidor de pruebas. Tras
reiniciar esa copia, reanudamos con el mismo personaje situado en el último
punto observado, 32149,32111,11. Desde ahí continuó con el pico, la llave,
los premios, las dos salidas y el regreso a la Academia en una sesión. El
planificador evita la casilla que se vuelve agujero al subir de nuevo.

En combate, el servidor de pruebas también registró un error de killText en
default_onGainExperience.lua. La verificación de cofres y diálogo continuó.

## Persistencia de los premios

Tras guardar al personaje y reiniciar el servidor de pruebas, se volvieron
a abrir los cinco cofres con el mismo personaje. Se usó la Copper Key
guardada para volver a entrar. Todos rechazaron el cobro y el inventario
conservó las mismas cantidades.

[Evidencia de Astra](resultados/bear-room-y-present/evidencia.txt)
