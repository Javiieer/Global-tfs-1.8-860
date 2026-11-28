# Quests de Edron en Mateuz 8.60

Las adaptaciones usan el mapa convertido de Alkurius como referencia local
y los ítems, NPC, APIs y monstruos de Mateuz. Los objetos de quest se enlazan
con su UID existente.

| Quest | Elemento | Coordenadas | Identificador |
|---|---|---|---|
| Behemoth | Palanca | 33290,31715,12 | UID 2007 |
| Behemoth | Rocas | X 33295–33299, Y 31677, Z 15 | Ítem 1791 |
| Behemoth | Puerta de nivel 80 | 33297,31670,14 | AID 1080 |
| Behemoth | Cofres | X 33294, 33295, 33297 y 33298, Y 31658, Z 13 | UID 1296–1299 |
| Demon Helmet | Puerta de nivel 100 | 33211,31638,13 | AID 1100 |
| Demon Helmet | Palanca | 33330,31574,15 | UID 2005 |
| Demon Helmet | Portal y destino | 33316,31574,15 → 33322,31592,14 | Ítem 1949 |
| Demon Helmet | Cofres | X 33313, Y 31574–31576, Z 15 | UID 2212–2214 |
| Parchment Room | Cofre y pergamino | 33063,31624,15 | UID 3004 y AID 60999 |

Pruebas en la instancia aislada:

- El probe de arranque ejecutó sobre el OTBM real la retirada y restauración
  de las cinco rocas, la apertura y cierre del portal y la comprobación del
  contenido de los siete cofres. En la prueba de arranque se simula la entrega
  al jugador y se restauran los objetos modificados.
- La ronda `--verify-edron` confirmó los siete cobros y bloqueó las siete
  repeticiones en la misma sesión. Los resultados están en
  `resultados/pruebas-edron/clasificacion.csv`.
- La ronda `--verify-parchment` confirmó el cobro, bloqueó la repetición y el
  inventario guardado contiene la llave dorada 2972 con ActionID 6010 dentro
  de la bolsa. La comprobación de arranque validó las cuatro solicitudes
  de aparición y el temporizador de la trampa usando un simulador de
  aparición. La prueba posterior observó los cuatro Demons en vivo. La primera comprobación de la bolsa asumía un índice
  fijo para la llave; la ronda de Astra y la lectura del inventario
  guardado confirmaron su presencia independientemente del orden.

El OTBM conserva las puertas de nivel y ahora guarda el AID 6010 de
Demon Helmet. La adaptación registra las placas en sus posiciones
originales, `33190–33191,31629,13`, y los tres bloques del muro
figuran en la revisión del mapa.

Referencias: [Behemoth](https://www.tibiawiki.com.br/wiki/Behemoth_Quest),
[Demon Helmet 8.60](https://tibia-wiki.com/8.60/en/quests/Demon_Helmet_Quest),
[Parchment Room 8.60](https://tibia-wiki.com/8.60/en/quests/Parchment_Room_Quest).

## Behemoth Quest · Cyclopolis

En Astra se comprobó el acceso desde `33250,31698,7`, la puerta de nivel
30, el uso de Destroy Field y la palanca UID 2007, que abre el paso de
cinco rocas. La puerta AID 1080 rechazó a un scout de nivel 79 y dejó
cruzar a uno de nivel 80 en ambos sentidos. Los cuatro cofres entregaron
Golden Armor, Demon Shield, Guardian Halberd y la bolsa original con
Platinum Amulet, Life Ring, Crystal Ring, 3 Small Diamonds y 4 Small
Sapphires. Los cuatro rechazaron un segundo cobro.

Un scout de nivel 800 completó la ida y el regreso en 690 pasos. Volvió
a `33250,31698,7` con los premios.
MariaDB conservó sus cuatro cobros y las cantidades tras el apagado
de QA. Se usó el OTBM `176b637`.
[Planes y evidencia de Astra](https://github.com/Javiieer/Tester-Bot-TFS-1.8/blob/codex/venore-quests/assets/qa/edron-behemoth.md) · [Guía de 8.60](https://tibia-wiki.com/8.60/en/quests/Behemoth_Quest)

## Demon Helmet Quest · Hero Cave

Astra completó en una sesión el recorrido con el OTBM restaurado
`deaa6d9`. El mismo scout sacó la llave 6010 del cofre de Parchment
Room, pasó las puertas, accionó la palanca de la sala, cobró Steel
Boots, Demon Helmet y Demon Shield, y regresó a `33163,31637,7`.
El muro se cerró durante el combate y un relevo de dos scouts lo
reabrió para la vuelta. El explorador aprobó 848 pasos y 14
transiciones. MariaDB guardó los cuatro objetos y las cuatro marcas
de cobro. [Recorrido y evidencia de Astra](https://github.com/Javiieer/Tester-Bot-TFS-1.8/blob/7547a03d1a77a584a04f2ee20b9b2c4471683a58/assets/qa/edron-demon-full.md)

En el OTBM ClientID `176b637`, Astra rechazó al scout de nivel 99
y dejó cruzar al de nivel 100 en ambos sentidos. La palanca UID 2005
retiró la roca y activó el portal de salida, que lleva de
`33316,31574,15` a `33322,31592,14`. Los cofres UID 2212–2214
dieron Demon Shield, Demon Helmet y Steel Boots una vez por personaje.

El regreso desde el piso 14 hasta `33163,31637,7` pasó 491 pasos
en Astra y conservó los tres premios. La ida desde superficie se
comprobó por tramos. La prueba de combate usó scouts de QA de
nivel 1200.

El mapa restaurado guarda AID 6010 en `33211,31634,13` y Mateuz
aplica la variante cerrada 5097 al arrancar. En Astra, el uso directo
y la llave 6009 fueron rechazados. La llave 6010 abrió, permitió
cruzar y volvió a cerrar conservándose en el inventario.

En las placas `33190,31629,13` y `33191,31629,13`, un scout solo
dejó los tres bloques cerrados. Con dos jugadores simultáneos se
retiraron y el explorador cruzó y regresó. El muro volvió a
cerrarse a los 299,8 segundos.
[Prueba de acceso en Astra](https://github.com/Javiieer/Tester-Bot-TFS-1.8/blob/codex/venore-quests/assets/qa/edron-demon-access.md)
[Plan y evidencia del Tester Bot](https://github.com/Javiieer/Tester-Bot-TFS-1.8/blob/codex/venore-quests/assets/qa/edron-demon-helmet.md) · [Guía de 8.60](https://tibia-wiki.com/8.60/en/quests/Demon_Helmet_Quest)

## Cinco quests de Hero Cave

Cinco scouts de grupo jugador, nivel 2400 y equipo de QA recorrieron
Parchment Room, Adorned UH Rune, Double Hero, Ring y Wedding Ring.
El OTBM `deaa6d9` conserva sus cofres originales. Mateuz registra
los siete cofres de las cuatro quests de tesoro por UID y
coordenadas, y aplica el pico al suelo AID 142 de Parchment Room.

Astra observó los ocho cobros, el rechazo al repetirlos y el regreso
de los cinco scouts al piso 7. El pergamino de Parchment Room hizo
aparecer cuatro Demons después de que el scout mató al Demon
inicial. MariaDB guardó todas las marcas de cobro, los premios y la
llave AID 6010. Los cinco scouts regresaron vivos. El informe
incluye los reintentos por el corredor compartido, el agujero todavía
abierto y las variantes de anillos equipados.

[Recorrido y evidencia](https://github.com/Javiieer/Tester-Bot-TFS-1.8/blob/adc73da1e8100703e400377c6b64765630c18bc5/assets/qa/edron-hero-wave.md) · [Avance de Edron](../quest-audit/Edron%208.60.md)

## Annihilator · Hero Cave

La prueba en Astra confirmó la palanca UID 2208 en `33226,31671,13`.
El intento de un solo jugador recibió «You need 4 players.». Con los
cuatro scouts en sus casillas, la palanca trasladó al equipo y generó
seis Angry Demons. El líder eliminó a los dos del pasillo. Los otros
cuatro seguían en la arena después de que el grupo salió.

Cada scout eligió un premio distinto entre Demon Armor, Magic Sword,
Stonecutter Axe y Present con Annihilation Bear. Cada personaje recibió
cuatro rechazos al repetir su cofre y probar los otros tres. Todos
regresaron por el portal `33236,31655,13 → 33213,31671,13` y subieron
a superficie. MariaDB conservó las cuatro marcas, los premios y
cero muertes.

La puerta AID 2214 en `33216,31671,13` compartió su requisito de cobro
entre la acción al usarla y el evento al pisarla. Antes del arreglo
el segundo evento expulsaba al scout. El recorrido principal también
registró una colisión entre scouts en el retorno. Axe terminó la subida
en la misma cuenta desde su posición guardada. La ronda usó Knights de
nivel 2400 con equipo y autocuración de QA.

[Recorrido y evidencia en Astra](https://github.com/Javiieer/Tester-Bot-TFS-1.8/blob/8be3ced38ca60d3512250e0845a849dca14983c7/assets/qa/edron-annihilator.md) · [Avance de Edron](../quest-audit/Edron%208.60.md)

## Edron Goblin Quest

Un scout de grupo jugador recorrió el túnel desde `33165,31828,7` hasta
la península, descendió los tres pisos de la cueva y volvió al castillo.
El cofre UID 9215 entregó Steel Shield y el 9216 entregó Silver Amulet.
Ambos rechazaron el segundo uso y los objetos quedaron guardados.
Astra aprobó 258 pasos en `24c0783cb26043c7ba3751f04f062594`.
[Plan y evidencia](https://github.com/Javiieer/Tester-Bot-TFS-1.8/blob/codex/venore-quests/assets/qa/edron-goblin.md) · [Guía de 8.60](https://tibia-wiki.com/8.60/en/quests/Edron_Goblin_Quest)

## Cueva de orcos · cinco quests verificadas

Dos scouts entraron por la escalera de la colina `33173,31900,7`.
La palanca UID 9192 en `33172,31896,8` retiró la roca de
`33172,31897,8`. Ambos volvieron a `33172,31900,7` por la misma
escalera tras salir de los pisos inferiores con cuerda. Astra
aprobó 775 pasos y MariaDB conservó los seis cobros y sus premios.
[Planes y evidencia](https://github.com/Javiieer/Tester-Bot-TFS-1.8/blob/codex/venore-quests/assets/qa/edron-orc-cave.md)

| Quest | Coordenadas y UID | Premio verificado |
| --- | --- | --- |
| Shaman Treasure | `33127,31885,9`, UID 50042 | Bolsa con 3 Blank Runes |
| Poison Daggers | `33155,31880,11`, UID 9141 | Mochila con 2 Poison Daggers y 30 Poison Arrows |
| Dark Armor | `33178,31870,12`, UID 50126 | 1 Dark Armor del cadáver original en el foso |
| Berserker Treasure | `33199,31923,11`, UID 50041 | Bolsa con 3 White Pearls y 175 gp |
| Barbarian Axe | `33184,31945,11`, UID 9147 y `33185,31945,11`, UID 9146 | 1 Barbarian Axe y 1 Scimitar |

El OTBM conserva el cuerpo de Dark Armor vacío. La lógica de cobro lo
reconoce por Client ID 4311, UID 50126 y AID 2001 para entregar la
armadura. Los otros cinco contenedores guardan sus recompensas en el
mapa. El acceso alternativo desde Edron Flats queda como referencia
histórica para una prueba independiente.
[Entrada de Orc Cave](https://www.tibiawiki.com.br/index.php?stableid=201561&title=Barbarian_Axe_Quest) · [Dark Armor 8.60](https://tibia-wiki.com/8.60/en/quests/Dark_Armor_Quest)

## Segunda ronda de cinco scouts

Astra aprobó Fire Axe, Strong Potions, Troll Cave y Vampire Shield.
Mateuz reconoce los ocho cofres por UID y coordenadas en el OTBM
Client ID privado `deaa6d9`. Cada cofre rechazó el segundo cobro.
MariaDB conservó los premios y las ocho marcas de cobro.

| Quest | Evidencia del recorrido |
| --- | --- |
| Fire Axe | Puerta de nivel 60, bolsa UID 9218, Destroy Field, pico sobre el suelo AID 131 y Fire Axe del UID 9139. Regreso a `33097,31701,7`. |
| Strong Potions | Bolsa verde UID 32177 con 5 Strong Mana Potions. Regreso a `33163,31637,7` desde Hero Cave. |
| Troll Cave | Garlic Necklace y Brass Legs de los UID 9220 y 9219. Regreso a `33128,31811,7`. |
| Vampire Shield | Bolsa UID 50030, puerta de nivel 70, Dragon Lance y Vampire Shield de los UID 2209 y 2210. El mismo scout terminó el regreso por el lado oeste tras dos pausas de movimiento. |
| Against the Spider Cult | Daniel Steelsoul asignó la misión. Falta localizar y validar los cuatro huevos y la entrega del Terra Amulet. |

El scout de Vampire Shield empezó en el piso 14 y el de Strong Potions
comenzó en el acceso al piso 15. Las pruebas de puertas usaron personajes
de nivel 2400. El registro conserva los informes originales de pasos y la
reanudación del regreso.

[Planes y registro de Astra](https://github.com/Javiieer/Tester-Bot-TFS-1.8/blob/codex/venore-quests/assets/qa/edron-finish.md) ·
[Avance de Edron](../quest-audit/Edron%208.60.md)

## Tramos de la ronda de siete scouts

Astra confirmó el encargo de Jerom en Troll Sabotage, el encargo de
Amanda y la salida del templo en Rest in Hallowed Ground, y la misión
de Knight con Arkulius en Elemental Spheres.

En Sea of Light, el scout bajó de la Academia, pagó dos gp al Shoddy
Beggar, obtuvo los planos y volvió a Spectulus. Spectulus consumió
los planos y confirmó que estaba estudiándolos. Quedan el temporizador,
Lost Mines y Vega.

En Orc Cave, un scout abrió las tres telarañas y rompió los tres
huevos identificados en el foso. El OTBM y el TSV coinciden en Client
ID 233 en `33178,31862,12`, `33188,31868,12` y `33178,31873,12`.
La acción genérica del huevo no registra el avance de Spider Cult.
Falta identificar el cuarto huevo y probar la entrega.

[Planes, recorridos y hallazgos](https://github.com/Javiieer/Tester-Bot-TFS-1.8/blob/codex/venore-quests/assets/qa/edron-ab-scouts.md)

## Las cinco quests pendientes

La ronda usa Mateuz TFS 1.8 y el OTBM Client ID `deaa6d9`. El servidor
reconstruye las interacciones mediante los ítems, los NPC y los estados
de Mateuz. El archivo OTBM conserva su huella original.

| Quest | Resultado |
| --- | --- |
| Against the Spider Cult | Astra verificó los cuatro huevos, el premio único de Daniel y la salida de Orc Cave hasta `33172,31900,7`. El cuarto huevo se restaura en la alcoba oeste `33173,31869,12` cuando la telaraña y el cofre UID 1349 coinciden. |
| Rest in Hallowed Ground | El scout que terminó White Raven obtuvo el agua de Costello, bendijo 15 tumbas únicas, volvió a Amanda y cobró una bolsa con 5 Health Potions y 5 Mana Potions. MariaDB confirmó el contenido. |
| Troll Sabotage | El vórtice rechazó el acceso sin casco. Con el equipo correcto, el mismo scout pasó del vórtice al salto, consiguió el collar del Chief y volvió por la cueva hasta Jerom. Astra confirmó Elvenhair Rope y el bloqueo de un segundo cobro. |
| Sea of Light | Se observaron el tiempo real de estudio, la extracción y el retorno de Lost Mines, el acceso a Vega, The Collector, el dispositivo lleno, el retorno por el portal y el cobro final. MariaDB guardó la etapa 10 y los 10 Small Diamonds y 1 Yellow Gem. |
| Elemental Spheres | Las cuatro vocaciones entraron con sus 20 gemas, cargaron los ocho cristales, invocaron y derrotaron a los Overlords, recogieron sus sustancias del cadáver y volvieron a la Academia. La prueba individual usó tierra y cadáveres preparados en QA. Las rondas de grupo confirmaron las cuatro palancas, la derrota del Lord of the Elements, la extracción de Neutral Matter, el regreso por el portal y el premio de cada vocación. El Knight completó el cierre en un encuentro y las otras tres vocaciones en la repetición. |

[Planes y evidencia del Tester Bot](https://github.com/Javiieer/Tester-Bot-TFS-1.8/blob/codex/venore-quests/assets/qa/edron-final.md)
