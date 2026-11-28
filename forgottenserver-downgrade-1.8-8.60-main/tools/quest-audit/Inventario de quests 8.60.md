# Inventario y lista de cierre de quests — Mateuz TFS 1.8 / Tibia 8.60

El corte histórico es la actualización 8.60 del 30 de junio de 2010. El recuento global del 25 de noviembre de 2026 incorpora las pruebas de Griffin Shield, las tres ramas de Demona y Barbarian Outfits del día 26. Las fichas incorporan las pruebas posteriores cuando están documentadas.

**203 fichas en el inventario.** 25 con su mecánica central comprobada, 10 con avance comprobado, 50 con referencia local pendiente y 118 por ubicar en el servidor. El apéndice incluye eventos y grupos adicionales fuera de ese conteo.

Una casilla ☑ marca una mecánica terminada según la evidencia disponible. Para cadenas, la casilla se marca tras probar entrada, requisitos, estado, premio y salida. Los recorridos con teletransporte directo solo acreditan los pasos observados. Un storage de Alkurius es una referencia de investigación; el estado persistente definitivo se verifica en Mateuz.

Para cada prueba anotar coordenadas XYZ, AID/UID o NPC, personaje sin privilegios, resultado esperado y observado, archivo de evidencia y commit. Usar el OTBM convertido a Client ID, el items.otb de Mateuz y la instancia aislada. En recompensas únicas, comprobar inventario, segundo intento y persistencia al reiniciar. En quests repetibles, comprobar la política propia de la tarea.

La base de 202 entradas procede del índice histórico. Algunas fichas agrupan misiones o intercambio de objetos. Las fichas sin cruce local todavía requieren verificar su guía completa y el comportamiento de cada paso. El cruce local usa los registros de scripts, mapa y pruebas disponibles. Cuando el índice aporta el nombre pero falta una ficha local, la fila describe el trabajo de localización; su implementación y su recorrido siguen por verificar.

Durante la adaptación, cotejar requisitos, recorrido y premios con la guía de 8.60. Usar Alkurius para localizar AID, UID, posiciones y plantillas de ítems. Implementar cada paso con las herramientas y el estado persistente de Mateuz. Dejar fuera los NPC propios de Alkurius, sus sistemas globales, los atajos y los premios agregados que queden fuera de la referencia histórica.

[Índice histórico 8.60](https://tibia-wiki.com/8.60/en/quests) · [Correcciones históricas de misiones](https://www.tibia.com/news/?id=1235&subtopic=newsarchive) · [Anuncio oficial de 8.60](https://www.tibia.com/news/?id=1387&subtopic=newsarchive) · [Catálogo local](resultados/catalogo.csv) · [Disparadores y coordenadas](resultados/disparadores.csv)

## Cierre prioritario

- Senja y Triangle Tower ya tienen pruebas parciales. Hacer recorridos a pie y confirmar los accesos antes de cerrar.
- Desert Dungeon requiere cuatro vocaciones conectadas. Demon Helmet necesita recuperar el requisito de llave 6010 y las dos placas cooperativas.
- Parchment Room necesita probar el uso de su llave. Annihilator requiere una ronda con cuatro jugadores normales.
- Mantener Crocodiles pendiente hasta verificar el disparador del jefe, el contador y el flujo en Mateuz.

## Resultado del repaso automatizado

- El mapa coincidió con 63 enlaces de recompensa, palanca, gremio y
  tutorial en la revisión previa a Fanfare. La adaptación de Fanfare
  añade dos cofres con UID y posición cotejados en el OTBM.
- Compilar 1.139 archivos Lua de NPC, acciones y quests adaptadas
  no arrojó errores de sintaxis. La batería de recompensas comprobó
  37 objetos en 18 grupos con inventario lleno, reintento, segundo
  cobro y dos jugadores separados.
- En la copia aislada de Mateuz se comprobó el arranque con las correcciones
  publicadas, las palancas, los cierres de puertas y el cobro único de cinco
  premios de Triangle Tower, Folda y White Raven Monastery. Los recorridos
  pendientes con un personaje normal se detallan en las tablas.

**Torch Quest.** Astra confirmó la ruta de ida y vuelta, el muro, la palanca y la recompensa de cobro único. Esta ficha adicional se sigue en la lista por ciudad. [Prueba en Astra](../quest-research/rookgaard-ronda-2026-11-25.md)

**Rat Quest.** Seymour pagó 2 gp por el cadáver fresco cazado en Astra y 4 gp por un lote de dos. Es una ficha adicional del seguimiento por ciudad. [Prueba en Astra](../quest-research/academia-rat-y-short-sword.md#rat-quest)

## Lista por quest

### Completada · 25

| Marca | Quest | Cruce local | Qué verificar o cerrar |
| --- | --- | --- | --- |
| ☑ | Fanfare Quest | Bone Key 3520 en `32376,31802,7` (UID 50031) y Fanfare en `32390,31769,9` (UID 2282). [Prueba en Astra](../quest-research/fanfare-astra.md) | Astra confirmó el recorrido desde el puerto, la puerta con llave, ambos cobros únicos y el regreso con cuerda. |
| ☑ | The Exterminator Quest | Padreia cerca de `32302,31814,7` y estanque AID 4207 en `32306,31821–31822,9`. [Prueba en Astra](../quest-research/exterminator-astra.md) | Astra confirmó la ida y el regreso, el frasco utilizado, las etapas del diario y la entrega única de las cuatro gemas. |
| ☑ | Tower Defence Quest | Bunny, Thanita y la cueva de Femor Hills. Cama en `32606,31756,9` junto a la puerta del Goblin Leader. [Prueba en Astra](../quest-research/tower-defence-astra.md) | Astra confirmó el recorrido individual y el cobro único de 50 flechas de cada tipo con la contraseña registrada en el diario. |
| ☑ | Power Ring Quest | UID 50046 en `32599,31776,9` y UID 50047 en `32601,31776,9`. [Prueba en Astra](../quest-research/power-ring-astra.md) | El plan JSON confirmó la ida y vuelta con cuerda, los dos premios y el rechazo del segundo cobro en cada caja. |
| ☑ | Griffin Shield Quest | Palanca en `32528,31724,10` y premios UID 9131–9133 en el piso 15. [Prueba en Astra](../quest-research/griffin-shield-astra.md) | Astra confirmó la entrada, el nivel mínimo, los tres cobros únicos y los regresos con bot de nivel 30 y de nivel 240. |
| ☑ | Crystal Wand Quest | Cofres UID 9144 y 9143 en `32479,31611,15` y `32481,31611,15`. [Prueba en Astra](../quest-research/demona-treasures-astra.md) | Astra confirmó la varita, la bolsa con emblema y pergamino legible, el cobro único y la salida de Demona. |
| ☑ | Demona Ring Quest | Cofres UID 64137 y 64132 en `32504,31596,14` y `32515,31596,14`. [Prueba en Astra](../quest-research/demona-treasures-astra.md) | Astra confirmó ambos anillos, su cobro único, los cambios de piso y la salida. |
| ☑ | Purple Tome Quest | Estanterías UID 9188, 9201 y 9200 en el piso 15 de Demona. [Prueba en Astra](../quest-research/demona-treasures-astra.md) | Astra confirmó el cobro único de los dos mapas y del tomo, y el regreso a superficie. |
| ☑ | Barbarian Outfits Quest | Bron en `32366,31628,7` y Ajax en `32417,31583,7`. [Prueba en Astra](../quest-research/barbarian-outfits-astra.md) | Ambos complementos, consumo de los materiales, dos temporizadores y logro registrados. Los materiales se suministraron en QA. |
| ☑ | Captain Iglues Treasure Quest | UID 64118 en `32039,32121,13` y cofre diario en `32038,32121,13`. [Prueba en Astra](../quest-research/captain-iglues-astra.md) | Astra comprobó la torre, el cruce del gas, el cobro único de 2 Salmon y el regreso a Amber. El canje consumió un salmón y enseñó `pixo`. |
| ☑ | Combat Knife Quest | Cofre UID 64119 en `32102,32235,8`. [Ficha](../quest-research/tesoros-rookgaard.md) | Astra confirmó entrega y bloqueo del segundo cobro. El explorador llegó por teletransporte. |
| ☑ | Doublet Quest | Grupo «doublet» (Rookgaard), 1 sitio. Punto: 32084,32181,8. [Ficha](../quest-research/rookgaard.md) | Mecánica cerrada en Astra: usar la tabla de Rookgaard y verificar el bloqueo del segundo cobro. |
| ☑ | Pick Quest | Small Axe en `31974,32220,8` y Al Dee en `32063,32180,7`. [Ficha](../quest-research/pick.md) | Astra verificó la recogida del hacha y su canje por el pico. El explorador usó teletransporte entre ambos puntos. |
| ☑ | Rapier Quest | Cofre UID 64120 en `32099,32198,9`. [Ficha](../quest-research/tesoros-rookgaard.md) | Astra confirmó entrega y bloqueo del segundo cobro. El explorador llegó por teletransporte. |
| ☑ | Dragon Corpse Quest | Cuerpo UID 64122 en `32179,32224,9`. [Prueba en Astra](../quest-research/rookgaard-ronda-2026-11-25.md) | Astra confirmó pala, guadaña en el corredor norte, viaje desde el agujero de Bear Cave al cuerpo y regreso. La bolsa tenía Copper Shield y Legion Helmet y el segundo cobro se rechazó. |
| ☑ | Student Book Quest | Caja 2473 UID 64135 y libro 7879 en `32097,32187,8`. [Prueba en Astra](../quest-research/rookgaard-ronda-2026-11-25.md) | Astra confirmó ida y vuelta, entrega única, rechazo con 6 oz y reintento exitoso al recuperar capacidad. |
| ☑ | Studded Shield Quest | Grupo «banana» (Rookgaard), 1 sitio. Punto: 32172,32169,7. [Ficha](../quest-research/rookgaard.md) | Mecánica cerrada en Astra: la palmera entrega banana una vez y Willie la acepta a cambio del escudo. |
| ☑ | Small Health Potion Quest | Billy en `32040,32205,7`. [Registro de Astra](../quest-research/goblin-temple-y-billy.md) | Astra comprobó el canje de la Pan de Goblin Temple, la conservación sin capacidad, el reintento, la segunda sartén y el rechazo sin sartén. |
| ☑ | Goblin Temple Quest | UIDs 64123 y 64124 en `31973,32209,12` y `31977,32209,12`. [Registro de Astra](../quest-research/goblin-temple-y-billy.md) | Astra verificó la ida y vuelta, la pala, la cuerda y el cobro único de ambas bolsas. |
| ☑ | Studded Legs Quest | Wasp Tower, UID 64131 en `32005,32139,3`, y Lee’Delle en `32024,32196,7`. [Prueba en Astra](../quest-research/rookgaard.md#studded-legs) | Astra verificó cuatro subidas con cuerda, el regreso, la entrega única de Honey Flower y su canje por Studded Legs, con rechazo y reintento tras falta de capacidad. |
| ☑ | Short Sword Quest | Cofre UID 64130 en `32171,32197,7` y Amber en `32103,32182,8`. [Prueba en Astra](../quest-research/academia-rat-y-short-sword.md#short-sword-quest) | Astra confirmó el cobro único, el recorrido a pie del muelle a la Academia y el canje con el mismo personaje. Pasó el reintento tras liberar capacidad. |
| ☑ | Bear Room Quest | AID 5638 y 4601 con UIDs 64113–64116. [Prueba en Astra](../quest-research/bear-room-y-present-astra.md#bear-room-quest) | Astra confirmó pico, llave 4601, puerta, palanca, tres cofres, ambas salidas y bloqueo tras reinicio. |
| ☑ | Present Quest | Cofre UID 64117 en 32149,32105,11 y Seymour en la Academia. [Prueba en Astra](../quest-research/bear-room-y-present-astra.md#present-quest) | Astra confirmó el contenido, el regreso con el regalo, el rechazo por capacidad y el canje tras liberar espacio. |
| ☑ | Katana Quest | Tumba 32151,32150,7 y cuerpos UID 64110–64112. [Prueba en Astra](../quest-research/katana.md#recorrido-completo-y-persistencia) | Astra confirmó pala, cuerda, llave 4603, palanca 5637, Katana, Viking Helmet, retorno a la superficie y cobro único tras reiniciar. |
| ☑ | Minotaur Hell Quest | UIDs 64125–64127. [Prueba en Astra](../quest-research/minotaur-hell-astra.md) | Astra recorrió el puente, Wolf Maze y la sala final, volvió vivo con los tres premios y comprobó el cobro único tras reiniciar. |

### Parcial · 10

| Marca | Quest | Cruce local | Qué verificar o cerrar |
| --- | --- | --- | --- |
| ☑ | Alawar's Vault Quest | Carlin, Senja y Folda. Palanca AID 4210 en `32180,31633,8`. [Ficha](../quest-research/alawar.md) | Se verificaron en Astra la ida, los requisitos, los cobros únicos y la vuelta de ambas rutas. La ruta larga se completó de Carlin a Folda y de vuelta por Senja con un solo scout. |
| ☐ | Annihilator | Grupo «annihilator» (Edron), 2 sitios. Punto: 33216,31671,13. [Ficha](../quest-research/desert-y-persistencia.md) | Probar cuatro jugadores sin privilegios, requisitos, palanca, demonios, escape y elección excluyente entre los cuatro cofres. Existe evidencia del cobro de Magic Sword. |
| ☑ | Behemoth Quest | Cyclopolis. Palanca UID 2007 en `33290,31715,12`. [Pruebas en Astra](../quest-research/edron.md#behemoth-quest--cyclopolis) | Fuego y palanca, cinco rocas, rechazo a nivel 79 y paso a nivel 80, cuatro cobros únicos y regreso a superficie. |
| ☑ | Black Knight Quest | Villa Scapula, Venore. Llave 5010 en `32800,31959,7` y `32813,31964,7`. [Prueba en Astra](https://github.com/Javiieer/Tester-Bot-TFS-1.8/blob/codex/venore-quests/assets/qa/venore-black-knight.md) | Acceso, combate, Crown Shield y Crown Armor de cobro único, y vuelta a Venore comprobados. |
| ☐ | Demon Helmet Quest | Hero Cave. Palanca UID 2005 en `33330,31574,15`. [Pruebas en Astra](../quest-research/edron.md#demon-helmet-quest--hero-cave) | Puerta al nivel 100, palanca, tres cofres únicos, portal de salida y regreso a superficie. Pendientes la llave 6010 y el paso cooperativo de 8.60. |
| ☐ | The Desert Dungeon Quest | Grupo «The Desert Dungeon» (Desert), 1 sitio. Punto: 32673,32086,8. [Ficha](../quest-research/desert-y-persistencia.md) | Reunir cuatro jugadores reales de nivel y vocación válidos con sus ofrendas. Probar traslado, ambos cofres, salida y rechazo con una ofrenda faltante. |
| ☐ | Parchment Room Quest | Grupo «Parchment Room» (Edron), 1 sitio. Punto: 33063,31624,15. [Ficha](../quest-research/edron.md) | Disparar la trampa en vivo, observar los cuatro monstruos y localizar/probar la puerta que consume la llave AID 6010. |
| ☑ | Plate Armor Quest | Ghostship, ruta Venore a Darashia. Ataúd AID 5556 en `33327,32182,7`. [Prueba en Astra](https://github.com/Javiieer/Tester-Bot-TFS-1.8/blob/codex/venore-quests/assets/qa/venore-plate-armor.md) | Abordaje aleatorio, cobro único de Plate Armor y salida a Darashia comprobados con un solo scout. |
| ☐ | Triangle Tower Quest | Grupo «Triangle Tower» (Desert), 1 sitio. Punto: 32573,32121,7. [Ficha](../quest-research/pasajes-clasicos.md) | Recorrer la entrada, accionar la palanca y subir hasta el cofre sin teletransporte. Verificar las tres piezas guardadas. |
| ☑ | The White Raven Monastery Quest | Carlin y Ghostlands. Family Brooch UID 2286 y cadáver de Fugio UID 51003. [Pruebas en Astra](../quest-research/white-raven-astra.md) | Acceso, puertas consagradas, cruce asistido de los muros, mochila de cobro único, Blessed Ankh y regreso a Carlin verificados por etapas. |

### Referenciada · 50

| Marca | Quest | Cruce local | Qué verificar o cerrar |
| --- | --- | --- | --- |
| ☐ | A Father's Burden Quest | Grupo «A Father's Burden» (Farmine), storage de origen 50203 | Validar la serie de encargos de Jack y las nueve etapas del diario local. Probar que los objetos de cada entrega avanzan solo la etapa correspondiente. |
| ☐ | An Uneasy Alliance | Grupo «An Uneasy Alliance Quest», storage de origen 45220 | Identificar en la guía el primer paso y el cierre de esta entrada; localizar el NPC u objeto en Nexa y registrar una prueba de extremo a extremo. La referencia enumera 1 misiones. Referencia para la búsqueda: Tome of Knowledge. |
| ☐ | The Ancient Tombs Quest | Grupo «The Ancient Tombs» (Ankrahmun), storage de origen 12100, 199 sitios. Punto: 33006,32563,13 | Revisar cada tumba, sacrificios, jefes, piezas de Helmet of the Ancients y ensamblaje con verificación de regreso. |
| ☐ | The Ape City | Grupo «The Ape City» (Port Hope), storage de origen 12120, 10 sitios. Punto: 32756,32494,11 | Verificar las misiones de Hairycles en orden, puertas y desbloqueo de niveles de Banuta, diario y recompensa. |
| ☐ | Assassin Outfits Quest | Grupo «assassin outfit» | Ubicar al NPC de este atuendo, validar cada complemento, sus insumos y la aplicación del look para ambos sexos. Referencia para la búsqueda: Assassin Outfit. |
| ☐ | Barbarian Arena Quest | Grupo «svargrond arena», 16 sitios. Punto: 32167,31104,7 | Probar Greenhorn, Scrapper y Warlord por separado, entradas, los diez combates por dificultad, abandono y premios. |
| ☐ | Barbarian Test Quest | Grupo «Barbarian Test Quest» (Svargrond), storage de origen 12190, 1 sitio. Punto: 32201,31154,7 | Probar la secuencia de hidromiel, oso y mamut con los NPC, diario y permiso de acceso posterior. |
| ☐ | Beggar Outfits Quest | Grupo «beggar outfit quest» (Outfits) | Ubicar al NPC de este atuendo, validar cada complemento, sus insumos y la aplicación del look para ambos sexos. Referencia para la búsqueda: Beggar Outfit. |
| ☐ | Children of the Revolution Quest | Grupo «Children of the Revolution» (Farmine), storage de origen 12300, 15 sitios. Punto: 33177,31193,7 | Verificar misiones en orden con Zalamon, puertas, envenenamiento, infiltración, regreso y diario. |
| ☐ | The Demon Oak Quest | Grupo «demon oak» (POH), 11 sitios. Punto: 32702,32350,7 | Probar el requisito de la caza de demonios, el acceso con el Holy Icon, la bendición del hacha con el NPC, los golpes por casilla y la selección final. |
| ☐ | Devil Helmet Quest | Grupo «devil helmet» (Thais), 2 sitios. Punto: 32468,32119,14 | Vincular la palanca y el disparador de alcantarilla a sus casillas, luego recorrer el acceso y comprobar los cofres. |
| ☐ | The Djinn War - Efreet Faction | Grupo «The Djinn War - Efreet Faction», storage de origen 51120 | Probar inscripción con la facción verde, exclusión de la azul, misiones, diario y apertura del comercio. |
| ☐ | The Djinn War - Marid Faction | Grupo «The Djinn War - Marid Faction» (Ankrahmun), storage de origen 51110, 1 sitio. Punto: 33109,32530,3 | Probar inscripción con la facción azul, exclusión de la verde, misiones, diario y apertura del comercio. |
| ☐ | Draconia Quest | Grupo «Draconia» (Ab'Dendriel), 8 sitios. Punto: 32792,31579,7 | Revisar paredes, caídas y ruta de escape; verificar acceso y premios antes de permitir la salida. |
| ☐ | Dreamer's Challenge Quest | Grupo «dreamer challenge» (Venore), 82 sitios. Punto: 32675,31974,15 | Reconstruir el orden de acertijos, relojes, portales, documentos y elección de facción; validar salida y progreso de cada rama. |
| ☐ | Druid Outfits Quest | Grupo «druid outfit» (Outfits) | Ubicar al NPC de este atuendo, validar cada complemento, sus insumos y la aplicación del look para ambos sexos. Referencia para la búsqueda: Druid Outfit - Addon 1. |
| ☐ | Elemental Spheres Quest | Grupo «elemental spheres» (Edron), 2 sitios. Punto: 33180,32197,13 | Probar las cuatro vocaciones, suelos, máquinas, invocaciones y salidas. Verificar un premio por vocación y rechazo de la combinación incorrecta. |
| ☐ | The Explorer Society Quest | Grupo «The Explorer Society» (Tibia), storage de origen 90, 10 sitios. Punto: 31939,32771,13 | Probar inscripción, misiones, rangos, muestras y permisos de viaje con el diario activo. |
| ☐ | The Hidden City of Beregar Quest | Grupo «The Hidden City of Beregar» (Yalahar), storage de origen 12600, 19 sitios. Punto: 32548,31408,11 | Revisar Goblin Merchant, accesos, rescate y permisos de la ciudad; comprobar cada entrega y recompensa. |
| ☐ | Hot Cuisine Quest | Grupo «Hot Cuisine» (Ankrahmun), storage de origen 50022 | Verificar a Jean Pierre, disponibilidad estacional, recetas 8.60, cantidades, libro y entrega de platos. |
| ☐ | Hunter Outfits Quest | Grupo «hunter outfit» (Outfits), 1 sitio. Punto: 32406,32794,9 | Ubicar al NPC de este atuendo, validar cada complemento, sus insumos y la aplicación del look para ambos sexos. Referencia para la búsqueda: Hunter Outfit - Addon 1. |
| ☐ | The Ice Islands | Grupo «The Ice Islands Quest» (Svargrond), storage de origen 12200, 5 sitios. Punto: 32303,31081,7 | Probar las misiones de Svargrond, Chakoya, Nibelor y Formorgar en orden; verificar permisos, diario y regreso. |
| ☐ | In Service of Yalahar Quest | Grupo «In Service of Yalahar» (Yalahar), storage de origen 12240, 31 sitios. Punto: 32682,31242,6 | Verificar las misiones de Azerus y la elección de facción, entrada a zonas, combate final, recompensa excluyente y diario. |
| ☐ | The Inquisition Quest | Grupo «The Inquisition» (Tibia), storage de origen 12160, 49 sitios. Punto: 32314,32245,9 | Verificar acceso con Henricus, salas y jefes en orden, destinos de portales, premios, diario y outfit. |
| ☐ | Iron Helmet Quest | Plains of Havoc. Cadáver UID 9180 en `32769,32225,7`. [Prueba en Astra](https://github.com/Javiieer/Tester-Bot-TFS-1.8/blob/codex/venore-quests/assets/qa/venore-iron-helmet.md) | Mochila completa, cobro único y regreso verificados en 54 pasos. Queda pendiente el texto histórico de la carta sellada. |
| ☐ | The Isle of Evil Quest | Grupo «evil island» (Kazordoon) | Probar inicio con Rapanaio, transporte, encuentros, recompensa y vuelta al punto de partida. |
| ☐ | Killing in the Name of... Quest | Grupo «killinginthenameof», 7 sitios. Punto: 32992,31443,7. [Ficha](../quest-research/cocodrilos.md) | Desglosar las tareas elegibles en 8.60. Revisar inscripción, contadores, reportes, puntos y acceso a jefes. Crocodiles y The Snapper quedan pendientes; ver ficha propia. |
| ☐ | Koshei the Deathless Quest | Grupo «koshei amulet» (Darashia) | Verificar fragmentos del amuleto, ensamblaje, ingreso a la tumba y uso sobre el jefe antes del cobro. |
| ☐ | Life Ring Quest | Grupo «Life Ring» (Thais), 2 sitios. Punto: 32413,32230,10 | Ubicar la fuente de la recompensa de esta entrada y cotejar su Client ID; probar requisito, entrega y segundo intento. Referencia para la búsqueda: Dragon Necklace. |
| ☐ | Machinery of War Quest | Grupo «Machinery of War» (Thais), 2 sitios. Punto: 32974,31773,8 | Revisar NPC y encargos, objetivos de campo, devolución de materiales y estados intermedios del diario. |
| ☐ | The New Frontier Quest | Grupo «The New Frontier» (Farmine), storage de origen 12130, 42 sitios. Punto: 32383,32199,9 | Validar acceso a Zao, misiones de Ongulf, Chazorai, combate de misión y permisos para las cadenas posteriores. |
| ☐ | Oriental Outfits Quest | Grupo «Oriental Outfits» (Outfits) | Ubicar al NPC de este atuendo, validar cada complemento, sus insumos y la aplicación del look para ambos sexos. Referencia para la búsqueda: Oriental Outfit - Addon 1. |
| ☐ | The Outlaw Camp Quest | Parcial. Llaves, horno, circuito, traslado del barril al piso 8, puerta 3304 y cobro único de Bright Sword y Red Gem verificados por tramos en Astra. [Planes y pruebas](https://github.com/Javiieer/Tester-Bot-TFS-1.8/blob/codex/venore-quests/assets/qa/venore-outlaw-barrel.md) | Quedan la transferencia por la torre desde `32598,32200,8` hasta el circuito y la variante de dos anillos. |
| ☐ | The Paradox Tower Quest | Grupo «paradox tower» (Kazordoon), 10 sitios. Punto: 32478,31904,3 | Probar acceso, pruebas y acertijos de la torre, elección de cofres y salida tras un error. |
| ☐ | The Pits of Inferno Quest | Grupo «pits of inferno» (POH), 141 sitios. Punto: 32717,32381,13 | Revisar palancas, sellos y tronos de cada rama, salida de rescate, premio limitado y reingreso. |
| ☐ | The Postman Missions Quest | Grupo «The Postman Missions» (Tibia), storage de origen 12450 | Ensayar cada entrega con Kevin, progreso persistente y permisos finales de correo y viaje. |
| ☑ | The Queen of the Banshees Quest | Ghostlands e Isle of the Kings (Carlin). Boca del acceso en `32223,31860,7`. | Un solo scout completó los sellos, el beso, el regreso por Ghostlands, las puertas, los seis cobros únicos y la salida en Astra. [Pruebas](../quest-research/banshees-astra.md) |
| ☐ | Sam's Old Backpack Quest | Grupo «Sam's Old Backpack» (Venore), storage de origen 330, 1 sitio. Punto: 32455,31967,14 | Confirmar el objeto de inicio, obtención en Orc Fortress, entrega a Sam y canje final con el NPC correspondiente. |
| ☐ | Sea of Light Quest | Grupo «Sea of Light» (Edron), storage de origen 50250 | Confirmar el encargo de Spectulus, sus objetos, estados del diario y entrega final con un personaje nuevo. |
| ☐ | Secret Service Quest | Grupo «Secret Service» (Tibia), storage de origen 12550, 2 sitios. Punto: 32576,31862,14 | Probar el inicio y cierre de cada organización, exclusiones, pruebas, paquete final y repetición. |
| ☐ | The Shattered Isles Quest | Grupo «The Shattered Isles», storage de origen 12700, 1 sitio. Punto: 31919,32600,10 | Probar permisos de viaje, misiones de Liberty Bay, acceso a islas y entrega del anillo a Eleonore. |
| ☐ | Steal From Thieves Quest | Grupo «Steal From Thieves» (Ankrahmun), 1 sitio. Punto: 33131,32661,7 | Identificar en la guía el primer paso y el cierre de esta entrada; localizar el NPC u objeto en Nexa y registrar una prueba de extremo a extremo. Referencia para la búsqueda: Brown Mushroom. |
| ☐ | Thais Lighthouse Quest | Grupo «Thais Lighthouse» (Thais), 2 sitios. Punto: 32225,32285,10 | Revisar acceso a la planta superior y al subsuelo, NPC relacionado, mecanismos y premio. |
| ☐ | The Thieves Guild Quest | Grupo «The Thieves Guild» (Tibia), storage de origen 12501, 3 sitios. Punto: 32337,31814,6 | Validar inicio, robos en orden, puertas y objetos de misión; revisar entrega, diario y recompensas. |
| ☐ | The Travelling Trader Quest | Grupo «The Travelling Trader Quest» (Tibia), storage de origen 51201, 1 sitio. Punto: 32660,32192,8 | Probar cada NPC y encargo de Rashid, calendario, acceso al comercio y cierre del diario. |
| ☐ | The Ultimate Booze Quest | Grupo «The Ultimate Booze» (Kazordoon) | Revisar ingredientes, cantidades, NPC y estados del encargo, incluido rechazo si falta un componente. |
| ☐ | Unnatural Selection Quest | Grupo «Unnatural Selection» (Farmine), storage de origen 12330, 21 sitios. Punto: 32236,31096,2 | Probar inicio con el NPC de misión, objetivos, marcas, retorno y diario. |
| ☐ | Waterfall Quest | Grupo «waterfall», 4 sitios. Punto: 32966,32626,5 | Ubicar la entrada y destino de esta ruta; comprobar el acceso, los objetos de premio y la salida con un personaje normal. Referencia para la búsqueda: Dwarven Ring. |
| ☐ | What a Foolish Quest | Grupo «What a foolish Quest» (Tibia), storage de origen 3900 | Identificar en la guía el primer paso y el cierre de esta entrada; localizar el NPC u objeto en Nexa y registrar una prueba de extremo a extremo. La referencia enumera 12 misiones. Referencia para la búsqueda: Jester Outfit. |
| ☐ | Wrath of the Emperor Quest | Grupo «Wrath of the Emperor» (Farmine), storage de origen 12350, 80 sitios. Punto: 32801,32641,15 | Probar la cadena de Zao desde prerrequisitos, misiones y accesos hasta jefes, cobro y cierre del diario. |

### Por localizar · 118

| Marca | Quest | Cruce local | Qué verificar o cerrar |
| --- | --- | --- | --- |
| ☐ | Adorned UH Rune Quest | Sin cruce en el inventario actual | Ubicar la fuente de la recompensa de esta entrada y cotejar su Client ID; probar requisito, entrega y segundo intento. Referencia para la búsqueda: Silver Rune Emblem (Ultimate Healing). |
| ☐ | Against the Spider Cult Quest | Sin cruce en el inventario actual | Identificar en la guía el primer paso y el cierre de esta entrada; localizar el NPC u objeto en Nexa y registrar una prueba de extremo a extremo. Referencia para la búsqueda: Terra Amulet. |
| ☐ | An Interest In Botany Quest | Sin cruce en el inventario actual | Identificar en la guía el primer paso y el cierre de esta entrada; localizar el NPC u objeto en Nexa y registrar una prueba de extremo a extremo. Referencia para la búsqueda: Sedge Hat. |
| ☐ | Arito's Task Quest | Sin cruce en el inventario actual | Identificar en la guía el primer paso y el cierre de esta entrada; localizar el NPC u objeto en Nexa y registrar una prueba de extremo a extremo. Referencia para la búsqueda: Platinum Coin. |
| ☑ | Barbarian Axe Quest | Edron Orc Cave. UID 9147 y 9146 en `33184–33185,31945,11`. [Prueba en Astra](https://github.com/Javiieer/Tester-Bot-TFS-1.8/blob/codex/venore-quests/assets/qa/edron-orc-cave.md) | Barbarian Axe y Scimitar de cobro único y regreso con cuerda. |
| ☐ | Battle Axe Quest | Sin cruce en el inventario actual | Ubicar la fuente de la recompensa de esta entrada y cotejar su Client ID; probar requisito, entrega y segundo intento. Referencia para la búsqueda: Battle Axe. |
| ☐ | Berserk Potion Quest | Sin cruce en el inventario actual | Ubicar la fuente de la recompensa de esta entrada y cotejar su Client ID; probar requisito, entrega y segundo intento. Referencia para la búsqueda: Berserk Potion. |
| ☑ | Berserker Treasure Quest | Edron Orc Cave. UID 50041 en `33199,31923,11`. [Prueba en Astra](https://github.com/Javiieer/Tester-Bot-TFS-1.8/blob/codex/venore-quests/assets/qa/edron-orc-cave.md) | Bolsa con 3 White Pearls y 175 gp, cobro único y regreso. |
| ☐ | The Blessed Stake Quest | Sin cruce en el inventario actual | Identificar en la guía el primer paso y el cierre de esta entrada; localizar el NPC u objeto en Nexa y registrar una prueba de extremo a extremo. Referencia para la búsqueda: Blessed Wooden Stake. |
| ☐ | Blood Brothers Quest | Sin cruce en el inventario actual | Probar toda la cadena de Yalahar, acceso a Vengoth, mecanismos, condes y recompensa del diario. |
| ☑ | Blood Herb Quest | Green Claw Swamp. Árbol UID 50032 en `32769,31968,7` y Wyda. [Prueba en Astra](https://github.com/Javiieer/Tester-Bot-TFS-1.8/blob/codex/venore-quests/assets/qa/venore-green-claw.md) | Machete, pala, premio único y canje opcional por Witchesbroom. |
| ☐ | Braindeath Quest | Sin cruce en el inventario actual | Identificar en la guía el primer paso y el cierre de esta entrada; localizar el NPC u objeto en Nexa y registrar una prueba de extremo a extremo. Referencia para la búsqueda: Great Health Potion. |
| ☐ | Brotherhood Outfits Quest | Sin cruce en el inventario actual | Ubicar al NPC de este atuendo, validar cada complemento, sus insumos y la aplicación del look para ambos sexos. |
| ☐ | Circle Room Quest | Sin cruce en el inventario actual | Ubicar la entrada y destino de esta ruta; comprobar el acceso, los objetos de premio y la salida con un personaje normal. Referencia para la búsqueda: Dwarven Axe. |
| ☐ | Citizen Outfits Quest | Sin cruce en el inventario actual | Ubicar al NPC de este atuendo, validar cada complemento, sus insumos y la aplicación del look para ambos sexos. Referencia para la búsqueda: Citizen Outfit - Addon 1. |
| ☐ | Citizen Outfits Quest on Rook | Sin cruce en el inventario actual | Ubicar al NPC de este atuendo, validar cada complemento, sus insumos y la aplicación del look para ambos sexos. |
| ☐ | Crusader Helmet Quest | Sin cruce en el inventario actual | Ubicar la fuente de la recompensa de esta entrada y cotejar su Client ID; probar requisito, entrega y segundo intento. Referencia para la búsqueda: Crusader Helmet. |
| ☐ | Darashia Dragon Quest | Sin cruce en el inventario actual | Ubicar la entrada y destino de esta ruta; comprobar el acceso, los objetos de premio y la salida con un personaje normal. Referencia para la búsqueda: Life Ring. |
| ☑ | Dark Armor Quest | Edron Orc Cave. Cadáver original UID 50126 en `33178,31870,12`. [Prueba en Astra](https://github.com/Javiieer/Tester-Bot-TFS-1.8/blob/codex/venore-quests/assets/qa/edron-orc-cave.md) | Descenso al foso, Dark Armor de cobro único y salida por la rampa y con cuerda. |
| ☐ | Dead Archer Quest | Sin cruce en el inventario actual | Identificar en la guía el primer paso y el cierre de esta entrada; localizar el NPC u objeto en Nexa y registrar una prueba de extremo a extremo. Referencia para la búsqueda: Bow. |
| ☐ | Deeper Fibula Quest | Sin cruce en el inventario actual | Identificar en la guía el primer paso y el cierre de esta entrada; localizar el NPC u objeto en Nexa y registrar una prueba de extremo a extremo. Referencia para la búsqueda: Dwarven Ring. |
| ☐ | Double Hero Quest | Sin cruce en el inventario actual | Identificar en la guía el primer paso y el cierre de esta entrada; localizar el NPC u objeto en Nexa y registrar una prueba de extremo a extremo. Referencia para la búsqueda: Club Ring. |
| ☑ | Dragon Tower Quest | Shadowthorn. Cofres UIDs 50072 y 50073 en `33072,32169,2` y `33078,32169,2`. [Prueba en Astra](https://github.com/Javiieer/Tester-Bot-TFS-1.8/blob/codex/venore-quests/assets/qa/venore-dragon-tower.md) | Subida, dos bolsas de cobro único y regreso con todos los premios de 8.60. |
| ☐ | Druid Outfits Quest on Rook | Sin cruce en el inventario actual | Ubicar al NPC de este atuendo, validar cada complemento, sus insumos y la aplicación del look para ambos sexos. |
| ☑ | Edron Goblin Quest | Cofres UID 9215 y 9216 en `33095,31801,10` y `33095,31800,10`. [Prueba en Astra](https://github.com/Javiieer/Tester-Bot-TFS-1.8/blob/codex/venore-quests/assets/qa/edron-goblin.md) | Desde el castillo, túnel por el piso 11, tres descensos en la cueva, Steel Shield y Silver Amulet de cobro único y regreso con cuerda. 258 pasos aprobados. |
| ☐ | Elephant Tusk Quest | Sin cruce en el inventario actual | Ubicar la fuente de la recompensa de esta entrada y cotejar su Client ID; probar requisito, entrega y segundo intento. |
| ☐ | Elvenbane Quest | Sin cruce en el inventario actual | Identificar en la guía el primer paso y el cierre de esta entrada; localizar el NPC u objeto en Nexa y registrar una prueba de extremo a extremo. Referencia para la búsqueda: Blank Rune. |
| ☐ | Emperor's Cookies Quest | Sin cruce en el inventario actual | Identificar en la guía el primer paso y el cierre de esta entrada; localizar el NPC u objeto en Nexa y registrar una prueba de extremo a extremo. Referencia para la búsqueda: Bag. |
| ☐ | Exchange Quests | Sin cruce en el inventario actual | Desglosar los intercambios históricos por NPC; probar insumo, cantidad, recompensa y si cada intercambio es repetible. |
| ☐ | Explorer Brooch Quest | Sin cruce en el inventario actual | Ubicar la fuente de la recompensa de esta entrada y cotejar su Client ID; probar requisito, entrega y segundo intento. Referencia para la búsqueda: Explorer Brooch. |
| ☐ | Fire Axe Quest | Sin cruce en el inventario actual | Ubicar la fuente de la recompensa de esta entrada y cotejar su Client ID; probar requisito, entrega y segundo intento. Referencia para la búsqueda: Dragon Necklace. |
| ☐ | Fishing Box Quest | Sin cruce en el inventario actual | Identificar en la guía el primer paso y el cierre de esta entrada; localizar el NPC u objeto en Nexa y registrar una prueba de extremo a extremo. Referencia para la búsqueda: Green Perch. |
| ☐ | Formorgar Mines Quest | Sin cruce en el inventario actual | Confirmar qué misiones de The Ice Islands comparten esta entrada y probar descenso, puertas y regreso. |
| ☐ | Formorgar Mines Hoist Quest | Sin cruce en el inventario actual | Revisar el elevador, niveles de origen y destino, condición de acceso y retorno. |
| ☐ | Frost Dragon Quest | Sin cruce en el inventario actual | Ubicar la entrada y destino de esta ruta; comprobar el acceso, los objetos de premio y la salida con un personaje normal. Referencia para la búsqueda: Bullseye Potion. |
| ☐ | Geomancer Quest | Sin cruce en el inventario actual | Identificar en la guía el primer paso y el cierre de esta entrada; localizar el NPC u objeto en Nexa y registrar una prueba de extremo a extremo. Referencia para la búsqueda: Dwarven Ring. |
| ☐ | Ghoul Room Quest | Sin cruce en el inventario actual | Ubicar la entrada y destino de esta ruta; comprobar el acceso, los objetos de premio y la salida con un personaje normal. Referencia para la búsqueda: Club Ring. |
| ☑ | Giant Smithhammer Quest | Cofres UID 9221–9223 en el campamento de Plains of Havoc. [Prueba en Astra](https://github.com/Javiieer/Tester-Bot-TFS-1.8/blob/codex/venore-quests/assets/qa/venore-poh.md) | Astra confirmó las dos transiciones de escalera, el martillo, un Talon y 100 gp, con cobro único y regreso. |
| ☑ | Heaven Blossom Quest | Shadowthorn. Barril UID 50067 en `33104,32154,8`. [Prueba en Astra](https://github.com/Javiieer/Tester-Bot-TFS-1.8/blob/codex/venore-quests/assets/qa/venore-heaven-blossom.md) | Descenso, una Heaven Blossom de cobro único y regreso por la escalera. |
| ☐ | The Hunt for the Sea Serpent Quest | Sin cruce en el inventario actual | Probar el acceso con el NPC, preparativos de la expedición y entrada/salida del área de caza. |
| ☐ | Hydra Egg Quest | Sin cruce en el inventario actual | Ubicar la fuente de la recompensa de esta entrada y cotejar su Client ID; probar requisito, entrega y segundo intento. Referencia para la búsqueda: Hydra Egg. |
| ☐ | Into The Bone Pit Quest | Sin cruce en el inventario actual | Ubicar la entrada y destino de esta ruta; comprobar el acceso, los objetos de premio y la salida con un personaje normal. Referencia para la búsqueda: Death Ring. |
| ☐ | Inukaya Quest | Sin cruce en el inventario actual | Identificar en la guía el primer paso y el cierre de esta entrada; localizar el NPC u objeto en Nexa y registrar una prueba de extremo a extremo. Referencia para la búsqueda: Rainbow Trout. |
| ☐ | Iron Hammer Quest | Sin cruce en el inventario actual | Ubicar la fuente de la recompensa de esta entrada y cotejar su Client ID; probar requisito, entrega y segundo intento. Referencia para la búsqueda: Iron Hammer. |
| ☐ | Iron Ore Quest | Sin cruce en el inventario actual | Ubicar la fuente de la recompensa de esta entrada y cotejar su Client ID; probar requisito, entrega y segundo intento. Referencia para la búsqueda: Iron Ore. |
| ☐ | Isle of the Mists Quest | Parcial. Portal `32831,32294,7` y caja UID 50077 en `32852,32332,7`. [Prueba en Astra](https://github.com/Javiieer/Tester-Bot-TFS-1.8/blob/codex/venore-quests/assets/qa/venore-isle-of-the-mists.md) | Astra confirmó el acceso para Druid, dos Small Emeralds de cobro único y el regreso. El libro negro (Client ID 2821) sigue pendiente de ubicación exacta. |
| ☐ | Kingdom of Kormarak Quest | Sin cruce en el inventario actual | Identificar en la guía el primer paso y el cierre de esta entrada; localizar el NPC u objeto en Nexa y registrar una prueba de extremo a extremo. Referencia para la búsqueda: Brass Armor. |
| ☐ | Kissing a Pig Quest | Sin cruce en el inventario actual | Probar acceso de nivel 60, las ocho misiones, el sello de Banshees como requisito y la resolución con Shantalla. |
| ☐ | Knight Outfits Quest | Sin cruce en el inventario actual | Ubicar al NPC de este atuendo, validar cada complemento, sus insumos y la aplicación del look para ambos sexos. Referencia para la búsqueda: Knight Outfit - Addon 1. |
| ☐ | Lion Trophy Quest | Sin cruce en el inventario actual | Ubicar la fuente de la recompensa de esta entrada y cotejar su Client ID; probar requisito, entrega y segundo intento. Referencia para la búsqueda: Lion Trophy. |
| ☐ | Lone Medusa Quest | Sin cruce en el inventario actual | Identificar en la guía el primer paso y el cierre de esta entrada; localizar el NPC u objeto en Nexa y registrar una prueba de extremo a extremo. Referencia para la búsqueda: Black Pearl. |
| ☑ | Longsword Quest | Cueva de Dusalk. UIDs 21996–21998 en el extremo norte de la sala de minotauros. [Lote en Astra](https://github.com/Javiieer/Tester-Bot-TFS-1.8/blob/codex/venore-quests/assets/qa/venore-caves.md) | Pala, puerta, tres premios y regreso con cuerda. Bolsa con espejo, tres runas, muñeca y 76 gp. |
| ☐ | Mad Mage Room Quest | Sin cruce en el inventario actual | Ubicar la entrada y destino de esta ruta; comprobar el acceso, los objetos de premio y la salida con un personaje normal. Referencia para la búsqueda: Hat of the Mad. |
| ☐ | Mage Outfits Quest | Sin cruce en el inventario actual | Ubicar al NPC de este atuendo, validar cada complemento, sus insumos y la aplicación del look para ambos sexos. Referencia para la búsqueda: Mage Outfit - Addon 1. |
| ☐ | Marlin Trophy Quest | Sin cruce en el inventario actual | Ubicar la fuente de la recompensa de esta entrada y cotejar su Client ID; probar requisito, entrega y segundo intento. Referencia para la búsqueda: Marlin Trophy. |
| ☐ | Mastermind Potion Quest | Sin cruce en el inventario actual | Ubicar la fuente de la recompensa de esta entrada y cotejar su Client ID; probar requisito, entrega y segundo intento. Referencia para la búsqueda: Green Perch. |
| ☐ | Medusa Shield Quest | Sin cruce en el inventario actual | Ubicar la fuente de la recompensa de esta entrada y cotejar su Client ID; probar requisito, entrega y segundo intento. Referencia para la búsqueda: Blue Robe. |
| ☐ | The Mermaid Marina Quest | Sin cruce en el inventario actual | Confirmar encuentro con Marina, objetos pedidos, entrega y efecto en el progreso relacionado. |
| ☐ | Minotaur Leather Quest | Sin cruce en el inventario actual | Identificar en la guía el primer paso y el cierre de esta entrada; localizar el NPC u objeto en Nexa y registrar una prueba de extremo a extremo. Referencia para la búsqueda: Minotaur Leather. |
| ☐ | Mintwallin Cyclops Quest | Sin cruce en el inventario actual | Identificar en la guía el primer paso y el cierre de esta entrada; localizar el NPC u objeto en Nexa y registrar una prueba de extremo a extremo. Referencia para la búsqueda: Chain Armor. |
| ☐ | Naginata Quest | Sin cruce en el inventario actual | Identificar en la guía el primer paso y el cierre de esta entrada; localizar el NPC u objeto en Nexa y registrar una prueba de extremo a extremo. Referencia para la búsqueda: Naginata. |
| ☐ | Nightmare Outfits Quest | Sin cruce en el inventario actual | Ubicar al NPC de este atuendo, validar cada complemento, sus insumos y la aplicación del look para ambos sexos. |
| ☐ | Noble Armor Quest | Sin cruce en el inventario actual | Ubicar la fuente de la recompensa de esta entrada y cotejar su Client ID; probar requisito, entrega y segundo intento. Referencia para la búsqueda: Crown Helmet. |
| ☐ | Nobleman Outfits Quest | Sin cruce en el inventario actual | Ubicar al NPC de este atuendo, validar cada complemento, sus insumos y la aplicación del look para ambos sexos. Referencia para la búsqueda: Nobleman Outfit - Addon 1. |
| ☐ | Nomads Land Quest | Sin cruce en el inventario actual | Verificar acceso asociado a Arito y entrada a la cueva con los objetos de quest. |
| ☐ | Norseman Outfits Quest | Sin cruce en el inventario actual | Ubicar al NPC de este atuendo, validar cada complemento, sus insumos y la aplicación del look para ambos sexos. Referencia para la búsqueda: Norseman Outfit - Addon 1. |
| ☐ | Obsidian Knife Quest | Sin cruce en el inventario actual | Probar entrega de materiales con el herrero, obtención del cuchillo y uso permitido sobre un cadáver válido. |
| ☑ | Orc Fortress Quest | Ulderek’s Rock. UIDs 50035–50037 y puerta AID 1040. [Lote en Astra](https://github.com/Javiieer/Tester-Bot-TFS-1.8/blob/codex/venore-quests/assets/qa/venore-caves.md) | Acceso positivo por nivel, tres premios de cobro único y regreso. Control a nivel 39 pendiente. |
| ☑ | Orc Shaman Quest | Cueva de orcos de Venore. UID 50048 en `33089,32030,9`. [Lote en Astra](https://github.com/Javiieer/Tester-Bot-TFS-1.8/blob/codex/venore-quests/assets/qa/venore-caves.md) | Bolsa con Magic Light Wand, Axe Ring y Blank Rune. Cobro único y salida con cuerda. |
| ☑ | Ornamented Shield Quest | Cuerpo UID 9202 en `32778,32282,11` y cofre cooperativo en `32771,32298,10`. [Prueba en Astra](https://github.com/Javiieer/Tester-Bot-TFS-1.8/blob/codex/venore-quests/assets/qa/venore-poh-rewards.md) | Astra verificó ambas bolsas, el paso con ayudante, los cobros únicos y dos retornos. Con el paso cerrado, la cuerda y la reja llevan de vuelta a la sala de dragones. El trayecto histórico hacia Necromant House sigue pendiente. |
| ☑ | Panpipe Quest | Jakundaf Desert. Llave AID 4055 en `32652,32107,7`, puerta en `32643,32128,8` y cofre UID 19912. [Prueba en Astra](https://github.com/Javiieer/Tester-Bot-TFS-1.8/blob/codex/venore-quests/assets/qa/venore-panpipe.md) | Astra confirmó la llave, la puerta, la bolsa de cobro único con Panpipes, Power Ring y dos Small Amethysts, y la salida al templo de Adrenius. |
| ☐ | Pilgrimage of Ashes Quest | Sin cruce en el inventario actual | Revisar el inicio, cada waypoint de bendición, cobro, pérdida al morir y cierre del diario. |
| ☐ | Pirate Outfits Quest | Sin cruce en el inventario actual | Ubicar al NPC de este atuendo, validar cada complemento, sus insumos y la aplicación del look para ambos sexos. Referencia para la búsqueda: Pirate Outfit - Addon 1. |
| ☑ | Poison Daggers Quest | Edron Orc Cave. UID 9141 en `33155,31880,11`. [Prueba en Astra](https://github.com/Javiieer/Tester-Bot-TFS-1.8/blob/codex/venore-quests/assets/qa/edron-orc-cave.md) | Dos Poison Daggers y 30 Poison Arrows de cobro único y regreso. |
| ☑ | Power Bolts Quest | Cuerpos UID 9178/9179 cerca de `32815,32280,8` y huesos en `32818,32283,8`. [Prueba en Astra](https://github.com/Javiieer/Tester-Bot-TFS-1.8/blob/codex/venore-quests/assets/qa/venore-poh-rewards.md) | Astra verificó 5 Power Bolts, 12 Burst Arrows, The Dreammaster, Two Handed Sword, cobro único, dos portales y regreso con cuerda. |
| ☐ | Rest in Hallowed Ground Quest | Sin cruce en el inventario actual | Identificar en la guía el primer paso y el cierre de esta entrada; localizar el NPC u objeto en Nexa y registrar una prueba de extremo a extremo. Referencia para la búsqueda: Health Potion. |
| ☐ | Ring Quest | Sin cruce en el inventario actual | Ubicar la fuente de la recompensa de esta entrada y cotejar su Client ID; probar requisito, entrega y segundo intento. Referencia para la búsqueda: Sword Ring. |
| ☐ | Scale Armor Quest | Sin cruce en el inventario actual | Ubicar la fuente de la recompensa de esta entrada y cotejar su Client ID; probar requisito, entrega y segundo intento. Referencia para la búsqueda: Scale Armor. |
| ☐ | The Scatterbrained Sorcerer Quest | Sin cruce en el inventario actual | Revisar el NPC de inicio, su lista de entregas y la progresión de cada encargo hasta el premio. |
| ☐ | Serpentine Tower Quest | Sin cruce en el inventario actual | Identificar los pasos reproducibles y su alcance en 8.60; verificar los campos y mecanismos conocidos sin inventar una recompensa final. |
| ☐ | Shadows of Yalahar Quest | Sin cruce en el inventario actual | Verificar inicio, acceso a las instalaciones, encuentros de misión y recompensa de la cadena. |
| ☐ | Shaman Outfits Quest | Sin cruce en el inventario actual | Ubicar al NPC de este atuendo, validar cada complemento, sus insumos y la aplicación del look para ambos sexos. Referencia para la búsqueda: Shaman Outfit - Addon 1. |
| ☑ | Shaman Treasure Quest | Edron Orc Cave. Restos UID 50042 en `33127,31885,9`. [Prueba en Astra](https://github.com/Javiieer/Tester-Bot-TFS-1.8/blob/codex/venore-quests/assets/qa/edron-orc-cave.md) | Bolsa con 3 Blank Runes, cobro único y regreso. |
| ☐ | Silver Amulet Quest | Sin cruce en el inventario actual | Ubicar la fuente de la recompensa de esta entrada y cotejar su Client ID; probar requisito, entrega y segundo intento. Referencia para la búsqueda: Silver Amulet. |
| ☑ | Silver Brooch Quest | Green Claw Swamp. Pico AID 127 en `32775,32012,10` y ataúd UID 9185 en `32775,32006,11`. [Prueba en Astra](https://github.com/Javiieer/Tester-Bot-TFS-1.8/blob/codex/venore-quests/assets/qa/venore-green-claw.md) | Una Silver Brooch, dos Small Rubies, tres Small Diamonds y regreso con cuerda y escaleras. |
| ☐ | Sinatuki Quest | Sin cruce en el inventario actual | Identificar en la guía el primer paso y el cierre de esta entrada; localizar el NPC u objeto en Nexa y registrar una prueba de extremo a extremo. Referencia para la búsqueda: Shard. |
| ☐ | Six Rubies Quest | Sin cruce en el inventario actual | Identificar en la guía el primer paso y el cierre de esta entrada; localizar el NPC u objeto en Nexa y registrar una prueba de extremo a extremo. Referencia para la búsqueda: Small Ruby. |
| ☐ | Skeleton Decoration Quest | Sin cruce en el inventario actual | Identificar en la guía el primer paso y el cierre de esta entrada; localizar el NPC u objeto en Nexa y registrar una prueba de extremo a extremo. Referencia para la búsqueda: Shard. |
| ☑ | Skull of Ratha Quest | Venore Amazon Camp. Cofres UIDs 9184 y 9183 en Witch Hill, y UID 14298 en el sótano de Witch House. [Prueba en Astra](https://github.com/Javiieer/Tester-Bot-TFS-1.8/blob/codex/venore-quests/assets/qa/venore-skull-of-ratha.md) | Tres bolsas con los premios de 8.60, cobro único y regreso con el mismo scout comprobados. |
| ☐ | Small Ruby Quest | Sin cruce en el inventario actual | Ubicar la fuente de la recompensa de esta entrada y cotejar su Client ID; probar requisito, entrega y segundo intento. Referencia para la búsqueda: Small Ruby. |
| ☐ | Spike Sword Quest | Sin cruce en el inventario actual | Ubicar la fuente de la recompensa de esta entrada y cotejar su Client ID; probar requisito, entrega y segundo intento. Referencia para la búsqueda: Spike Sword. |
| ☐ | The Spirit Will Get You Quest | Sin cruce en el inventario actual | Identificar en la guía el primer paso y el cierre de esta entrada; localizar el NPC u objeto en Nexa y registrar una prueba de extremo a extremo. |
| ☐ | Stealth Ring Quest | Sin cruce en el inventario actual | Ubicar la fuente de la recompensa de esta entrada y cotejar su Client ID; probar requisito, entrega y segundo intento. Referencia para la búsqueda: Protection Amulet. |
| ☐ | Steel Helmet Quest | Sin cruce en el inventario actual | Ubicar la fuente de la recompensa de esta entrada y cotejar su Client ID; probar requisito, entrega y segundo intento. Referencia para la búsqueda: Steel Helmet. |
| ☐ | Strong Potions Quest | Sin cruce en el inventario actual | Ubicar la fuente de la recompensa de esta entrada y cotejar su Client ID; probar requisito, entrega y segundo intento. Referencia para la búsqueda: Strong Mana Potion. |
| ☐ | Summoner Outfits Quest | Sin cruce en el inventario actual | Ubicar al NPC de este atuendo, validar cada complemento, sus insumos y la aplicación del look para ambos sexos. Referencia para la búsqueda: Summoner Outfit - Addon 1. |
| ☐ | The Sweaty Cyclops Quest | Sin cruce en el inventario actual | Verificar con A Sweaty Cyclops cada receta histórica, materiales y entrega del acero correspondiente. |
| ☐ | Throwing Star Quest | Sin cruce en el inventario actual | Ubicar la fuente de la recompensa de esta entrada y cotejar su Client ID; probar requisito, entrega y segundo intento. Referencia para la búsqueda: Throwing Star. |
| ☑ | Time Ring Quest | Shadowthorn. Cofres UID 50060 a 50062 en `33038–33040,32171,9`. [Prueba en Astra](https://github.com/Javiieer/Tester-Bot-TFS-1.8/blob/codex/venore-quests/assets/qa/venore-time-ring.md) | Crystal Ball, Time Ring y Elven Amulet de cobro único. Entrada por la muralla y regreso al campamento comprobados. |
| ☐ | To Appease the Mighty Quest | Sin cruce en el inventario actual | Identificar en la guía el primer paso y el cierre de esta entrada; localizar el NPC u objeto en Nexa y registrar una prueba de extremo a extremo. Referencia para la búsqueda: Platinum Coin. |
| ☐ | To Blind the Enemy Quest | Sin cruce en el inventario actual | Identificar en la guía el primer paso y el cierre de esta entrada; localizar el NPC u objeto en Nexa y registrar una prueba de extremo a extremo. Referencia para la búsqueda: Elven Amulet. |
| ☐ | To Outfox a Fox Quest | Sin cruce en el inventario actual | Probar el encargo de minotauros, el acceso a la guarida de Horned Fox y el cobro cuando se cumplen los requisitos. |
| ☐ | Tomes of Knowledge Quest | Sin cruce en el inventario actual | Ubicar todos los tomos del corte 8.60 y probar la entrega a Cael, el requisito de acceso y premios escalonados. |
| ☐ | Top of the City Quest | Sin cruce en el inventario actual | Ubicar la entrada y destino de esta ruta; comprobar el acceso, los objetos de premio y la salida con un personaje normal. Referencia para la búsqueda: Heaven Blossom. |
| ☐ | Treasure Hunt Quest | Sin cruce en el inventario actual | Confirmar que el papel de pirata inicia la cadena; verificar mapa/pistas, excavación, destino y recompensa. |
| ☐ | Treasure Island Quest | Sin cruce en el inventario actual | Ubicar la entrada y destino de esta ruta; comprobar el acceso, los objetos de premio y la salida con un personaje normal. |
| ☐ | Troll Cave Quest | Sin cruce en el inventario actual | Ubicar la entrada y destino de esta ruta; comprobar el acceso, los objetos de premio y la salida con un personaje normal. Referencia para la búsqueda: Brass Legs. |
| ☐ | Troll Sabotage Quest | Sin cruce en el inventario actual | Identificar en la guía el primer paso y el cierre de esta entrada; localizar el NPC u objeto en Nexa y registrar una prueba de extremo a extremo. Referencia para la búsqueda: Elvenhair Rope. |
| ☐ | Vampire Hunter Quest | Sin cruce en el inventario actual | Verificar acceso a los jefes, obtención y entrega de Vampire Lord Tokens y progreso por rangos. |
| ☐ | Vampire Shield Quest | Sin cruce en el inventario actual | Ubicar la fuente de la recompensa de esta entrada y cotejar su Client ID; probar requisito, entrega y segundo intento. Referencia para la búsqueda: Black Pearl. |
| ☑ | Voodoo Doll Quest | Green Claw Swamp. Agujero en `32739,31952,7`. Cofres UID 50058 y 50059. [Prueba en Astra](https://github.com/Javiieer/Tester-Bot-TFS-1.8/blob/codex/venore-quests/assets/qa/venore-voodoo-doll.md) | Ida y vuelta, muñeco del rey y Magic Light Wand de cobro único. Persistencia verificada en MariaDB. |
| ☐ | Warmaster Outfits Quest | Sin cruce en el inventario actual | Ubicar al NPC de este atuendo, validar cada complemento, sus insumos y la aplicación del look para ambos sexos. Referencia para la búsqueda: Warmaster Outfit - Addon 1. |
| ☐ | Warrior Outfits Quest | Sin cruce en el inventario actual | Ubicar al NPC de este atuendo, validar cada complemento, sus insumos y la aplicación del look para ambos sexos. Referencia para la búsqueda: Warrior Outfit - Addon 1. |
| ☐ | Waterskin of Mead Quest | Sin cruce en el inventario actual | Identificar en la guía el primer paso y el cierre de esta entrada; localizar el NPC u objeto en Nexa y registrar una prueba de extremo a extremo. Referencia para la búsqueda: Berserk Potion. |
| ☐ | Wayfarer Outfits Quest | Sin cruce en el inventario actual | Verificar prerrequisitos de Wrath of the Emperor y la entrega del atuendo y complementos de 8.60. |
| ☐ | Wedding Ring Quest | Sin cruce en el inventario actual | Ubicar la fuente de la recompensa de esta entrada y cotejar su Client ID; probar requisito, entrega y segundo intento. Referencia para la búsqueda: Dragon Necklace. |
| ☐ | Wizard Outfits Quest | Sin cruce en el inventario actual | Ubicar al NPC de este atuendo, validar cada complemento, sus insumos y la aplicación del look para ambos sexos. Referencia para la búsqueda: Wizard Outfit - Addon 1. |
| ☐ | Yalaharian Outfits Quest | Sin cruce en el inventario actual | Comprobar dependencia de In Service of Yalahar, elección final y obtención de los complementos correspondientes. |

## Eventos y grupos que requieren decisión propia

- **Lightbearer (8.50).** Evento de época confirmado por CipSoft. Revisar Lucius, antorchas, cuencos, cronómetro global y premios. [Anuncio de 8.50](https://www.tibia.com/news/?id=1021&subtopic=newsarchive)
- **The Ultimate Challenges.** Entrada de diario documentada por CipSoft antes de 8.60. Cruzar las misiones con sus accesos y pruebas locales. [Correcciones oficiales](https://www.tibia.com/news/?id=1235&subtopic=newsarchive)
- **Crocodiles / The Snapper.** Subtarea de Killing in the Name of. Revisar el UID 3230, el permiso después de reportar, el contador y el spawn exclusivo. [Ficha de cocodrilos](../quest-research/cocodrilos.md)
- **Rise of Devovorga.** Registrada en 8.61. Excluir del corte estricto 8.60. Las entradas de 8.70 y posteriores permanecen fuera del inventario. [Versión de Devovorga](https://tibia.fandom.com/wiki/Rise_of_Devovorga) · [Anuncio de 8.7](https://www.tibia.com/news/?id=1557&subtopic=newsarchive) · [Exclusiones locales](resultados/fuera-de-version.csv)

### Grupos locales aún sin correspondencia uno a uno

Estos nombres pueden ser submisiones, utilidades, agrupaciones de diario o contenido modificado en Alkurius. Su inclusión como quest independiente exige verificar la equivalencia histórica.

| Grupo local | Qué revisar |
| --- | --- |
| chest | Confirmar equivalencia con la referencia quest/Rookgaard/chest.lua y verificar el corte 8.60. |
| dwarven legs | Confirmar equivalencia con la referencia quest/Yalahar/dwarven legs/ladder.lua \| quest/Yalahar/dwarven legs/oreWagon.lua \| quest/Yalahar/dwarven legs/oreWagon1.lua y verificar el corte 8.60. |
| ectoplasmContainer | Confirmar equivalencia con la referencia quest/ToolQuest/ectoplasmContainer.lua y verificar el corte 8.60. |
| extension MOTA | Confirmar equivalencia con la referencia quests/extension MOTA/extension MOTA Entrance.lua \| quests/extension MOTA/extension MOTA Exit.lua y verificar el corte 8.60. |
| Factions | Confirmar equivalencia con la referencia del diario local y verificar el corte 8.60. |
| fireBug | Confirmar equivalencia con la referencia quest/ToolQuest/fireBug.lua y verificar el corte 8.60. |
| Friends and Traders | Confirmar equivalencia con la referencia del diario local y verificar el corte 8.60. |
| hellGateLever | Confirmar equivalencia con la referencia quest/ToolQuest/hellGateLever.lua y verificar el corte 8.60. |
| holyWater | Confirmar equivalencia con la referencia quest/ToolQuest/holyWater.lua y verificar el corte 8.60. |
| Outfit and Addon Quests | Confirmar equivalencia con la referencia del diario local y verificar el corte 8.60. |
| SewerLever | Confirmar equivalencia con la referencia quest/Rookgaard/SewerLever.lua y verificar el corte 8.60. |
| The Beginning | Tutorial completo comprobado en Astra, incluida la residencia Rookgaard. [Registro de la prueba](../quest-research/the-beginning-astra.md) |
| Tibia Tales | Confirmar equivalencia con la referencia del diario local y verificar el corte 8.60. |
| White Pearl | Confirmar equivalencia con la referencia quest/Ankrahmun/White Pearl/serpentineTowerLever.lua \| quest/Ankrahmun/White Pearl/serpentineTowerTorch.lua y verificar el corte 8.60. |
