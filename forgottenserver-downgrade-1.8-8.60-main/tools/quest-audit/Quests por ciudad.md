# Quests clásicas por ciudad · Mateuz 8.60

El [inventario general](Inventario%20de%20quests%208.60.md) conserva el estado de cada quest. Aquí se ordena el trabajo por la ciudad desde la que empieza el recorrido. Para cerrar una quest, registrar en el inventario la ruta, el premio o desbloqueo y la prueba en Astra con un personaje normal desde el acceso habitual. Si el premio es único, probar también el segundo intento.

## Rookgaard

| Orden | Quest | Estado y siguiente comprobación |
| --- | --- | --- |
| 1 | Bear Room | Astra confirmó pico, llave 4601, puerta, palanca, tres cofres, ambas salidas y bloqueo tras reinicio. [Prueba en Astra](../quest-research/bear-room-y-present-astra.md#bear-room-quest) |
| 2 | Katana | Astra confirmó pala, cuerda, llave 4603, palanca 5637, Katana, Viking Helmet, retorno a la superficie y cobro único tras reiniciar. [Prueba en Astra](../quest-research/katana.md#recorrido-completo-y-persistencia) |
| 3 | Present | Astra confirmó el contenido, el regreso con el regalo, el rechazo por capacidad y el canje tras liberar espacio. [Prueba en Astra](../quest-research/bear-room-y-present-astra.md#present-quest) |
| 4 | Short Sword | Astra confirmó el cobro único y el traslado del cuaderno del muelle a Amber en una sesión. También pasó el reintento tras liberar espacio. [Prueba en Astra](../quest-research/academia-rat-y-short-sword.md#short-sword-quest) |
| 5 | Studded Legs | Astra confirmó las cuatro subidas con cuerda, el cobro único, la bajada y el canje de la flor con Lee’Delle. [Prueba en Astra](../quest-research/rookgaard.md#studded-legs) |
| 6 | Dragon Corpse | Astra verificó el agujero con pala, el corredor norte con guadaña, el cobro único y el regreso por la escalera. [Prueba en Astra](../quest-research/rookgaard-ronda-2026-11-25.md) |
| 7 | Captain Iglues Treasure | Astra recorrió la torre, cruzó el gas en ambos sentidos, cobró los 2 Salmon y volvió a la Academia con ambos. Amber consumió uno y enseñó `pixo`. [Prueba en Astra](../quest-research/captain-iglues-astra.md) |
| 8 | Minotaur Hell | Astra recorrió el puente, Wolf Maze y la sala final, volvió vivo con los tres premios y comprobó el cobro único tras reiniciar. [Prueba en Astra](../quest-research/minotaur-hell-astra.md) |
| 9 | Goblin Temple | Astra verificó la ida y vuelta, la pala, la cuerda y el cobro único de ambas bolsas. [Registro de Astra](../quest-research/goblin-temple-y-billy.md) |
| 10 | Small Health Potion | Billy cambió la Pan del cofre UID 64124 por una poción. Pasaron los casos sin capacidad, reintento, segunda sartén y sin sartén. [Registro de Astra](../quest-research/goblin-temple-y-billy.md) |
| 11 | Torch | Astra confirmó el muro, la palanca AID 5642, el cobro único en el UID 64100 y el regreso a la Academia. [Prueba en Astra](../quest-research/rookgaard-ronda-2026-11-25.md) |
| 12 | Student Book | Astra confirmó la entrada y salida, la entrega del libro UID 64135, el rechazo sin capacidad y el reintento posterior. [Prueba en Astra](../quest-research/rookgaard-ronda-2026-11-25.md) |
| 13 | Rat | Seymour pagó 2 gp por una rata cazada en el sótano y 4 gp por dos frescas. Rechazó cadáveres descompuestos, lotes incompletos y confirmaciones parciales. [Prueba en Astra](../quest-research/academia-rat-y-short-sword.md#rat-quest) |
| 14 | The Beginning | Astra verificó el tutorial desde la playa, las entregas de 100 y 50 EXP, el comercio con Carlos y el cruce al pueblo. Quedó guardada la residencia Rookgaard. [Prueba en Astra](../quest-research/the-beginning-astra.md) · [Tramos del bot](../quest-research/the-beginning-recorridos.md) |

Completadas en esta lista: Combat Knife, Doublet, Pick, Rapier, Studded Shield, Dragon Corpse, Torch, Student Book, Small Health Potion, Goblin Temple, Studded Legs, Rat, Short Sword, Bear Room, Present, Katana, Minotaur Hell, Captain Iglues Treasure y The Beginning.

Balance de Rookgaard: 19 de 19 completas (100 %).
Sword of Fury se sigue como plan aparte.

El cofre diario de Captain Iglues recuperó 12 Salmon y una Stamped Letter. Amber enseñó `pixo` y descontó un salmón al confirmar con `yes`. [Prueba en Astra](../quest-research/rookgaard-ronda-2026-11-25.md)

El pago de Seymour por ratas frescas se verificó en Astra. [Prueba en Astra](../quest-research/academia-rat-y-short-sword.md#rat-quest)

El recorrido de Bear Room a la Academia y el canje del Present quedaron comprobados por el tester. [Prueba en Astra](../quest-research/bear-room-y-present-astra.md#present-quest)

### Revisiones que requieren intervención en Astra o Nexa

- **Astra, ayudas visuales.** Revisar la presentación de la bienvenida y las flechas en distintas resoluciones.

La escalera de la sala final de Minotaur Hell se probó en los dos sentidos.



### Acceso a Student Book

La escalera de bajada está en `32096,32190,7` (suelo 566). El
OTBM tiene una escalera norte 1977 debajo, así que el destino calculado
con la regla de Mateuz es `32096,32191,8`. Desde ahí, seguir por
`32097,32191,8`, `32097,32190,8`, `32097,32189,8` y
`32097,32188,8`. Las cuatro casillas tienen suelo y carecen de objetos
encima. La caja queda al norte en `32097,32187,8`. Astra comprobó la ruta de ida y vuelta.

### Orden para el repaso con jugador

1. Con un personaje nuevo, recorrer The Beginning hasta cruzar el puente.
2. Pasar por la Academia para revisar Student Book, Torch, el canje de Amber y las ratas de Seymour.
3. Hacer Bear Room y Present en la misma salida. Reservar espacio para los premios y volver a Seymour con la caja.
4. Repasar Katana, Dragon Corpse y Minotaur Hell. Repasar Captain Iglues Treasure desde la torre. Dejar la salida por el Oráculo para el final.

### Salida por Island of Destiny

1. Oráculo de la Academia, `32104,32190,6`. Con nivel 8 o 9 y sin vocación, decir `hi → yes → yes`. Verificar llegada a `32091,32027,7`, residencia en la isla y vocación 0.
2. Entrenadores. Decir `hi → join → yes`. Probar con un personaje por vocación y comprobar que un segundo entrenador rechaza cambiarla.
3. Captain Kurt, `32097,31964,6`. Decir `hi → passage → Thais → yes`. Verificar llegada al puerto y residencia de Thais. Probar rechazo sin vocación, con más de 1.000 gp y al pedir un puerto Premium desde una cuenta gratuita.

| Entrenador | Vocación | Spawn de Mateuz |
| --- | --- | --- |
| Sorcerer Estrella | Sorcerer | `32090,32003,7` |
| Druid Yandur | Druid | `32109,32004,7` |
| Paladin Narai | Paladin | `32111,31991,7` |
| Knight Hykrion | Knight | `32089,31992,7` |

El OTBM contiene el desembarco y los siete puertos. Lua verificó el
flujo con las cuatro vocaciones, el bloqueo por cuenta gratuita, el
límite de oro y el reintento al fallar el traslado. Faltan comprobar en
Astra los recorridos, el equipo de los gremios y los accesos de entrenamiento.
[Anuncio de CipSoft](https://www.tibia.com/news/?id=767&subtopic=newsarchive) · [Captain Kurt](https://www.tibia-wiki.net/wiki/Captain_Kurt)

### Cofres de Island of Destiny

| Gremio | UID | Equipo |
| --- | --- | --- |
| Knight | 61902–61903 | Soldier Helmet, Brass Armor, Brass Legs y Steel Shield, en dos bolsas. |
| Knight | 61904–61906 | Una sola arma en total: Jagged Sword, Daramian Mace o Steel Axe. Los tres cofres existentes sustituyen provisionalmente el diálogo de Weaponmaster, que carece de spawn. |
| Paladin | 61907–61910 | Ranger's Cloak, Ranger Legs, Bow y una bolsa con 100 Arrow y 5 Spear. |
| Sorcerer | 61911–61914 | Mage Hat, Magician's Robe, Spellbook y Wand of Vortex. |
| Druid | 61915–61918 | Mage Hat, Magician's Robe, Spellbook y Snakebite Rod. |

Se identificaron los 17 cofres en el OTBM. La acción exige la vocación
correcta y residencia en la isla. Las pruebas Lua comprobaron el rechazo
de otro gremio, el reintento por falta de espacio y la elección de una sola
arma Knight. Para verificar con jugador, bajar de cada gremio, cobrar el
equipo, reintentar el cofre, equipar el arma y comprobar por separado los
accesos a las cuevas de entrenamiento. [Referencia de equipo](https://www.tibiawiki.com.br/index.php?stableid=97192&title=Isle_of_Destiny)

## Rookgaard · Plan de Sword of Fury

Estado: investigación. El misterio clásico consiste en hacer desaparecer la Spike Sword de la isla y debilitar el fuego que la rodea. Las guías consultadas documentan esa secuencia. La obtención de la espada en 8.60 sigue sin una ruta verificada.

| Punto histórico | Coordenadas de referencia |
| --- | --- |
| Primer disparador, cueva de Poison Spiders | `32066,32068,10` |
| Segundo disparador, Rotworm Hell, camino a Katana | `32179,32160,8` |
| Isla de la espada, costa noroeste | `32101,32085,7` |

Primero, cotejar esos tres puntos en Nexa con el OTB de Mateuz. Identificar la casilla exacta de la espada y los campos de fuego del mapa convertido. Después, probar en una copia del servidor una secuencia con progreso por personaje y un efecto visible para todos. Probar que pisar solo una casilla o pisarlas en orden inverso deja la espada visible, que dos jugadores no mezclan sus pasos y que el reinicio devuelve el estado inicial. Confirmar también que se conservan el letrero y el acceso habitual a Katana.

Si se quiere un final jugable, la propuesta para Mateuz es que las dos casillas revelen una pista en la Academia y que esa pista lleve a un premio de cobro único. El guion, la recompensa y el balance quedan por definir como una extensión propia del servidor.

Fuentes: [secuencia clásica y coordenadas](https://www.tibiawiki.com.br/index.php?stableid=203473&title=Sword_of_Fury), [ubicación de la isla](https://www.tibiawiki.com.br/wiki/Rookgaard), [guía de The Beginning](https://tibia.gg/en/wiki/the-beginning).

## Carlin

**Conteo base para 8.60: 12 quests.** Incluye las de Carlin y el bloque
regional de Ghostlands, Isle of the Kings, Senja, Folda, Femor Hills,
Northport y Demona. Femor Hills y el Maze of Lost Souls se asignan a
este bloque para aprovechar sus recorridos comunes. Registrar cada
quest una vez en el inventario global.

| Zona | Quest | Estado en Mateuz |
| --- | --- | --- |
| Carlin | Fanfare Quest | Cerrada en Astra. Se comprobaron la ruta principal y la alternativa por la puerta sur. [Guía](https://tibia-wiki.com/8.60/en/quests/Fanfare_Quest) |
| Carlin | The Exterminator Quest | Cerrada en Astra. El frasco, el diario, la ida y vuelta por las alcantarillas y el cobro único de las cuatro gemas quedaron comprobados. [Prueba en Astra](../quest-research/exterminator-astra.md) |
| Carlin y Femor Hills | Tower Defence Quest | Cerrada en Astra. Entrega, Fire Bug, Goblin Leader, contraseña y cobro único de 200 flechas verificados. [Prueba en Astra](../quest-research/tower-defence-astra.md) |
| Ghostlands e Isle of the Kings | The White Raven Monastery Quest | Cerrada en Astra. El broche, el diario, el Blessed Ankh y el regreso están verificados. Ambas puertas consagradas exigen aceptar el encargo de Costello. [Pruebas](../quest-research/white-raven-astra.md) |
| Ghostlands e Isle of the Kings | The Queen of the Banshees Quest | Cerrada en Astra con un solo scout. Ganó los seis sellos, recibió el beso, volvió por Ghostlands y cruzó los muros y las puertas. Cobró una vez cada uno de los seis premios y salió por el portal final. [Pruebas](../quest-research/banshees-astra.md) |
| Senja y Folda | Alawar’s Vault Quest | Cerrada en Astra. Las rutas corta y larga se comprobaron desde el ferry de ida. Un mismo scout completó Folda, cobró la bolsa de 33 gp y volvió a Carlin por Senja. [Pruebas](../quest-research/alawar.md#ruta-larga-por-folda) |
| Femor Hills | Power Ring Quest | Cerrada en Astra. El plan JSON completó la ida y vuelta y el cobro único de los dos cofres. [Prueba en Astra](../quest-research/power-ring-astra.md) |
| Northport | Barbarian Outfits Quest | Mecánica principal comprobada en Astra. Bron y Ajax consumieron los materiales y concedieron ambos complementos con las esperas de una y dos horas. [Prueba](../quest-research/barbarian-outfits-astra.md) |
| Maze of Lost Souls | Griffin Shield Quest | Cerrada en Astra. Pala, palanca, puerta de nivel 30, tres premios de cobro único y dos regresos a superficie. [Prueba en Astra](../quest-research/griffin-shield-astra.md) |
| Demona | Crystal Wand Quest | Comprobada en Astra. Crystal Wand y bolsa con Silver Rune Emblem y pergamino de Twinkiller, con cobro único por cofre. [Prueba en Astra](../quest-research/crystal-wand-bag-astra.md) [Guía](https://tibia-wiki.com/8.60/en/quests/Crystal_Wand_Quest) |
| Demona | Demona Ring Quest | Cerrada en Astra. Stealth Ring y Energy Ring de cobro único, ida y vuelta desde el pentagrama y salida. [Prueba en Astra](../quest-research/demona-treasures-astra.md) [Guía](https://tibia-wiki.com/8.60/en/quests/Demona_Ring_Quest) |
| Demona | Purple Tome Quest | Cerrada en Astra. Dos mapas y Purple Tome de cobro único, con regreso por el portal. [Prueba en Astra](../quest-research/demona-treasures-astra.md) [Guía](https://tibia-wiki.com/8.60/en/quests/Purple_Tome_Quest) |

**Cierre del bloque base.** 12 de 12 quests con la mecánica principal comprobada en Astra (100 %). El seguimiento de Crystal Wand incluye la bolsa y el pergamino.

Se usa una ficha para cada uno de los cuatro objetivos que el índice
8.60 distingue en Demona. Dark Helmet se sigue como cobro de la ruta
larga de Alawar’s Vault. El registro de cadenas compartidas conserva
Secret Service con la rama CGB de Emma, The Explorer Society con la
entrada de Northport y los complementos que pasan por Carlin, como
Warrior Outfits. Esos tramos se cuentan en su cadena global. [Índice histórico](https://tibia-wiki.com/8.60/en/quests) · [Demona agrupada](https://www.tibiawiki.com.br/wiki/Griffin_Shield_Quest) · [Rama CGB](https://tibia-wiki.com/8.60/en/quests/Secret_Service_Quest)

### Pruebas registradas

| Quest | Estado | Prueba con jugador |
| --- | --- | --- |
| Fanfare | Astra confirmó ambos cobros únicos, el uso de Bone Key 3520 y el regreso con cuerda. [Prueba en Astra](../quest-research/fanfare-astra.md) | Del puerto al cofre de la llave en `32376,31802,7` y a la cripta por `32404,31790,7`. La Fanfare está en `32390,31769,9`. |
| The Exterminator | Astra confirmó las tres etapas del diario, el vial vacío y el cobro único de cuatro gemas. [Prueba en Astra](../quest-research/exterminator-astra.md) | Padreia en el gremio cerca de `32302,31814,7`. Alcantarilla `32327,31816,7` y agua AID 4207 en `32306,31822,9`. Ida y regreso a pie. |
| Tower Defence | Astra confirmó entrega, combate, contraseña en el diario, rechazo de contraseña incorrecta y premio único. [Prueba en Astra](../quest-research/tower-defence-astra.md) | Bunny desde `32319,31751,5`, Thanita cerca de `32535,31773,1` y cama de paja en `32606,31756,9`. La asignación de crédito en grupo se comprobó en Lua. |
| Power Ring | El plan JSON pasó en Astra. Los cofres rechazaron el cobro repetido y ambos premios volvieron al río en la mochila. [Prueba en Astra](../quest-research/power-ring-astra.md) | Cuerda en `32576,31797,7`. Power Ring en `32599,31776,9` y Bronze Amulet en `32601,31776,9`. |
| White Raven Monastery · acceso | Astra confirmó el cobro único del broche, el viaje por 10 gp y el regreso gratuito a Carlin con el mismo personaje. [Prueba en Astra](../quest-research/white-raven-astra.md) | Entrada de Ghostlands en `32218,31767,7`. Family Brooch en `32248,31866,8`, UID 2286. Dalbrect acepta `hi → brooch → yes → yes` y `passage → yes`. Captain Jack usa `hi → tibia → yes`. |
| White Raven Monastery · investigación | Astra confirmó el encargo de Costello, las puertas consagradas, el recorrido a pie, las palancas con apoyo, el cobro único de la mochila con el diario, el canje por un Blessed Ankh y el regreso a Carlin. | Cadáver UID 51003 en `32262,31861,11`. Palancas UID 49999 y 49998 con 100 segundos por muro. Las puertas de la isla están en `32171,31936,7` y `32169,31933,7`. [Coordenadas y evidencia](../quest-research/white-raven-astra.md) |
| Alawar’s Vault · Senja | Astra confirmó ida y vuelta desde el muelle de Carlin, Destroy Field, palanca de uso único, tres White Pearls y una Broadsword. | Ferry con Nielson por 20 gp. Entrada del castillo en `32188,31639,7` y palanca AID 4210 en `32180,31633,8`. Regreso gratuito con Anderson. [Coordenadas y evidencia](../quest-research/alawar.md) |
| Alawar’s Vault · Folda | Un scout completó el ferry de ida, la puerta 4503, la caída con pico, la bolsa UID 9211 de 33 gp, la puerta 4502 y el regreso gratis. | El resultado se verificó en el OTBM corregido. [Ruta larga](../quest-research/alawar.md#ruta-larga-por-folda) |

La inspección de Fanfare con los flags de colisión de Mateuz encontró
una segunda ruta que pasa por la puerta `32398,31804,8` y el agujero
`32389,31802,8`. Ambas rutas necesitan abrir una puerta con la llave
3520 cuando todas están cerradas. El regreso con cuerda por la ruta
principal lleva a `32392,31788,8`. Astra también confirmó la llave, el cobro único y el regreso con cuerda por la ruta alternativa. [Ejecución 58bab033](https://github.com/Javiieer/Tester-Bot-TFS-1.8/blob/c3d289c445e7541886a06931437c8c081a4223b6/assets/qa/carlin-scouts.md)

[White Raven Monastery 8.60](https://tibia-wiki.com/8.60/en/quests/The_White_Raven_Monastery_Quest)

## Venore

El 27 de noviembre de 2026, el inventario de 8.60 registra **12/12 quests
locales con su recorrido principal verificado en Astra (100 %)**. Al
incluir cadenas compartidas y la región vecina, hay **15/29 (51,7 %)**.

| Alcance | Verificadas | Inventariadas |
| --- | ---: | ---: |
| Lista local de Venore y sus accesos inmediatos | 12 | 12 |
| Cadenas con tramos en Venore | 0 | 8 |
| Plains of Havoc y Outlaw Camp | 3 | 9 |
| Total ampliado | **15** | **29** |

El recuento usa las fichas ☑ del [inventario de 8.60](Inventario%20de%20quests%208.60.md).
En la región vecina cuentan Ornamented Shield, Giant Smithhammer y Power
Bolts. Las pruebas parciales conservan su ficha pendiente. Panpipe se
registra en Jakundaf Desert.

| Orden | Quest | Estado y siguiente comprobación |
| --- | --- | --- |
| 1 | Black Knight | Astra comprobó la llave 5010, la puerta de nivel 50, el combate, los dos premios de cobro único y el regreso. [Prueba en Astra](https://github.com/Javiieer/Tester-Bot-TFS-1.8/blob/codex/venore-quests/assets/qa/venore-black-knight.md) |
| 2 | Plate Armor | Astra completó el viaje desde Captain Fearless, el regreso por Petros tras una llegada directa a Darashia, el abordaje posterior, el cobro único y el portal de salida. 33 pasos aprobados. [Prueba en Astra](https://github.com/Javiieer/Tester-Bot-TFS-1.8/blob/codex/venore-quests/assets/qa/venore-plate-armor.md) |
| 3 | Voodoo Doll | Astra confirmó los dos descensos, el muñeco del rey, la Magic Light Wand y el regreso por ambas escaleras. Los premios fueron de cobro único y persistieron tras reiniciar. [Prueba en Astra](https://github.com/Javiieer/Tester-Bot-TFS-1.8/blob/codex/venore-quests/assets/qa/venore-voodoo-doll.md) |
| 4 | Skull of Ratha | Astra confirmó las dos bolsas de Witch Hill y la del sótano de Witch House, incluidos los 100 gp. Un solo scout cobró las tres una vez y regresó con ellas. [Prueba en Astra](https://github.com/Javiieer/Tester-Bot-TFS-1.8/blob/codex/venore-quests/assets/qa/venore-skull-of-ratha.md) |
| 5 | Time Ring | Astra comprobó la entrada por la muralla, los tres premios de cobro único y el regreso. [Prueba en Astra](https://github.com/Javiieer/Tester-Bot-TFS-1.8/blob/codex/venore-quests/assets/qa/venore-time-ring.md) |
| 6 | Dragon Tower | Astra confirmó cinco subidas, los premios exactos de las dos bolsas, el cobro único y el regreso a la entrada de Shadowthorn. 79 pasos aprobados. [Prueba en Astra](https://github.com/Javiieer/Tester-Bot-TFS-1.8/blob/codex/venore-quests/assets/qa/venore-dragon-tower.md) |
| 7 | Heaven Blossom | Astra confirmó el descenso, una Heaven Blossom del barril de 8.60, el cobro único y el regreso a la entrada. 50 pasos aprobados. [Prueba en Astra](https://github.com/Javiieer/Tester-Bot-TFS-1.8/blob/codex/venore-quests/assets/qa/venore-heaven-blossom.md) |
| 8 | Longsword | Astra comprobó la pala, la cuerda y los tres cofres. La bolsa incluye el espejo, tres runas, la muñeca y 76 gp. 151 pasos aprobados. [Lote en Astra](https://github.com/Javiieer/Tester-Bot-TFS-1.8/blob/codex/venore-quests/assets/qa/venore-caves.md) |
| 9 | Orc Shaman | Astra confirmó dos descensos, la bolsa con tres premios, el cobro único y dos subidas con cuerda. 49 pasos aprobados. [Lote en Astra](https://github.com/Javiieer/Tester-Bot-TFS-1.8/blob/codex/venore-quests/assets/qa/venore-caves.md) |
| 10 | Orc Fortress | Astra comprobó dos descensos, el acceso por la puerta de nivel 40, tres premios de cobro único y el regreso a la superficie con el mismo scout en dos ejecuciones. [Lote en Astra](https://github.com/Javiieer/Tester-Bot-TFS-1.8/blob/codex/venore-quests/assets/qa/venore-caves.md) |
| 11 | Blood Herb | Astra comprobó el machete, la pala, el árbol de cobro único y el canje opcional con Wyda. 180 pasos aprobados. [Prueba en Astra](https://github.com/Javiieer/Tester-Bot-TFS-1.8/blob/codex/venore-quests/assets/qa/venore-green-claw.md) |
| 12 | Silver Brooch | Astra comprobó cuatro descensos, la bolsa con el broche y cinco gemas, el cobro único y el regreso. 171 pasos aprobados. [Prueba en Astra](https://github.com/Javiieer/Tester-Bot-TFS-1.8/blob/codex/venore-quests/assets/qa/venore-green-claw.md) |

**Cadenas con tramos en Venore.** Secret Service (AVIN con Uncle),
Beggar Outfits (Hugo y Simon), The Thieves Guild, The Explorer Society,
The Postman Missions, The Blessed Stake, The Ultimate Booze y Sam’s Old Backpack conservan
sus fichas globales. En Sam’s Old Backpack, la obtención en Ulderek’s Rock
se conecta con Thais y Kazordoon. [AVIN](https://tibia-wiki.com/8.60/en/quests/Secret_Service_Quest) · [Beggar Outfits](https://tibia-wiki.com/8.60/en/quests/Beggar_Outfits_Quest) · [Mochila de Sam](https://tibia-wiki.com/8.60/en/quests/Sams_Old_Backpack_Quest) · [The Ultimate Booze](https://tibia-wiki.com/8.60/en/quests/The_Ultimate_Booze_Quest)

**Región vecina.** El bloque de Plains of Havoc y Outlaw Camp reúne
Dreamer’s Challenge, The Outlaw Camp, The Demon Oak, The Pits of Inferno,
Iron Helmet, Ornamented Shield, Isle of the Mists, Giant Smithhammer y
Power Bolts. [Ubicaciones regionales](https://tibia.gg/en/wiki/venore) · [Índice de 8.60](https://tibia-wiki.com/8.60/en/quests)

**Outlaw Camp, parcial.** Astra confirmó las llaves 3301–3304, el horno,
el circuito del anillo, el quemador y su paso, la puerta 3304 y el cofre
con Bright Sword y Red Gem de cobro único. Un scout llevó el barril
original de la superficie hasta `32598,32200,8` después de probar la
caída y recuperación con cuerda. Quedan la transferencia por la torre
hasta el circuito y la variante de dos anillos.
[Planes y pruebas](https://github.com/Javiieer/Tester-Bot-TFS-1.8/blob/codex/venore-quests/assets/qa/venore-outlaw-barrel.md)

**Iron Helmet.** Astra confirmó los seis objetos de la mochila, el
cobro único y el regreso. La carta sellada del OTBM carece de texto.
[Prueba en Astra](https://github.com/Javiieer/Tester-Bot-TFS-1.8/blob/codex/venore-quests/assets/qa/venore-iron-helmet.md)

**Isle of the Mists, parcial.** Astra comprobó el portal reservado
a druids, las dos esmeraldas de cobro único y la vuelta a Plains of
Havoc. Identificado el libro negro (Client ID 2821). Su contenedor exacto sigue pendiente. [Prueba en Astra](https://github.com/Javiieer/Tester-Bot-TFS-1.8/blob/codex/venore-quests/assets/qa/venore-isle-of-the-mists.md)

**Panpipe, en Jakundaf Desert.** Astra confirmó la llave 4055, la puerta, la
bolsa con Panpipes, Power Ring y dos Small Amethysts y la salida al templo
de Adrenius. [Prueba en Astra](https://github.com/Javiieer/Tester-Bot-TFS-1.8/blob/codex/venore-quests/assets/qa/venore-panpipe.md)

**Giant Smithhammer.** Astra confirmó la escalera del campamento, el martillo, el
Talon y los 100 gp, con los tres cobros únicos y regreso a la superficie.
[Prueba en Astra](https://github.com/Javiieer/Tester-Bot-TFS-1.8/blob/codex/venore-quests/assets/qa/venore-poh.md)

**Ornamented Shield.** Astra confirmó la bolsa de Krendorak con pala, pico y
Destroy Field, y probó la bolsa roja, el paso cooperativo y su cierre tras
retirar al ayudante. Con el paso cerrado, la cuerda y la reja llevan de vuelta
a la sala de dragones. Queda pendiente la variante hacia Necromant House. [Prueba en Astra](https://github.com/Javiieer/Tester-Bot-TFS-1.8/blob/codex/venore-quests/assets/qa/venore-poh-rewards.md)

**Power Bolts.** La pila de huesos UID 9224 en `32818,32283,8` quedó en el OTBM
ClientID y se verificó en NexaMap. Astra confirmó el libro con texto, los cinco Power Bolts y
doce Burst Arrows, la Two Handed Sword de los huesos y el cobro único. El
scout cruzó los dos portales y regresó con cuerda. [Prueba en Astra](https://github.com/Javiieer/Tester-Bot-TFS-1.8/blob/codex/venore-quests/assets/qa/venore-poh-rewards.md)

Rottin Wood (8.70), Thornfire (2011), Venore Daily Tasks y Goblin Merchant (9.80) son
posteriores a 8.60. [Rottin Wood](https://tibia.gg/en/wiki/update-8-70) · [Thornfire](https://tibia.gg/en/wiki/thornfire-world-change) · [Venore Daily Tasks](https://tibia.gg/en/wiki/venore-daily-tasks) · [Goblin Merchant](https://tibia.gg/en/wiki/goblin-merchant)

## Edron

23 de 23 fichas del bloque de Edron con la mecánica principal verificada en Astra.
[Ver conteo y fichas](Edron%208.60.md) · [Alcance de las pruebas](Auditoría%20de%20cobertura%208.60.md)

El primer lote combina el acceso desde el castillo con las cuevas clásicas.
Después de la península, conviene agrupar cinco quests de la cueva de
orcos porque comparten la entrada, la pala y la cuerda. Los recorridos de
Cyclopolis y Hero Cave quedan en un lote posterior.

| Orden | Zona y quests de 8.60 | Estado y siguiente comprobación |
| --- | --- | --- |
| 1 | Península de goblins · Edron Goblin Quest | Recorrido desde el castillo, dos cobros únicos y regreso con cuerda verificados en Astra. 258 pasos aprobados. [Ficha y recorrido](../quest-research/edron.md#edron-goblin-quest) |
| 2 | Cueva de orcos · Barbarian Axe, Berserker Treasure, Dark Armor, Poison Daggers y Shaman Treasure | Cinco quests verificadas. Palanca, seis cobros únicos y regreso a superficie en 775 pasos. [Ficha y coordenadas](../quest-research/edron.md#cueva-de-orcos--cinco-quests-verificadas) |
| 3 | Cyclopolis · Behemoth | Verificada en Astra. Destroy Field y palanca, cinco rocas, puerta probada al nivel 79 y 80, cuatro premios y regreso a superficie. [Ficha y evidencia](../quest-research/edron.md#behemoth-quest--cyclopolis) |
| 4 | Hero Cave · Demon Helmet y Annihilator | Demon Helmet verificada en una sesión de Astra, desde el cofre de la llave 6010 hasta el regreso con los tres premios. Annihilator verificada con cuatro scouts, combate, cuatro elecciones excluyentes y vuelta a superficie. [Demon Helmet](../quest-research/edron.md#demon-helmet-quest--hero-cave) · [Annihilator](../quest-research/edron.md#annihilator--hero-cave) |
| 5 | Hero Cave · Parchment Room, Adorned UH Rune, Double Hero, Ring y Wedding Ring | Cinco scouts verificaron el acceso, ocho cobros únicos y el regreso a superficie. Parchment Room pasó la prueba del pico y de los cuatro Demons. [Pruebas en Astra](../quest-research/edron.md#cinco-quests-de-hero-cave) |

## Después de Rookgaard

Tras validar Rookgaard, continuar con Senja como primera localidad pequeña.
Empezar por Alawar’s Vault y comprobar el acceso, la palanca, el paso y la
salida. Retomar Thais, Carlin, Venore, Kazordoon, Ab’Dendriel y Edron en
tandas posteriores.

Para reproducir la caja de Student Book, ejecutar `python tools/quest-audit/apply_student_book.py` desde el directorio del servidor. El parche verifica el SHA-256 del mapa convertido, guarda una copia `.student-book.bak` y reconoce el mapa que ya está actualizado. En un mapa editado en Nexa, colocar manualmente la caja 2473 con UID 64135 y el libro 7879 en `32097,32187,8`, después de verificar que el UID esté libre.
