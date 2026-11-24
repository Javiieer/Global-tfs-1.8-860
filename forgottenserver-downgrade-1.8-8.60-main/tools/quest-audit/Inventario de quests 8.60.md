# Inventario y lista de cierre de quests — Mateuz TFS 1.8 / Tibia 8.60

El corte histórico es la actualización 8.60 del 30 de junio de 2010. El estado de Mateuz corresponde al 23 de noviembre de 2026.

**202 entradas históricas conciliadas.** 5 con su mecánica central comprobada, 13 con avance comprobado, 53 con referencia local pendiente y 131 por ubicar en el servidor. El apéndice incluye eventos y grupos adicionales, fuera de ese conteo.

Una casilla ☑ marca una mecánica terminada según la evidencia disponible. Para cadenas, la casilla se marca tras probar entrada, requisitos, estado, premio y salida. Los recorridos con teletransporte directo solo acreditan los pasos observados. Un storage de Alkurius es una referencia de investigación; el estado persistente definitivo se verifica en Mateuz.

Para cada prueba anotar coordenadas XYZ, AID/UID o NPC, personaje sin privilegios, resultado esperado y observado, archivo de evidencia y commit. Usar el OTBM convertido a Client ID, el items.otb de Mateuz y la instancia aislada. En recompensas únicas, comprobar inventario, segundo intento y persistencia al reiniciar. En quests repetibles, comprobar la política propia de la tarea.

La base de 202 entradas procede del índice histórico. Algunas fichas agrupan misiones o intercambio de objetos. Las fichas sin cruce local todavía requieren verificar su guía completa y el comportamiento de cada paso. El cruce local usa los registros de scripts, mapa y pruebas disponibles. Cuando el índice aporta el nombre pero falta una ficha local, la fila describe el trabajo de localización; su implementación y su recorrido siguen por verificar.

Durante la adaptación, cotejar requisitos, recorrido y premios con la guía de 8.60. Usar Alkurius para localizar AID, UID, posiciones y plantillas de ítems. Implementar cada paso con las herramientas y el estado persistente de Mateuz. Dejar fuera los NPC propios de Alkurius, sus sistemas globales, los atajos y los premios agregados que queden fuera de la referencia histórica.

[Índice histórico 8.60](https://tibia-wiki.com/8.60/en/quests) · [Correcciones históricas de misiones](https://www.tibia.com/news/?id=1235&subtopic=newsarchive) · [Anuncio oficial de 8.60](https://www.tibia.com/news/?id=1387&subtopic=newsarchive) · [Catálogo local](resultados/catalogo.csv) · [Disparadores y coordenadas](resultados/disparadores.csv)

## Cierre prioritario

- Senja, Bear Room y Triangle Tower ya tienen pruebas parciales. Hacer recorridos a pie y confirmar los accesos antes de cerrar.
- Desert Dungeon requiere cuatro vocaciones conectadas. Behemoth y Demon Helmet requieren validar los accesos previos.
- Black Knight y Parchment Room necesitan probar el uso de sus llaves. Annihilator requiere una ronda con cuatro jugadores normales.
- Mantener Crocodiles pendiente hasta verificar el disparador del jefe, el contador y el flujo en Mateuz.

## Lista por quest

### Completada · 5

| Marca | Quest | Cruce local | Qué verificar o cerrar |
| --- | --- | --- | --- |
| ☑ | Combat Knife Quest | Cofre UID 64119 en `32102,32235,8`. [Ficha](../quest-research/tesoros-rookgaard.md) | Astra confirmó entrega y bloqueo del segundo cobro. El explorador llegó por teletransporte. |
| ☑ | Doublet Quest | Grupo «doublet» (Rookgaard), 1 sitio. Punto: 32084,32181,8. [Ficha](../quest-research/rookgaard.md) | Mecánica cerrada en Astra: usar la tabla de Rookgaard y verificar el bloqueo del segundo cobro. |
| ☑ | Pick Quest | Small Axe en `31974,32220,8` y Al Dee en `32063,32180,7`. [Ficha](../quest-research/pick.md) | Astra verificó la recogida del hacha y su canje por el pico. El explorador usó teletransporte entre ambos puntos. |
| ☑ | Rapier Quest | Cofre UID 64120 en `32099,32198,9`. [Ficha](../quest-research/tesoros-rookgaard.md) | Astra confirmó entrega y bloqueo del segundo cobro. El explorador llegó por teletransporte. |
| ☑ | Studded Shield Quest | Grupo «banana» (Rookgaard), 1 sitio. Punto: 32172,32169,7. [Ficha](../quest-research/rookgaard.md) | Mecánica cerrada en Astra: la palmera entrega banana una vez y Willie la acepta a cambio del escudo. |

### Parcial · 13

| Marca | Quest | Cruce local | Qué verificar o cerrar |
| --- | --- | --- | --- |
| ☐ | Alawar's Vault Quest | Grupo «Alawar's Vault» (Carlin), 1 sitio. Punto: 32180,31633,8. [Ficha](../quest-research/alawar.md) | Probar Destroy Field, palanca y portal de ida y vuelta a pie. Completar Folda, llaves 4502/4503 y cofres interiores. |
| ☐ | Annihilator | Grupo «annihilator» (Edron), 2 sitios. Punto: 33216,31671,13. [Ficha](../quest-research/desert-y-persistencia.md) | Probar cuatro jugadores sin privilegios, requisitos, palanca, demonios, escape y elección excluyente entre los cuatro cofres. Existe evidencia del cobro de Magic Sword. |
| ☐ | Bear Room Quest | Palanca AID 5638, acceso con pico y cofres UID 64113–64116. Reintento sin capacidad y cobro único por jugador comprobados en Lua. [Ficha](../quest-research/pasajes-clasicos.md) | Recorrer desde las ruinas con cuerda y pico, conseguir la llave, usarla en la puerta AID 4601 y comprobar los tres cofres y las dos salidas sin teletransporte. |
| ☐ | Behemoth Quest | Grupo «behemoth» (Edron), 1 sitio. Punto: 33290,31715,12. [Ficha](../quest-research/edron.md) | Verificar el recorrido de Edron, puerta de nivel 80, acceso a la sala y combate antes de los cuatro cofres. |
| ☐ | Black Knight Quest | Grupo «Black Knight» (Venore), 1 sitio. Punto: 32813,31964,7. [Ficha](../quest-research/resultados/pruebas-recompensas/clasificacion.csv) | Obtener la llave en el recorrido normal, usarla en la puerta de la villa, entrar, combatir y cobrar los premios finales. |
| ☐ | Demon Helmet Quest | Grupo «demon helmet» (Edron), 1 sitio. Punto: 33330,31574,15. [Ficha](../quest-research/edron.md) | Localizar las placas originales AID 980, validar puerta de nivel 100 y recorrido hasta la palanca y sus tres cofres. |
| ☐ | The Desert Dungeon Quest | Grupo «The Desert Dungeon» (Desert), 1 sitio. Punto: 32673,32086,8. [Ficha](../quest-research/desert-y-persistencia.md) | Reunir cuatro jugadores reales de nivel y vocación válidos con sus ofrendas. Probar traslado, ambos cofres, salida y rechazo con una ofrenda faltante. |
| ☐ | Katana Quest | Tumba `32151,32150,7` cotejada en el OTBM y con la pala de Mateuz. Palanca AID 5637, puerta AID 4603 y tres cuerpos UID 64110–64112. [Ficha](../quest-research/katana.md) | Probar a pie desde la tumba con pala y cuerda. Verificar el descenso, la llave en su puerta, la palanca y la salida. Astra ya verificó la entrega de los tres premios por separado. |
| ☐ | Parchment Room Quest | Grupo «Parchment Room» (Edron), 1 sitio. Punto: 33063,31624,15. [Ficha](../quest-research/edron.md) | Disparar la trampa en vivo, observar los cuatro monstruos y localizar/probar la puerta que consume la llave AID 6010. |
| ☐ | Plate Armor Quest | Grupo «Plate Armor» (Venore), 1 sitio. Punto: 33327,32182,7. [Ficha](../quest-research/resultados/persistencia-quests/clasificacion.csv) | El cofre se cobró en Astra y persistió tras reinicio. Reprobar la llegada y salida desde la entrada normal. |
| ☐ | Present Quest | Cofre UID 64117 en `32149,32105,11` y Seymour en `32103,32195,7`. Canje con inventario lleno comprobado en Lua. [Ficha](../quest-research/present.md) | Astra confirmó el cobro único y el canje anterior. Recorrer a pie hasta el cofre y la Academia. Reprobar el canje con inventario lleno y después con espacio. |
| ☐ | Short Sword Quest | Cofre UID 64130 en `32171,32197,7` y Amber en `32103,32182,8`. Canje con inventario lleno comprobado en Lua. [Ficha](../quest-research/tesoros-rookgaard.md) | Astra confirmó el cobro único y el canje anterior. Recorrer a pie entre el muelle y la Academia. Reprobar el canje con inventario lleno y después con espacio. |
| ☐ | Triangle Tower Quest | Grupo «Triangle Tower» (Desert), 1 sitio. Punto: 32573,32121,7. [Ficha](../quest-research/pasajes-clasicos.md) | Recorrer la entrada, accionar la palanca y subir hasta el cofre sin teletransporte. Verificar las tres piezas guardadas. |

### Referenciada · 53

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
| ☐ | The Exterminator Quest | Grupo «The Exterminator» (Carlin) | Identificar en la guía el primer paso y el cierre de esta entrada; localizar el NPC u objeto en Nexa y registrar una prueba de extremo a extremo. Referencia para la búsqueda: Small Amethyst. |
| ☐ | The Hidden City of Beregar Quest | Grupo «The Hidden City of Beregar» (Yalahar), storage de origen 12600, 19 sitios. Punto: 32548,31408,11 | Revisar Goblin Merchant, accesos, rescate y permisos de la ciudad; comprobar cada entrega y recompensa. |
| ☐ | Hot Cuisine Quest | Grupo «Hot Cuisine» (Ankrahmun), storage de origen 50022 | Verificar a Jean Pierre, disponibilidad estacional, recetas 8.60, cantidades, libro y entrega de platos. |
| ☐ | Hunter Outfits Quest | Grupo «hunter outfit» (Outfits), 1 sitio. Punto: 32406,32794,9 | Ubicar al NPC de este atuendo, validar cada complemento, sus insumos y la aplicación del look para ambos sexos. Referencia para la búsqueda: Hunter Outfit - Addon 1. |
| ☐ | The Ice Islands | Grupo «The Ice Islands Quest» (Svargrond), storage de origen 12200, 5 sitios. Punto: 32303,31081,7 | Probar las misiones de Svargrond, Chakoya, Nibelor y Formorgar en orden; verificar permisos, diario y regreso. |
| ☐ | In Service of Yalahar Quest | Grupo «In Service of Yalahar» (Yalahar), storage de origen 12240, 31 sitios. Punto: 32682,31242,6 | Verificar las misiones de Azerus y la elección de facción, entrada a zonas, combate final, recompensa excluyente y diario. |
| ☐ | The Inquisition Quest | Grupo «The Inquisition» (Tibia), storage de origen 12160, 49 sitios. Punto: 32314,32245,9 | Verificar acceso con Henricus, salas y jefes en orden, destinos de portales, premios, diario y outfit. |
| ☐ | Iron Helmet Quest | Grupo «ironHelmetLever» (ToolQuest) | Ubicar la fuente de la recompensa de esta entrada y cotejar su Client ID; probar requisito, entrega y segundo intento. Referencia para la búsqueda: Iron Helmet. |
| ☐ | The Isle of Evil Quest | Grupo «evil island» (Kazordoon) | Probar inicio con Rapanaio, transporte, encuentros, recompensa y vuelta al punto de partida. |
| ☐ | Killing in the Name of... Quest | Grupo «killinginthenameof», 7 sitios. Punto: 32992,31443,7. [Ficha](../quest-research/cocodrilos.md) | Desglosar las tareas elegibles en 8.60. Revisar inscripción, contadores, reportes, puntos y acceso a jefes. Crocodiles y The Snapper quedan pendientes; ver ficha propia. |
| ☐ | Koshei the Deathless Quest | Grupo «koshei amulet» (Darashia) | Verificar fragmentos del amuleto, ensamblaje, ingreso a la tumba y uso sobre el jefe antes del cobro. |
| ☐ | Life Ring Quest | Grupo «Life Ring» (Thais), 2 sitios. Punto: 32413,32230,10 | Ubicar la fuente de la recompensa de esta entrada y cotejar su Client ID; probar requisito, entrega y segundo intento. Referencia para la búsqueda: Dragon Necklace. |
| ☐ | Machinery of War Quest | Grupo «Machinery of War» (Thais), 2 sitios. Punto: 32974,31773,8 | Revisar NPC y encargos, objetivos de campo, devolución de materiales y estados intermedios del diario. |
| ☐ | The New Frontier Quest | Grupo «The New Frontier» (Farmine), storage de origen 12130, 42 sitios. Punto: 32383,32199,9 | Validar acceso a Zao, misiones de Ongulf, Chazorai, combate de misión y permisos para las cadenas posteriores. |
| ☐ | Oriental Outfits Quest | Grupo «Oriental Outfits» (Outfits) | Ubicar al NPC de este atuendo, validar cada complemento, sus insumos y la aplicación del look para ambos sexos. Referencia para la búsqueda: Oriental Outfit - Addon 1. |
| ☐ | The Outlaw Camp Quest | Grupo «the outlaw camp» (POH), 3 sitios. Punto: 32594,32212,9 | Identificar entradas, recompensas y objetos de cada ramal local; verificar apertura y salida desde el campamento. |
| ☐ | The Paradox Tower Quest | Grupo «paradox tower» (Kazordoon), 10 sitios. Punto: 32478,31904,3 | Probar acceso, pruebas y acertijos de la torre, elección de cofres y salida tras un error. |
| ☐ | The Pits of Inferno Quest | Grupo «pits of inferno» (POH), 141 sitios. Punto: 32717,32381,13 | Revisar palancas, sellos y tronos de cada rama, salida de rescate, premio limitado y reingreso. |
| ☐ | The Postman Missions Quest | Grupo «The Postman Missions» (Tibia), storage de origen 12450 | Ensayar cada entrega con Kevin, progreso persistente y permisos finales de correo y viaje. |
| ☐ | The Queen of the Banshees Quest | Grupo «The Queen of the Banshees» (Carlin), storage de origen 50013, 53 sitios. Punto: 32171,31853,15 | Identificar en la guía el primer paso y el cierre de esta entrada; localizar el NPC u objeto en Nexa y registrar una prueba de extremo a extremo. La referencia enumera 7 misiones. Referencia para la búsqueda: Boots of Haste. |
| ☐ | Sam's Old Backpack Quest | Grupo «Sam's Old Backpack» (Venore), storage de origen 330, 1 sitio. Punto: 32455,31967,14 | Confirmar el objeto de inicio, obtención en Orc Fortress, entrega a Sam y canje final con el NPC correspondiente. |
| ☐ | Sea of Light Quest | Grupo «Sea of Light» (Edron), storage de origen 50250 | Confirmar el encargo de Spectulus, sus objetos, estados del diario y entrega final con un personaje nuevo. |
| ☐ | Secret Service Quest | Grupo «Secret Service» (Tibia), storage de origen 12550, 2 sitios. Punto: 32576,31862,14 | Probar el inicio y cierre de cada organización, exclusiones, pruebas, paquete final y repetición. |
| ☐ | The Shattered Isles Quest | Grupo «The Shattered Isles», storage de origen 12700, 1 sitio. Punto: 31919,32600,10 | Probar permisos de viaje, misiones de Liberty Bay, acceso a islas y entrega del anillo a Eleonore. |
| ☐ | Steal From Thieves Quest | Grupo «Steal From Thieves» (Ankrahmun), 1 sitio. Punto: 33131,32661,7 | Identificar en la guía el primer paso y el cierre de esta entrada; localizar el NPC u objeto en Nexa y registrar una prueba de extremo a extremo. Referencia para la búsqueda: Brown Mushroom. |
| ☐ | Studded Legs Quest | Honey Flower en cofre UID 64131, `32005,32139,3`, registrado para cobro único. Lee’Delle en `32024,32196,7`. [Ficha](../quest-research/rookgaard.md) | Probar en Astra la subida con cuerda, el cobro único y el canje con y sin espacio. Cotejar en Nexa el aspecto de la planta clásica. |
| ☐ | Thais Lighthouse Quest | Grupo «Thais Lighthouse» (Thais), 2 sitios. Punto: 32225,32285,10 | Revisar acceso a la planta superior y al subsuelo, NPC relacionado, mecanismos y premio. |
| ☐ | The Thieves Guild Quest | Grupo «The Thieves Guild» (Tibia), storage de origen 12501, 3 sitios. Punto: 32337,31814,6 | Validar inicio, robos en orden, puertas y objetos de misión; revisar entrega, diario y recompensas. |
| ☐ | The Travelling Trader Quest | Grupo «The Travelling Trader Quest» (Tibia), storage de origen 51201, 1 sitio. Punto: 32660,32192,8 | Probar cada NPC y encargo de Rashid, calendario, acceso al comercio y cierre del diario. |
| ☐ | The Ultimate Booze Quest | Grupo «The Ultimate Booze» (Kazordoon) | Revisar ingredientes, cantidades, NPC y estados del encargo, incluido rechazo si falta un componente. |
| ☐ | Unnatural Selection Quest | Grupo «Unnatural Selection» (Farmine), storage de origen 12330, 21 sitios. Punto: 32236,31096,2 | Probar inicio con el NPC de misión, objetivos, marcas, retorno y diario. |
| ☐ | Waterfall Quest | Grupo «waterfall», 4 sitios. Punto: 32966,32626,5 | Ubicar la entrada y destino de esta ruta; comprobar el acceso, los objetos de premio y la salida con un personaje normal. Referencia para la búsqueda: Dwarven Ring. |
| ☐ | What a Foolish Quest | Grupo «What a foolish Quest» (Tibia), storage de origen 3900 | Identificar en la guía el primer paso y el cierre de esta entrada; localizar el NPC u objeto en Nexa y registrar una prueba de extremo a extremo. La referencia enumera 12 misiones. Referencia para la búsqueda: Jester Outfit. |
| ☐ | The White Raven Monastery Quest | Grupo «The White Raven Monastery», storage de origen 50200 | Probar la cadena de acceso y el permiso de viaje a Isle of the Kings, puertas y regreso. |
| ☐ | Wrath of the Emperor Quest | Grupo «Wrath of the Emperor» (Farmine), storage de origen 12350, 80 sitios. Punto: 32801,32641,15 | Probar la cadena de Zao desde prerrequisitos, misiones y accesos hasta jefes, cobro y cierre del diario. |

### Por localizar · 131

| Marca | Quest | Cruce local | Qué verificar o cerrar |
| --- | --- | --- | --- |
| ☐ | Adorned UH Rune Quest | Sin cruce en el inventario actual | Ubicar la fuente de la recompensa de esta entrada y cotejar su Client ID; probar requisito, entrega y segundo intento. Referencia para la búsqueda: Silver Rune Emblem (Ultimate Healing). |
| ☐ | Against the Spider Cult Quest | Sin cruce en el inventario actual | Identificar en la guía el primer paso y el cierre de esta entrada; localizar el NPC u objeto en Nexa y registrar una prueba de extremo a extremo. Referencia para la búsqueda: Terra Amulet. |
| ☐ | An Interest In Botany Quest | Sin cruce en el inventario actual | Identificar en la guía el primer paso y el cierre de esta entrada; localizar el NPC u objeto en Nexa y registrar una prueba de extremo a extremo. Referencia para la búsqueda: Sedge Hat. |
| ☐ | Arito's Task Quest | Sin cruce en el inventario actual | Identificar en la guía el primer paso y el cierre de esta entrada; localizar el NPC u objeto en Nexa y registrar una prueba de extremo a extremo. Referencia para la búsqueda: Platinum Coin. |
| ☐ | Barbarian Axe Quest | Sin cruce en el inventario actual | Ubicar la fuente de la recompensa de esta entrada y cotejar su Client ID; probar requisito, entrega y segundo intento. Referencia para la búsqueda: Barbarian Axe. |
| ☐ | Barbarian Outfits Quest | Sin cruce en el inventario actual | Ubicar al NPC de este atuendo, validar cada complemento, sus insumos y la aplicación del look para ambos sexos. Referencia para la búsqueda: Barbarian Outfit - Addon 1. |
| ☐ | Battle Axe Quest | Sin cruce en el inventario actual | Ubicar la fuente de la recompensa de esta entrada y cotejar su Client ID; probar requisito, entrega y segundo intento. Referencia para la búsqueda: Battle Axe. |
| ☐ | Berserk Potion Quest | Sin cruce en el inventario actual | Ubicar la fuente de la recompensa de esta entrada y cotejar su Client ID; probar requisito, entrega y segundo intento. Referencia para la búsqueda: Berserk Potion. |
| ☐ | Berserker Treasure Quest | Sin cruce en el inventario actual | Ubicar la entrada y destino de esta ruta; comprobar el acceso, los objetos de premio y la salida con un personaje normal. Referencia para la búsqueda: White Pearl. |
| ☐ | The Blessed Stake Quest | Sin cruce en el inventario actual | Identificar en la guía el primer paso y el cierre de esta entrada; localizar el NPC u objeto en Nexa y registrar una prueba de extremo a extremo. Referencia para la búsqueda: Blessed Wooden Stake. |
| ☐ | Blood Brothers Quest | Sin cruce en el inventario actual | Probar toda la cadena de Yalahar, acceso a Vengoth, mecanismos, condes y recompensa del diario. |
| ☐ | Blood Herb Quest | Sin cruce en el inventario actual | Identificar en la guía el primer paso y el cierre de esta entrada; localizar el NPC u objeto en Nexa y registrar una prueba de extremo a extremo. Referencia para la búsqueda: Blood Herb. |
| ☐ | Braindeath Quest | Sin cruce en el inventario actual | Identificar en la guía el primer paso y el cierre de esta entrada; localizar el NPC u objeto en Nexa y registrar una prueba de extremo a extremo. Referencia para la búsqueda: Great Health Potion. |
| ☐ | Brotherhood Outfits Quest | Sin cruce en el inventario actual | Ubicar al NPC de este atuendo, validar cada complemento, sus insumos y la aplicación del look para ambos sexos. |
| ☐ | Captain Iglues Treasure Quest | Cofre UID 64118 en `32039,32121,13`. Lua confirmó 2 Salmon y cobro único. El cofre vecino en `32038,32121,13` repone hasta 12 Salmon y una Stamped Letter en el guardado diario. [Guía](https://tibia.fandom.com/wiki/Captain_Iglues_Treasure_Quest) | Recorrer la cueva con cuerda y verificar el cobro en Astra. Verificar la reposición en una instancia aislada y probar `salmon → yes` con Amber. |
| ☐ | Circle Room Quest | Sin cruce en el inventario actual | Ubicar la entrada y destino de esta ruta; comprobar el acceso, los objetos de premio y la salida con un personaje normal. Referencia para la búsqueda: Dwarven Axe. |
| ☐ | Citizen Outfits Quest | Sin cruce en el inventario actual | Ubicar al NPC de este atuendo, validar cada complemento, sus insumos y la aplicación del look para ambos sexos. Referencia para la búsqueda: Citizen Outfit - Addon 1. |
| ☐ | Citizen Outfits Quest on Rook | Sin cruce en el inventario actual | Ubicar al NPC de este atuendo, validar cada complemento, sus insumos y la aplicación del look para ambos sexos. |
| ☐ | Crusader Helmet Quest | Sin cruce en el inventario actual | Ubicar la fuente de la recompensa de esta entrada y cotejar su Client ID; probar requisito, entrega y segundo intento. Referencia para la búsqueda: Crusader Helmet. |
| ☐ | Crystal Wand Quest | Sin cruce en el inventario actual | Ubicar la fuente de la recompensa de esta entrada y cotejar su Client ID; probar requisito, entrega y segundo intento. Referencia para la búsqueda: Crystal Wand. |
| ☐ | Darashia Dragon Quest | Sin cruce en el inventario actual | Ubicar la entrada y destino de esta ruta; comprobar el acceso, los objetos de premio y la salida con un personaje normal. Referencia para la búsqueda: Life Ring. |
| ☐ | Dark Armor Quest | Sin cruce en el inventario actual | Ubicar la fuente de la recompensa de esta entrada y cotejar su Client ID; probar requisito, entrega y segundo intento. Referencia para la búsqueda: Dark Armor. |
| ☐ | Dead Archer Quest | Sin cruce en el inventario actual | Identificar en la guía el primer paso y el cierre de esta entrada; localizar el NPC u objeto en Nexa y registrar una prueba de extremo a extremo. Referencia para la búsqueda: Bow. |
| ☐ | Deeper Fibula Quest | Sin cruce en el inventario actual | Identificar en la guía el primer paso y el cierre de esta entrada; localizar el NPC u objeto en Nexa y registrar una prueba de extremo a extremo. Referencia para la búsqueda: Dwarven Ring. |
| ☐ | Demona Ring Quest | Sin cruce en el inventario actual | Ubicar la fuente de la recompensa de esta entrada y cotejar su Client ID; probar requisito, entrega y segundo intento. Referencia para la búsqueda: Energy Ring. |
| ☐ | Double Hero Quest | Sin cruce en el inventario actual | Identificar en la guía el primer paso y el cierre de esta entrada; localizar el NPC u objeto en Nexa y registrar una prueba de extremo a extremo. Referencia para la búsqueda: Club Ring. |
| ☐ | Dragon Corpse Quest | OTBM: suelo 593 en `32166,32216,8`, trigo 3653 en `32165,32218,9` y campos de fuego alrededor del cuerpo UID 64122 en `32179,32224,9`. El cobro, el reintento y el bloqueo del segundo cobro pasaron prueba Lua. [Guía 8.60](https://tibia-wiki.com/8.60/en/quests/Dragon_Corpse_Quest) | Probar en Astra la pala, la guadaña, el paso por fuego y la vuelta a pie. Verificar entrega de la bolsa con Copper Shield y Legion Helmet (102 oz en total). |
| ☐ | Dragon Tower Quest | Sin cruce en el inventario actual | Ubicar la entrada y destino de esta ruta; comprobar el acceso, los objetos de premio y la salida con un personaje normal. Referencia para la búsqueda: Bow. |
| ☐ | Druid Outfits Quest on Rook | Sin cruce en el inventario actual | Ubicar al NPC de este atuendo, validar cada complemento, sus insumos y la aplicación del look para ambos sexos. |
| ☐ | Edron Goblin Quest | Sin cruce en el inventario actual | Ubicar la entrada y destino de esta ruta; comprobar el acceso, los objetos de premio y la salida con un personaje normal. Referencia para la búsqueda: Silver Amulet. |
| ☐ | Elephant Tusk Quest | Sin cruce en el inventario actual | Ubicar la fuente de la recompensa de esta entrada y cotejar su Client ID; probar requisito, entrega y segundo intento. |
| ☐ | Elvenbane Quest | Sin cruce en el inventario actual | Identificar en la guía el primer paso y el cierre de esta entrada; localizar el NPC u objeto en Nexa y registrar una prueba de extremo a extremo. Referencia para la búsqueda: Blank Rune. |
| ☐ | Emperor's Cookies Quest | Sin cruce en el inventario actual | Identificar en la guía el primer paso y el cierre de esta entrada; localizar el NPC u objeto en Nexa y registrar una prueba de extremo a extremo. Referencia para la búsqueda: Bag. |
| ☐ | Exchange Quests | Sin cruce en el inventario actual | Desglosar los intercambios históricos por NPC; probar insumo, cantidad, recompensa y si cada intercambio es repetible. |
| ☐ | Explorer Brooch Quest | Sin cruce en el inventario actual | Ubicar la fuente de la recompensa de esta entrada y cotejar su Client ID; probar requisito, entrega y segundo intento. Referencia para la búsqueda: Explorer Brooch. |
| ☐ | Fanfare Quest | Sin cruce en el inventario actual | Identificar en la guía el primer paso y el cierre de esta entrada; localizar el NPC u objeto en Nexa y registrar una prueba de extremo a extremo. Referencia para la búsqueda: Fanfare. |
| ☐ | Fire Axe Quest | Sin cruce en el inventario actual | Ubicar la fuente de la recompensa de esta entrada y cotejar su Client ID; probar requisito, entrega y segundo intento. Referencia para la búsqueda: Dragon Necklace. |
| ☐ | Fishing Box Quest | Sin cruce en el inventario actual | Identificar en la guía el primer paso y el cierre de esta entrada; localizar el NPC u objeto en Nexa y registrar una prueba de extremo a extremo. Referencia para la búsqueda: Green Perch. |
| ☐ | Formorgar Mines Quest | Sin cruce en el inventario actual | Confirmar qué misiones de The Ice Islands comparten esta entrada y probar descenso, puertas y regreso. |
| ☐ | Formorgar Mines Hoist Quest | Sin cruce en el inventario actual | Revisar el elevador, niveles de origen y destino, condición de acceso y retorno. |
| ☐ | Frost Dragon Quest | Sin cruce en el inventario actual | Ubicar la entrada y destino de esta ruta; comprobar el acceso, los objetos de premio y la salida con un personaje normal. Referencia para la búsqueda: Bullseye Potion. |
| ☐ | Geomancer Quest | Sin cruce en el inventario actual | Identificar en la guía el primer paso y el cierre de esta entrada; localizar el NPC u objeto en Nexa y registrar una prueba de extremo a extremo. Referencia para la búsqueda: Dwarven Ring. |
| ☐ | Ghoul Room Quest | Sin cruce en el inventario actual | Ubicar la entrada y destino de esta ruta; comprobar el acceso, los objetos de premio y la salida con un personaje normal. Referencia para la búsqueda: Club Ring. |
| ☐ | Giant Smithhammer Quest | Sin cruce en el inventario actual | Ubicar la fuente de la recompensa de esta entrada y cotejar su Client ID; probar requisito, entrega y segundo intento. Referencia para la búsqueda: Giant Smithhammer. |
| ☐ | Goblin Temple Quest | Entrada `32002,32212,7` con suelo 593 y descenso cotejado en el OTBM. UID 64123 en `31973,32209,12` y UID 64124 en `31977,32209,12`. Los premios, el vial de leche y el reintento pasaron pruebas Lua con objetos simulados. [Guía 8.60](https://tibia-wiki.com/8.60/en/quests/Goblin_Temple_Quest) | Recorrer desde la cueva premium con pala y cuerda, comprobar ambos cobros únicos en Astra y llevar la sartén a Billy. |
| ☐ | Griffin Shield Quest | Sin cruce en el inventario actual | Ubicar la fuente de la recompensa de esta entrada y cotejar su Client ID; probar requisito, entrega y segundo intento. Referencia para la búsqueda: Dwarven Axe. |
| ☐ | Heaven Blossom Quest | Sin cruce en el inventario actual | Identificar en la guía el primer paso y el cierre de esta entrada; localizar el NPC u objeto en Nexa y registrar una prueba de extremo a extremo. Referencia para la búsqueda: Heaven Blossom. |
| ☐ | The Hunt for the Sea Serpent Quest | Sin cruce en el inventario actual | Probar el acceso con el NPC, preparativos de la expedición y entrada/salida del área de caza. |
| ☐ | Hydra Egg Quest | Sin cruce en el inventario actual | Ubicar la fuente de la recompensa de esta entrada y cotejar su Client ID; probar requisito, entrega y segundo intento. Referencia para la búsqueda: Hydra Egg. |
| ☐ | Into The Bone Pit Quest | Sin cruce en el inventario actual | Ubicar la entrada y destino de esta ruta; comprobar el acceso, los objetos de premio y la salida con un personaje normal. Referencia para la búsqueda: Death Ring. |
| ☐ | Inukaya Quest | Sin cruce en el inventario actual | Identificar en la guía el primer paso y el cierre de esta entrada; localizar el NPC u objeto en Nexa y registrar una prueba de extremo a extremo. Referencia para la búsqueda: Rainbow Trout. |
| ☐ | Iron Hammer Quest | Sin cruce en el inventario actual | Ubicar la fuente de la recompensa de esta entrada y cotejar su Client ID; probar requisito, entrega y segundo intento. Referencia para la búsqueda: Iron Hammer. |
| ☐ | Iron Ore Quest | Sin cruce en el inventario actual | Ubicar la fuente de la recompensa de esta entrada y cotejar su Client ID; probar requisito, entrega y segundo intento. Referencia para la búsqueda: Iron Ore. |
| ☐ | Isle of the Mists Quest | Sin cruce en el inventario actual | Identificar en la guía el primer paso y el cierre de esta entrada; localizar el NPC u objeto en Nexa y registrar una prueba de extremo a extremo. Referencia para la búsqueda: Small Emerald. |
| ☐ | Kingdom of Kormarak Quest | Sin cruce en el inventario actual | Identificar en la guía el primer paso y el cierre de esta entrada; localizar el NPC u objeto en Nexa y registrar una prueba de extremo a extremo. Referencia para la búsqueda: Brass Armor. |
| ☐ | Kissing a Pig Quest | Sin cruce en el inventario actual | Probar acceso de nivel 60, las ocho misiones, el sello de Banshees como requisito y la resolución con Shantalla. |
| ☐ | Knight Outfits Quest | Sin cruce en el inventario actual | Ubicar al NPC de este atuendo, validar cada complemento, sus insumos y la aplicación del look para ambos sexos. Referencia para la búsqueda: Knight Outfit - Addon 1. |
| ☐ | Lion Trophy Quest | Sin cruce en el inventario actual | Ubicar la fuente de la recompensa de esta entrada y cotejar su Client ID; probar requisito, entrega y segundo intento. Referencia para la búsqueda: Lion Trophy. |
| ☐ | Lone Medusa Quest | Sin cruce en el inventario actual | Identificar en la guía el primer paso y el cierre de esta entrada; localizar el NPC u objeto en Nexa y registrar una prueba de extremo a extremo. Referencia para la búsqueda: Black Pearl. |
| ☐ | Longsword Quest | Sin cruce en el inventario actual | Ubicar la fuente de la recompensa de esta entrada y cotejar su Client ID; probar requisito, entrega y segundo intento. Referencia para la búsqueda: Blank Rune. |
| ☐ | Mad Mage Room Quest | Sin cruce en el inventario actual | Ubicar la entrada y destino de esta ruta; comprobar el acceso, los objetos de premio y la salida con un personaje normal. Referencia para la búsqueda: Hat of the Mad. |
| ☐ | Mage Outfits Quest | Sin cruce en el inventario actual | Ubicar al NPC de este atuendo, validar cada complemento, sus insumos y la aplicación del look para ambos sexos. Referencia para la búsqueda: Mage Outfit - Addon 1. |
| ☐ | Marlin Trophy Quest | Sin cruce en el inventario actual | Ubicar la fuente de la recompensa de esta entrada y cotejar su Client ID; probar requisito, entrega y segundo intento. Referencia para la búsqueda: Marlin Trophy. |
| ☐ | Mastermind Potion Quest | Sin cruce en el inventario actual | Ubicar la fuente de la recompensa de esta entrada y cotejar su Client ID; probar requisito, entrega y segundo intento. Referencia para la búsqueda: Green Perch. |
| ☐ | Medusa Shield Quest | Sin cruce en el inventario actual | Ubicar la fuente de la recompensa de esta entrada y cotejar su Client ID; probar requisito, entrega y segundo intento. Referencia para la búsqueda: Blue Robe. |
| ☐ | The Mermaid Marina Quest | Sin cruce en el inventario actual | Confirmar encuentro con Marina, objetos pedidos, entrega y efecto en el progreso relacionado. |
| ☐ | Minotaur Hell Quest | UID 64125 en `32124,32064,12`, UID 64126 en `32127,32065,12` y UID 64127 en `32130,32066,12`. Lua comprobó los premios, el reintento con inventario lleno y el cobro único por cofre y personaje. [Guía 8.60](https://tibia-wiki.com/8.60/en/quests/Minotaur_Hell_Quest) | Recorrer desde el puente de nivel 2 por la cueva principal y el laberinto de lobos. Verificar en Astra los tres premios y la salida. |
| ☐ | Minotaur Leather Quest | Sin cruce en el inventario actual | Identificar en la guía el primer paso y el cierre de esta entrada; localizar el NPC u objeto en Nexa y registrar una prueba de extremo a extremo. Referencia para la búsqueda: Minotaur Leather. |
| ☐ | Mintwallin Cyclops Quest | Sin cruce en el inventario actual | Identificar en la guía el primer paso y el cierre de esta entrada; localizar el NPC u objeto en Nexa y registrar una prueba de extremo a extremo. Referencia para la búsqueda: Chain Armor. |
| ☐ | Naginata Quest | Sin cruce en el inventario actual | Identificar en la guía el primer paso y el cierre de esta entrada; localizar el NPC u objeto en Nexa y registrar una prueba de extremo a extremo. Referencia para la búsqueda: Naginata. |
| ☐ | Nightmare Outfits Quest | Sin cruce en el inventario actual | Ubicar al NPC de este atuendo, validar cada complemento, sus insumos y la aplicación del look para ambos sexos. |
| ☐ | Noble Armor Quest | Sin cruce en el inventario actual | Ubicar la fuente de la recompensa de esta entrada y cotejar su Client ID; probar requisito, entrega y segundo intento. Referencia para la búsqueda: Crown Helmet. |
| ☐ | Nobleman Outfits Quest | Sin cruce en el inventario actual | Ubicar al NPC de este atuendo, validar cada complemento, sus insumos y la aplicación del look para ambos sexos. Referencia para la búsqueda: Nobleman Outfit - Addon 1. |
| ☐ | Nomads Land Quest | Sin cruce en el inventario actual | Verificar acceso asociado a Arito y entrada a la cueva con los objetos de quest. |
| ☐ | Norseman Outfits Quest | Sin cruce en el inventario actual | Ubicar al NPC de este atuendo, validar cada complemento, sus insumos y la aplicación del look para ambos sexos. Referencia para la búsqueda: Norseman Outfit - Addon 1. |
| ☐ | Obsidian Knife Quest | Sin cruce en el inventario actual | Probar entrega de materiales con el herrero, obtención del cuchillo y uso permitido sobre un cadáver válido. |
| ☐ | Orc Fortress Quest | Sin cruce en el inventario actual | Ubicar la entrada y destino de esta ruta; comprobar el acceso, los objetos de premio y la salida con un personaje normal. Referencia para la búsqueda: Fire Sword. |
| ☐ | Orc Shaman Quest | Sin cruce en el inventario actual | Identificar en la guía el primer paso y el cierre de esta entrada; localizar el NPC u objeto en Nexa y registrar una prueba de extremo a extremo. Referencia para la búsqueda: Axe Ring. |
| ☐ | Ornamented Shield Quest | Sin cruce en el inventario actual | Ubicar la fuente de la recompensa de esta entrada y cotejar su Client ID; probar requisito, entrega y segundo intento. Referencia para la búsqueda: Bag. |
| ☐ | Panpipe Quest | Sin cruce en el inventario actual | Comprobar la llave 4055 y su puerta en Jakundaf Desert; validar premio y salida. |
| ☐ | Pilgrimage of Ashes Quest | Sin cruce en el inventario actual | Revisar el inicio, cada waypoint de bendición, cobro, pérdida al morir y cierre del diario. |
| ☐ | Pirate Outfits Quest | Sin cruce en el inventario actual | Ubicar al NPC de este atuendo, validar cada complemento, sus insumos y la aplicación del look para ambos sexos. Referencia para la búsqueda: Pirate Outfit - Addon 1. |
| ☐ | Poison Daggers Quest | Sin cruce en el inventario actual | Ubicar la fuente de la recompensa de esta entrada y cotejar su Client ID; probar requisito, entrega y segundo intento. Referencia para la búsqueda: Poison Arrow. |
| ☐ | Power Bolts Quest | Sin cruce en el inventario actual | Ubicar la fuente de la recompensa de esta entrada y cotejar su Client ID; probar requisito, entrega y segundo intento. Referencia para la búsqueda: Burst Arrow. |
| ☐ | Power Ring Quest | Sin cruce en el inventario actual | Ubicar la fuente de la recompensa de esta entrada y cotejar su Client ID; probar requisito, entrega y segundo intento. Referencia para la búsqueda: Bronze Amulet. |
| ☐ | Purple Tome Quest | Sin cruce en el inventario actual | Identificar en la guía el primer paso y el cierre de esta entrada; localizar el NPC u objeto en Nexa y registrar una prueba de extremo a extremo. Referencia para la búsqueda: Purple Tome. |
| ☐ | Rest in Hallowed Ground Quest | Sin cruce en el inventario actual | Identificar en la guía el primer paso y el cierre de esta entrada; localizar el NPC u objeto en Nexa y registrar una prueba de extremo a extremo. Referencia para la búsqueda: Health Potion. |
| ☐ | Ring Quest | Sin cruce en el inventario actual | Ubicar la fuente de la recompensa de esta entrada y cotejar su Client ID; probar requisito, entrega y segundo intento. Referencia para la búsqueda: Sword Ring. |
| ☐ | Scale Armor Quest | Sin cruce en el inventario actual | Ubicar la fuente de la recompensa de esta entrada y cotejar su Client ID; probar requisito, entrega y segundo intento. Referencia para la búsqueda: Scale Armor. |
| ☐ | The Scatterbrained Sorcerer Quest | Sin cruce en el inventario actual | Revisar el NPC de inicio, su lista de entregas y la progresión de cada encargo hasta el premio. |
| ☐ | Serpentine Tower Quest | Sin cruce en el inventario actual | Identificar los pasos reproducibles y su alcance en 8.60; verificar los campos y mecanismos conocidos sin inventar una recompensa final. |
| ☐ | Shadows of Yalahar Quest | Sin cruce en el inventario actual | Verificar inicio, acceso a las instalaciones, encuentros de misión y recompensa de la cadena. |
| ☐ | Shaman Outfits Quest | Sin cruce en el inventario actual | Ubicar al NPC de este atuendo, validar cada complemento, sus insumos y la aplicación del look para ambos sexos. Referencia para la búsqueda: Shaman Outfit - Addon 1. |
| ☐ | Shaman Treasure Quest | Sin cruce en el inventario actual | Ubicar la entrada y destino de esta ruta; comprobar el acceso, los objetos de premio y la salida con un personaje normal. Referencia para la búsqueda: Blank Rune. |
| ☐ | Silver Amulet Quest | Sin cruce en el inventario actual | Ubicar la fuente de la recompensa de esta entrada y cotejar su Client ID; probar requisito, entrega y segundo intento. Referencia para la búsqueda: Silver Amulet. |
| ☐ | Silver Brooch Quest | Sin cruce en el inventario actual | Ubicar la fuente de la recompensa de esta entrada y cotejar su Client ID; probar requisito, entrega y segundo intento. Referencia para la búsqueda: Silver Brooch. |
| ☐ | Sinatuki Quest | Sin cruce en el inventario actual | Identificar en la guía el primer paso y el cierre de esta entrada; localizar el NPC u objeto en Nexa y registrar una prueba de extremo a extremo. Referencia para la búsqueda: Shard. |
| ☐ | Six Rubies Quest | Sin cruce en el inventario actual | Identificar en la guía el primer paso y el cierre de esta entrada; localizar el NPC u objeto en Nexa y registrar una prueba de extremo a extremo. Referencia para la búsqueda: Small Ruby. |
| ☐ | Skeleton Decoration Quest | Sin cruce en el inventario actual | Identificar en la guía el primer paso y el cierre de esta entrada; localizar el NPC u objeto en Nexa y registrar una prueba de extremo a extremo. Referencia para la búsqueda: Shard. |
| ☐ | Skull of Ratha Quest | Sin cruce en el inventario actual | Identificar en la guía el primer paso y el cierre de esta entrada; localizar el NPC u objeto en Nexa y registrar una prueba de extremo a extremo. Referencia para la búsqueda: Black Pearl. |
| ☐ | Small Health Potion Quest | Billy (`32040,32205,7`) canjea Pan (3466) del cofre UID 64124 de Goblin Temple por Small Health Potion (7876) con `hi → pan → yes`. [Guía 8.60](https://tibia-wiki.com/8.60/en/quests/Small_Health_Potion_Quest) | Lua confirma que solo un `yes` completo autoriza el canje. Pasaron los casos sin sartén, inventario lleno, reintento y segunda sartén. Falta caminar desde el templo y repetir los casos en Astra. |
| ☐ | Student Book Quest | Caja 2473 UID 64135 y libro 7879 verificados en el OTBM local en `32097,32187,8`. Lua comprobó cobro único y reintento tras falta de espacio. | Cargar la actualización del mapa y probar en Astra desde la entrada de la Academia. |
| ☐ | Small Ruby Quest | Sin cruce en el inventario actual | Ubicar la fuente de la recompensa de esta entrada y cotejar su Client ID; probar requisito, entrega y segundo intento. Referencia para la búsqueda: Small Ruby. |
| ☐ | Spike Sword Quest | Sin cruce en el inventario actual | Ubicar la fuente de la recompensa de esta entrada y cotejar su Client ID; probar requisito, entrega y segundo intento. Referencia para la búsqueda: Spike Sword. |
| ☐ | The Spirit Will Get You Quest | Sin cruce en el inventario actual | Identificar en la guía el primer paso y el cierre de esta entrada; localizar el NPC u objeto en Nexa y registrar una prueba de extremo a extremo. |
| ☐ | Stealth Ring Quest | Sin cruce en el inventario actual | Ubicar la fuente de la recompensa de esta entrada y cotejar su Client ID; probar requisito, entrega y segundo intento. Referencia para la búsqueda: Protection Amulet. |
| ☐ | Steel Helmet Quest | Sin cruce en el inventario actual | Ubicar la fuente de la recompensa de esta entrada y cotejar su Client ID; probar requisito, entrega y segundo intento. Referencia para la búsqueda: Steel Helmet. |
| ☐ | Strong Potions Quest | Sin cruce en el inventario actual | Ubicar la fuente de la recompensa de esta entrada y cotejar su Client ID; probar requisito, entrega y segundo intento. Referencia para la búsqueda: Strong Mana Potion. |
| ☐ | Summoner Outfits Quest | Sin cruce en el inventario actual | Ubicar al NPC de este atuendo, validar cada complemento, sus insumos y la aplicación del look para ambos sexos. Referencia para la búsqueda: Summoner Outfit - Addon 1. |
| ☐ | The Sweaty Cyclops Quest | Sin cruce en el inventario actual | Verificar con A Sweaty Cyclops cada receta histórica, materiales y entrega del acero correspondiente. |
| ☐ | Throwing Star Quest | Sin cruce en el inventario actual | Ubicar la fuente de la recompensa de esta entrada y cotejar su Client ID; probar requisito, entrega y segundo intento. Referencia para la búsqueda: Throwing Star. |
| ☐ | Time Ring Quest | Sin cruce en el inventario actual | Ubicar la fuente de la recompensa de esta entrada y cotejar su Client ID; probar requisito, entrega y segundo intento. Referencia para la búsqueda: Crystal Ball. |
| ☐ | To Appease the Mighty Quest | Sin cruce en el inventario actual | Identificar en la guía el primer paso y el cierre de esta entrada; localizar el NPC u objeto en Nexa y registrar una prueba de extremo a extremo. Referencia para la búsqueda: Platinum Coin. |
| ☐ | To Blind the Enemy Quest | Sin cruce en el inventario actual | Identificar en la guía el primer paso y el cierre de esta entrada; localizar el NPC u objeto en Nexa y registrar una prueba de extremo a extremo. Referencia para la búsqueda: Elven Amulet. |
| ☐ | To Outfox a Fox Quest | Sin cruce en el inventario actual | Probar el encargo de minotauros, el acceso a la guarida de Horned Fox y el cobro cuando se cumplen los requisitos. |
| ☐ | Tomes of Knowledge Quest | Sin cruce en el inventario actual | Ubicar todos los tomos del corte 8.60 y probar la entrega a Cael, el requisito de acceso y premios escalonados. |
| ☐ | Top of the City Quest | Sin cruce en el inventario actual | Ubicar la entrada y destino de esta ruta; comprobar el acceso, los objetos de premio y la salida con un personaje normal. Referencia para la búsqueda: Heaven Blossom. |
| ☐ | Tower Defence Quest | Sin cruce en el inventario actual | Revisar el combate con Goblin Leader, a quién se concede la contraseña y su efecto en el acceso y la entrega de flechas. |
| ☐ | Treasure Hunt Quest | Sin cruce en el inventario actual | Confirmar que el papel de pirata inicia la cadena; verificar mapa/pistas, excavación, destino y recompensa. |
| ☐ | Treasure Island Quest | Sin cruce en el inventario actual | Ubicar la entrada y destino de esta ruta; comprobar el acceso, los objetos de premio y la salida con un personaje normal. |
| ☐ | Troll Cave Quest | Sin cruce en el inventario actual | Ubicar la entrada y destino de esta ruta; comprobar el acceso, los objetos de premio y la salida con un personaje normal. Referencia para la búsqueda: Brass Legs. |
| ☐ | Troll Sabotage Quest | Sin cruce en el inventario actual | Identificar en la guía el primer paso y el cierre de esta entrada; localizar el NPC u objeto en Nexa y registrar una prueba de extremo a extremo. Referencia para la búsqueda: Elvenhair Rope. |
| ☐ | Vampire Hunter Quest | Sin cruce en el inventario actual | Verificar acceso a los jefes, obtención y entrega de Vampire Lord Tokens y progreso por rangos. |
| ☐ | Vampire Shield Quest | Sin cruce en el inventario actual | Ubicar la fuente de la recompensa de esta entrada y cotejar su Client ID; probar requisito, entrega y segundo intento. Referencia para la búsqueda: Black Pearl. |
| ☐ | Voodoo Doll Quest | Sin cruce en el inventario actual | Identificar en la guía el primer paso y el cierre de esta entrada; localizar el NPC u objeto en Nexa y registrar una prueba de extremo a extremo. Referencia para la búsqueda: Magic Light Wand. |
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
| The Beginning | Confirmar equivalencia con la referencia del diario local y verificar el corte 8.60. |
| Tibia Tales | Confirmar equivalencia con la referencia del diario local y verificar el corte 8.60. |
| White Pearl | Confirmar equivalencia con la referencia quest/Ankrahmun/White Pearl/serpentineTowerLever.lua \| quest/Ankrahmun/White Pearl/serpentineTowerTorch.lua y verificar el corte 8.60. |
