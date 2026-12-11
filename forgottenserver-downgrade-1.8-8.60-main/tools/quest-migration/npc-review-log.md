# Registro de revisión NPC 8.60

## 2026-12-05: primer lote contrastado

| NPC fuente | Contraparte Mateuz | Dictamen estático | Pendiente |
|---|---|---|---|
| An Old Dragonlord | `npc/crystalserver/quests/an_old_dragon_lord.lua` | Mantiene el intercambio White Mushroom (3723) → Dragonfetish (3206) y la storage Draconia. | Conversación completa, estado persistente y regreso en Astra. |
| Elathriel | `npc/crystalserver/services/elathriel.lua` | El helper fuente cobra inventario y banco; Mateuz usa `removeMoneyBank` con el mismo flujo; llave Mateuz 2970/AID 3012. | Pago correcto e intento sin efectivo en Astra. |
| Amber | `npc/crystalserver/shops/buy/amber.lua` | El intercambio clásico de notebook/book (2821) por Short Sword (3294) está presente; los nombres se confirmaron en `items.xml`. | Confirmar la rama conversacional y el intercambio en Astra. |
| A Beggar | `npc/crystalserver/quests/a_beggar.lua` | La misión presente es Dark Trails, Update 10.50; fuera de alcance para 8.60. | Mantener fuera del set de quests 8.60; revisar si el NPC/script está asociado al mapa base. |

### An Old Dragonlord: intercambio de salida de Draconia

La revisión de Mateuz encontró que el handler consultaba `Storage.Dragonfetish`, pero ese símbolo no está definido en las storages del proyecto; además, consumía White Mushroom y guardaba el claim antes de comprobar si el Dragonfetish cabía. Reemplacé el claim permanente por la regla verificable de no entregar otro mientras el personaje aún lleva el Dragonfetish: la guía confirma el intercambio White Mushroom → Dragonfetish y la referencia comunitaria consultada indica que se obtiene otro tras usar el anterior. El handler ahora crea el premio con `canDropOnMap=false`, consume el hongo solo después de confirmar la entrega, y revierte el objeto si por alguna razón falla el consumo. Los IDs 3723 y 3206 corresponden a White Mushroom y Dragonfetish en `data/items/items.xml`.

**Estado:** adaptación estática del handoff y reintento por capacidad. No validé Astra ni el consumo en el altar de escape; este intercambio NPC no se marca como funcionalmente concluido hasta probar recompensa, capacidad llena, repetición tras usar el fetiche y ruta de salida. Referencias: [guía Draconia](https://tibia-wiki.com/8.0/en/quests/Draconia_Quest), [TibiaWiki sobre An Old Dragonlord](https://www.tibiawiki.com.br/wiki/An_Old_Dragonlord), [reporte de repetición tras usar el Dragonfetish](https://www.tibiaqa.com/37261/how-often-can-i-get-a-dragonfetish-from-an-old-dragonlord-in-draconia).

La guía de [Short Sword Quest del snapshot 8.60](https://tibia-wiki.com/8.60/en/quests/Short_Sword_Quest) indica el libro negro del cofre del muelle y el intercambio con Amber por Short Sword; el registro de Mateuz coincide estáticamente con item IDs y diálogo. Dark Trails está marcada como Update 10.50 por [TibiaGG](https://tibia.gg/en/wiki/dark-trails), por lo que el arco de A Beggar queda fuera del corte. El update 5.2 también registra Rookgaard, Amber y Short Sword Quest entre lo añadido históricamente ([Update 5.2](https://tibia.gg/en/wiki/update-5-2)).

**Ninguno de estos tres flujos se declara probado por este registro.** Los tres siguen pendientes de Astra. La tabla completa, incluidos los archivos no aplicables, está en `initial-audit/npc-migration-status.csv`.

## 2026-12-05: cruce de alias y NPCs del mapa

| NPC / archivo fuente | Contraparte Mateuz | Dictamen estático | Pendiente |
|---|---|---|---|
| Chrak (`npc/scripts/Chrak.lua`) | `npc/crystalserver/quests/chrak.lua` | XML fuente registra `Chrak`; el handler Mateuz también declara `Chrak`. El flujo existente incluye autorización de batalla en pareja y reporte tras vencer para avanzar a la misión final. La guía 8.60 lista The New Frontier como Update 8.54 y describe 10 misiones, la batalla y el reporte a Chrak antes de New Horizons. Se conserva el flujo Mateuz en vez de copiar el handler fuente que termina una etapa antes. | Confirmar con Astra los storages reales que deja el arena/boss y el handoff Chrak → Ongulf. |
| Siflind (`npc/scripts/Silfind.lua`) | `npc/crystalserver/shops/mixed/siflind.lua` | Alias XML resuelto; etapas de questline y entregas comparadas estáticamente con Ice Islands 8.60; pagos nativos conservan el flujo inventario+banco. | Verificar diálogo, consumos, storages y persistencia en Astra. |
| ChrakNPC (`npc/scripts/ChrakNPC.lua`) | — | No está referenciado por ningún XML NPC fuente. El XML `ChrakNPC.xml` apunta a `Chrak.lua`, no a `ChrakNPC.lua`; no es una misión NPC independiente. El spawn de Mateuz sí usaba el alias `ChrakNPC`, que no coincide con el tipo registrado `Chrak`; corregí el enlace versionado a `Chrak`. | Confirmar aparición y flujo de The New Frontier en Astra; no portar un segundo handler. |

Fuentes históricas: [The New Frontier Quest 8.60](https://tibia-wiki.com/8.60/en/quests/The_New_Frontier_Quest), [The Ice Islands Quest 8.60](https://tibia-wiki.com/8.60/en/quests/The_Ice_Islands). La lista ahora resuelve contrapartes usando el `name` del XML fuente y el `internalNpcName` del script Mateuz, además del nombre de archivo; esto recupera el alias Siflind y evita asumir que todo archivo duplicado está en uso.

### Corrección del registro de spawn de Chrak

La revisión del estado actual encontró que `data/world/OTMap-spawn.xml` todavía registraba `ChrakNPC`, mientras `data/npc/crystalserver/quests/chrak.lua` registra el tipo `Chrak`. El punto de spawn calculado del XML es `(33078,31022,4)`; cambié solo el nombre del NPC en ese spawn para que TFS resuelva el handler existente. No se modificó el OTBM. El Lua de Alkuriuis `ChrakNPC.lua` queda clasificado como duplicado sin XML propio y sin handler adicional que migrar.

**Estado:** el enlace del XML fue corregido estáticamente. No es prueba de que el NPC aparezca en ejecución. La aparición, autorización de dos jugadores, combate y reporte de Mortal Combat siguen pendientes de Astra.


### Revisión de mecánica Siflind

La rama de Siflind en `npc/crystalserver/shops/mixed/siflind.lua` coincide en estático con las etapas de Ice Islands descritas para 8.60: jug (1000 gp), vial of paint, y los cinco turn-ins en orden (5 bat wings, 4 bear paws, 3 bonelord eyes, 2 fish fins, 1 green dragon scale), con sus avances de questline. Los IDs 7243 (empty jug), 7253 (flask with paint) y 8819 (animal cure Mateuz) se verificaron en `data/items/items.xml`. El cobro 1000/400 gp usa `removeMoneyBank`, cuyo helper descuenta inventario y banco como el `removeMoneyNpc` fuente. Sigue pendiente el diálogo con jugador y la validación en Astra. Referencia: [Ice Islands Quest 8.60](https://tibia-wiki.com/8.60/en/quests/The_Ice_Islands).

### Siflind: entrega segura ante falta de capacidad

La revisión de las llamadas de entrega encontró cuatro caminos donde el NPC podía avanzar storage, cobrar dinero o perder la recompensa si el jugador no tenía espacio. Ahora el jug de Nibelor 2 y el vial de pintura de Nibelor 3 se entregan antes de guardar el avance; si el jugador ya lleva el objeto requerido se conserva y no se duplica. La compra de reemplazo por 1000 gp y la cura animal por 400 gp comprueban la entrega antes de cobrar, y retiran el objeto recién creado si el cobro falla. El flujo y los requisitos de la guía 8.60 no cambian.

**Estado:** corregido y revisado estáticamente; no probado en Astra. Pendiente: probar inventario lleno y reintento para ambos encargos, reemplazo de jug con pago inventario/banco e insuficiente, compra de cura con pago e insuficiente, turn-ins en orden, persistencia de storages y diálogo completo. Esta adaptación no se declara funcionalmente concluida. Referencia histórica: [The Ice Islands Quest, snapshot 8.60](https://tibia-wiki.com/8.60/en/quests/The_Ice_Islands).

### Yalahari: entrega de Ghost Charm en Mission 06

La guía 8.60 de In Service of Yalahar confirma que Yalahari envía al jugador al Cemetery Quarter con un Ghost Charm; el siguiente paso lo coloca en el Strange Carving y carga Ghost Residues hasta producir un Charged Ghost Charm. En el fuente Alkuriuis el objeto inicial es 9737; Mateuz lo identifica como 8822 en `items.xml`. El handler Mateuz daba el objeto después de avanzar Questline 34→35 y Mission06=1, lo que podía dejar el progreso guardado si la entrega no cabía. Ahora intenta entregar el charm con `canDropOnMap=false` primero y solo avanza ambas storages tras recibir un item válido.

**Estado:** corrección puntual revisada estáticamente; la cadena completa de Yalahar sigue parcial y Astra pendiente. Verificar el bloqueo por capacidad y reintento, uso del charm sobre el carving, tres residuos, handoff de Charged Ghost Charm a Palimuth o Azerus, storages/questlog y puertas del Cemetery Quarter. Referencia: [In Service of Yalahar Quest, snapshot 8.60](https://tibia-wiki.com/8.60/en/quests/In_Service_of_Yalahar_Quest).

### Nilsor: Waterskin de Cure the Dogs

La guía 8.60 confirma que Nilsor vende su Waterskin por 25 gp para recoger agua de géiser inactivo, y que el jugador entrega siete ingredientes en secuencia antes de recibir acceso al dog sled. El fuente Alkuriuis cobraba primero y luego añadía el objeto con entrega al suelo habilitada. Mateuz ahora crea el Waterskin 7286 con `canDropOnMap=false` antes de cobrar; si no hay espacio, conserva el tópico para reintentar, y si el cobro falla retira el objeto recién creado sin cobrar. No se modificó el orden de ingredientes ni la progresión 20→28/29.

**Estado:** transacción del waterskin revisada estáticamente; no probado en Astra. Pendiente verificar falta de espacio/reintento, pago con inventario y banco, pago insuficiente, los siete turn-ins, persistencia y acceso/regreso del dog sled. Referencia: [The Ice Islands Quest, snapshot 8.60](https://tibia-wiki.com/8.60/en/quests/The_Ice_Islands).


### Enlace de Chrak en los spawns del mapa

El spawn del mapa usaba el nombre `ChrakNPC`, pero el Lua Mateuz registra el tipo exacto `Chrak`. Se respaldó el archivo previo en `C:\ASTRA Global 860\backups\OTMap-spawn.before-chrak-name-20261205.xml` (SHA-256 `8BFE5AEC4DDF9E42FCDDB57B9EE1C09F92CE49BD9524AC3A78CF82512599E7DA`) y se cambió solo el nombre de ese spawn a `Chrak`, en `(33078,31022,4)`. El XML se parsea correctamente; no cuenta como prueba de aparición ni de diálogo en Astra.


### A Prisoner: Mad Mage Room y Paradox Tower

La guía 8.60 confirma que el jugador lleva siete Red Apples y recibe Silver Key 3666 tras responder `PD-D-KS-P-PD` y confirmar cuatro veces. Mateuz usa item 2969 (Silver Key en el catálogo Mateuz), ActionID `Storage.Quest.Key.ID3666` y storage propio. En una relectura del handler encontré que el cambio documentado antes no coincidía con el código: las manzanas se consumían en la primera confirmación y la storage se marcaba antes de comprobar si la llave cabía. Corregí ahora el intercambio para validar las siete manzanas al inicio y volver a comprobarlas al reclamar; la llave se crea primero, las manzanas solo se consumen si se creó, y AID/storage se fijan después del consumo correcto. Si el jugador no tiene sitio o ya no tiene las manzanas, no pierde objetos ni queda marcada la misión y puede reintentar desde la última confirmación. La rama Mateuz `sell rune` se había eliminado en una revisión previa por no procesar el pago desde el diálogo. La reauditoría confirmó que la frase de 50,000 gp es una broma histórica y que el comercio real es la venta de Blank Rune por 10 gp; queda restaurada abajo mediante la ventana de trade. Se conservaron las ramas de Mathemagics: tanto Mad Mage Room como Paradox Tower constan en la referencia 8.60 y el achievement Mathemagician está listado en ese snapshot.

**Pendiente Astra:** recorrer acertijo/confirmaciones, revisar bolsa sin espacio y reintento, comprobar key ID/AID/puerta, storage tras relog y la conversación de Mathemagics. Referencias: [Mad Mage Room Quest 8.60](https://tibia-wiki.com/8.60/en/quests/Mad_Mage_Room_Quest), [The Paradox Tower Quest 8.60](https://tibia-wiki.com/8.60/en/quests/The_Paradox_Tower_Quest), [Mathemagician 8.60](https://tibia-wiki.com/8.60/en/Achievements/Mathemagician).

### A Sleeping Dragon: Wrath of the Emperor

El NPC Mateuz corresponde al diálogo de The Wrath of the Emperor, vigente en 8.60 (Update 8.54). La secuencia utiliza QL27 para el sueño, QL28/Mission09 etapa 2 para la solución y QL29/Mission10 etapa 1 para la entrega Wayfarer → Spiritual Charm. Se cotejó el nombre del premio por separado en los catálogos: source ID 11260 y Mateuz ID 10343; no se debe copiar el ID entre catálogos. Spawn actual registrado en `(33239,31224,20)`.

**Pendiente Astra:** validar la cadena desde jugador normal, diálogo con Wayfarer, premio, storage persistente y regreso. Referencia: [Wrath of the Emperor Quest 8.60](https://tibia-wiki.com/8.60/en/quests/Wrath_of_the_Emperor_Quest).


### A Strange Fellow: entrega de Bill (The Postman Missions)

La guía 8.60 indica preguntar por `hat` cuatro veces hasta que David Brassacres revele su identidad; luego `bill` y `yes` entregan la factura de Kevin. El handler Mateuz mantiene el gate `Mission03 == 1`, el estado de diálogo 6→7 y el avance a etapa 2. El catálogo fuente usa el ID 2329 y Mateuz el 3216, pero ambos `items.xml` los nombran `bill`. Se corrigió una condición con efecto lateral: antes se consumía una factura antes de comprobar que el diálogo estuviera en topic 7. Ahora se valida primero el topic y solo se consume la factura en la confirmación válida.

**Pendiente Astra:** ensayar los cuatro `hat`, confirmar que un `yes` fuera del topic no consuma el Bill, completar la entrega y verificar storage/relogin. Referencia: [The Postman Missions Quest 8.60](https://tibia-wiki.com/8.60/en/quests/The_Postman_Missions_Quest).


### A Majestic Warwolf: Druid Outfit Addon 2

El NPC participa en Druid Outfit Quest, contenido desde 7.8 y presente en el corte 8.60. El Lua fuente y Mateuz coinciden: solo inicia saludo especial con `DruidHatAddon >= 9`; requiere `addon`/`outfit` y confirmación `yes`; entonces registra etapa 10 y concede addon 2 para outfits 148 y 144. La condición de idioma se representa por la storage previa, no por una compra ni entrega de ítems. El spawn que el reporte cruza en el mapa actual aparece en `(33355,31991,16)`; esa ubicación y la apariencia/recompensa para ambos sexos quedan por confirmar visualmente en Astra.

**Dictamen estático:** no se detectó divergencia de mecánica entre Alkuriuis y Mateuz que requiera parche. **Pendiente Astra:** requisito denegado antes de aprender idioma, aceptación, persistencia tras relog, y addons en personajes masculino/femenino. Referencia: [A Majestic Warwolf](https://tibia.gg/en/wiki/a-majestic-warwolf) y [Druid Outfit Quest 8.60](https://tibia-wiki.com/8.60/en/quests/Druid_Outfits_Quest).

### A Restless Soul: The Ice Islands, Formorgar Mines

El diálogo del espíritu informa sobre el culto y debe activarse cuando la Questline está en etapa 37. Source y Mateuz coinciden estáticamente: requisito 37, transición de Questline 37→38 y escrituras Mission10=2 y Mission11=1; no entrega ni consume ítems. Mateuz usa los storages bajo el namespace U8_0, coherente con The Ice Islands (Update 8.0), vigente antes del límite 8.60. No se encontró divergencia de mecánica que requiera parche.

**Pendiente Astra:** confirmar acceso al NPC con storage <37, texto/continuidad en 37, y etapas 38/Quest Log tras relog. Referencia: [The Ice Islands Quest 8.60](https://tibia-wiki.com/8.60/en/quests/The_Ice_Islands).


### A Starving Dog (Sniffler): The Ice Islands, Mission 1

El fuente bloquea el saludo por nombre `Sniffler` salvo cuando Questline=1, después solicita `meat`; si se entrega, avanza Questline 1→2 y Mission01 1→2. Mateuz usa el ID 3577, que su catálogo identifica como `meat` (el catálogo fuente usa ID 2666, también `meat`). La reauditoría encontró que la corrección descrita en este registro no estaba en el handler actual: aceptaba cualquier mensaje `meat` y podía consumirlo fuera del topic correcto. Ahora el saludo `Sniffler` exige Questline=1 y Mission01=1 y establece topic 1; solo dentro de ese topic y con ambas storages vigentes se consume carne y se avanza. Si no se tiene carne, queda el topic para reintentar; tras el éxito se cierra la interacción.

**Pendiente Astra:** con storage sin iniciar llamar `Sniffler` y decir `meat` (sin consumo); con Mission01=1 llamar `Sniffler`, confirmar respuesta, entregar carne, validar storages y que el perro deje de aceptar. Referencia: [The Ice Islands Quest 8.60](https://tibia-wiki.com/8.60/en/quests/The_Ice_Islands); el snapshot describe esta entrega en Befriending the Musher.


### Iskan: inicio de The Ice Islands

El guía 8.60 pide completar Barbarian Test, hablar con Iskan por `mission`, aceptar, alimentar a Sniffler y reportar. El script fuente inicia la primera misión con `Questline < 1`; Mateuz solo la ofrecía cuando la Questline ya era `1`, por lo que un jugador nuevo con storage inicial `-1` no podía arrancarla. Aunque la revisión previa anotaba la corrección, al reabrir el archivo el código aún tenía `== 1`; corregí el handler actual a `< 1`. El retorno por `Questline == 2` sigue avanzando a etapa 3/Mission01 3. Se conserva la condición de Barbarian Test y el acceso a Nibelor según la progresión descrita por la guía.

**Pendiente Astra:** iniciar desde storage inicial, aceptar la misión, terminar Sniffler, reportar a Iskan, revisar el pasaje y persistencia/relogin. Referencia: [The Ice Islands Quest 8.60](https://tibia-wiki.com/8.60/en/quests/The_Ice_Islands).


### Alia: limpieza de contenido post-8.60

Mateuz tenía tres ramas de `adventurer stone` con storage `U9_80` e item 16277. El Adventurer's Stone se añadió en Update 9.80 y no existe en el corte 8.60, así que se retiraron esas ramas del handler de Alia. Se conservaron la sanación, bendiciones y Twist of Fate, que sí forman parte del conjunto clásico. Esto es limpieza de contenido fuera de versión, no una misión nueva ni una prueba de runtime.

**Pendiente Astra:** verificar que las ramas clásicas de sanación y bendición continúen disponibles y que ya no se ofrezca el Adventurer's Stone. Referencias: [Adventurer's Stone 9.80](https://tibia.gg/en/wiki/adventurers-stone), [Alia NPC](https://tibia.gg/en/wiki/alia).


### Limpieza en lote: Adventurer's Stone post-8.60

Se retiró exclusivamente el bloque de entrega/reemplazo de Adventurer's Stone en 14 contrapartes NPC Mateuz: Ferus, Kjesse, Lorietta, Prezil, Amanda, Brewster, Isimov, Kasmir, Maealil, Quentin, Rahkem, Tyrias, Yberius, Cedrik. Sus handlers referían `Storage.Quest.U9_80.AdventurersGuild` y el item 16277, implementado en Update 9.80 (fuera del corte). Se dejaron intactas las ramas vecinas de bendiciones, curación, comercio, viajes y quests clásicas. Este cambio no valida las otras ramas de esos NPCs.

**Pendiente Astra:** revisar las interacciones clásicas que permanecen; comprobar que no haya diálogo ni reemplazo de piedra en esos 14 NPCs. Referencia de versión: [Adventurer's Stone](https://tibia-wiki.com/8.60/en/Items/Adventurers_Stone).


### Limpieza de ramas fuera del corte 8.60 en cuatro NPCs

Se cotejaron actualizaciones y storages de versiones posteriores y se retiraron ramas concretas, manteniendo los flujos clásicos alrededor:

- **Charles:** eliminada la ruta de shortcuts con naufragios aleatorios, `SmallIslands` y storage de The Secret Library (U11.80). Conservadas rutas marítimas y gate de Yalahar (U8.4); las keywords de viaje se registran una sola vez al cargar el NPC.
- **Chief Grarkharok:** eliminada solo la conversación/entrega de Swan Feather Cloak de Threatened Dreams (U11.40). Se conserva Troll Sabotage (U8.2).
- **Muriel:** eliminado Festive Outfits / The First Dragon (U11.02); se conserva Into the Bone Pit (U8.1). En el handoff clásico se alineó la storage para que solo avance si consume el ectoplasm container con muestra y cabe el Death Ring; el contenedor inicial tampoco marca la misión si no pudo entregarse. Los IDs se cotejaron por nombre entre catálogos: source 4863/4864 y Mateuz 4852/131 son contenedores ectoplasm; source 6300 y Mateuz 6299 son Death Ring.
- **Paulie:** eliminado The Rookie Guard Mission 8 (U9.10), incluido el bonus de 50 gp al depositar. Se conserva banca estándar.

**Pendiente Astra:** probar los cuatro diálogos/casos indicados en el tracker, especialmente Muriel con inventario lleno y el depósito normal de Paulie. Referencias: [Threatened Dreams, Update 11.40](https://tibia.gg/en/wiki/threatened-dreams), [The Secret Library, Update 11.80](https://tibia.gg/en/wiki/the-secret-library), [Festive Outfits, Update 11.02](https://www.tibiawiki.com.br/wiki/Festive_Outfits_Quest), [The Rookie Guard, Update 9.10](https://tibia.gg/en/wiki/the-rookie-guard).


### Ajax: Barbarian Outfit, addon de hacha

Se comparó el diálogo por etapas con el fuente de Alkuriuis, el handler Mateuz y la guía histórica 8.60. La cadena requiere haber recibido el regalo de Bron (storage 11), aceptar, entregar 100 iron ore (5880), 1 huge chunk of crude iron (5892), 50 behemoth fangs (5893) y 50 lizard leather (5876), avanzando una etapa por confirmación; al final registra la entrega y espera dos horas antes de conceder addon 1 de los outfits 147 y 143. El timer de 1 hora visible en el archivo corresponde a la rama previa del otro addon y no reemplaza la espera final de 2 horas.

**Dictamen estático:** diálogo, storages, cantidades, consumo y espera final coinciden; no se modificó el script. **Pendiente Astra:** probar gates, rechazos por materiales insuficientes, entrega por cada etapa, timer tras relog y ambos outfits. Referencia: [Barbarian Outfits Quest 8.60](https://tibia-wiki.com/8.60/en/quests/Barbarian_Outfits_Quest).


### A Strange Chalice: exclusión por fecha

No se migra al corte 8.60: el handler Mateuz contiene únicamente el contacto que habilita `AccessLavaTeleport` dentro de Forgotten Knowledge. La ficha histórica registra tanto esa quest como el NPC en Update 11.02, muy posterior al límite del proyecto. No hay una rama clásica independiente que conservar. El candidato queda excluido de portación; si el NPC existe en el mapa Cliente ID, retirar su spawn requiere una revisión separada del mapa para no dejar un NPC sin tipo registrado.

Referencias: [NPC A Strange Chalice](https://tibia.gg/en/wiki/a-strange-chalice), [Forgotten Knowledge](https://tibia.gg/en/wiki/forgotten-knowledge).

### A Dragon Mother: exclusión por fecha

No se migra al corte 8.60: sus únicas ramas otorgan acceso a Baby Dragon y Access Machine dentro de Forgotten Knowledge. La guía histórica fecha la quest en Update 11.02, por lo que no existe una secuencia clásica 8.60 que adaptar. Se registra como contenido fuera de alcance; revisar y retirar su spawn del mapa Cliente ID en una pasada dedicada de mapa para no dejar un NPC posterior a versión.

Referencia: [Forgotten Knowledge](https://tibia.gg/en/wiki/forgotten-knowledge).

### A Frog: sin mecánica de quest

El candidato contiene solamente diálogo de ambientación (príncipe, beso, frog, quest); no hay storage, requisito, consumo, premio ni transición de misión en Alkuriuis o Mateuz. La ficha del NPC lo fecha en Update 8.50, así que puede existir dentro del corte 8.60, pero la frase “I got a quest” es una broma y no un flujo jugable. No se añadió código. Queda pendiente confirmar en Astra que el NPC/mapa y su diálogo carguen correctamente.

Referencia histórica: [A Frog NPC](https://tibia.gg/en/wiki/a-frog).

### A Sweaty Cyclops: conversión original de Soul Orbs

El handler Mateuz estaba entregando 100 Infernal Bolts por Soul Orb (200 en la rama del 1%), pero el handler fuente y la transcripción/nota de capacidad de la guía 8.60 corresponden a 3 bolts por orb, con 1% de probabilidad de 6. Se corrigió a esa distribución. Los IDs entre catálogos no coinciden: el fuente llama Infernal Bolt al 6529 y el catálogo Mateuz al 6528; se conserva el ID Mateuz correcto por nombre. Se añadió una comprobación del peso neto y se restaura el conteo de orbes si no se puede colocar la recompensa, para evitar pérdida por capacidad o falta de espacio en contenedor. Las demás ramas de intercambio de metales coinciden en los requisitos generales: Crown Armor, Dragon Shield, Devil Helmet y Giant Sword tras la entrega inicial de tres Bast Skirts.

**Pendiente Astra:** probar primero la entrega de tres Bast Skirts, cada metal, cálculo/aleatoriedad de bolts, capacidad justo por debajo/encima del mínimo, inventario lleno y conservación de orbes ante fallo. Referencia: [The Sweaty Cyclops Quest 8.60](https://tibia-wiki.com/8.60/en/quests/The_Sweaty_Cyclops_Quest).

### Al Dee: Pick Quest

La guía histórica 8.60 indica conseguir un Small Axe y cambiarlo con Al Dee por una Pick. El handler Mateuz implementa el intercambio por keyword `pick`, pide confirmación `yes`, consume una unidad y no marca una storage que impediría repetirlo. Los identificadores entre catálogos son distintos pero los nombres coinciden: Alkuriuis 2559/2553 = Small Axe/Pick; Mateuz 3462/3456 = Small Axe/Pick. Encontré que la implementación podía consumir el Small Axe antes de una entrega que fallara; ahora crea la Pick con `canDropOnMap=false` primero y solo consume el hacha si la Pick llegó al inventario. El diálogo deja claro que se conserve el hacha si falta espacio.

**Estado:** transacción estática corregida; Astra pendiente. Comprobar con personaje normal que sin Small Axe no lo intercambie, con uno consuma exactamente uno, entregue una Pick y permita repetir solo llevando otro Small Axe; revisar capacidad llena y reintento. Referencia: [Pick Quest 8.60](https://tibia-wiki.com/8.60/en/quests/Pick_Quest).

### A Dead Bureaucrats 1–4: Pits of Inferno

La secuencia de cuatro NPCs conserva el flujo histórico de formularios (411, 287, 145 y 356) y sus storages. Mateuz contenía además en los cuatro NPCs una ruta `bribe` por 10,000 gp que escribía directamente la etapa 9 y permitía saltar el circuito de formularios. Esa rama no aparece en el script de referencia ni en la guía 8.60, que exige obtener el permiso/formulario pasando por los burócratas; se retiró el bypass y se dejó el flujo clásico.

**Pendiente Astra:** recorrer el circuito completo con personaje normal, confirmar cada formulario/storage y verificar que hablar de `bribe` ya no conceda permiso ni consuma dinero. Referencia: [The Pits of Inferno Quest 8.60](https://tibia-wiki.com/8.60/en/quests/The_Pits_of_Inferno_Quest).

### Baa'leal: saludo de la facción Efreet

Se comparó el script fuente, Mateuz y The Djinn War - Efreet Faction 8.60. El destino de la misión sí es Thais, donde está Partos: la guía coincide con Mateuz y contradice el texto de Alkuriuis que menciona Carlin, así que no se alteró esa parte. En cambio, el saludo Mateuz solo rechazaba a quien no decía `djanni'hah`; no aplicaba el soulfire histórico. Se restauró el comportamiento fuente: saludo incorrecto mientras no exista ya la condición de fuego, efecto visual, daño retrasado de 150 por 2 segundos durante 150 ticks, mensaje y cierre de conversación. Al tener la condición o usar el saludo secreto, continúa el diálogo normal.

**Pendiente Astra:** confirmar daño acumulado/duración, que el saludo secreto evita el fuego, que un segundo intento después del fuego permite hablar, y que un miembro Marid sigue bloqueado; completar reporte Partos y premio de 600 gp. Referencia: [The Djinn War - Efreet Faction 8.60](https://tibia-wiki.com/8.60/en/quests/The_Djinn_War_Efreet_Faction).

### Albinius y A Weakened Forest Fury: exclusión por fecha

Ambos candidatos corresponden exclusivamente a Forgotten Knowledge: Albinius recibe tomos y materiales para el templo/portales y Weakened Forest Fury inicia la restauración de Desecrated Glade. Las fichas históricas los fechan en Update 11.02, posterior a 8.60. No se deben portar como misiones clásicas. Sus archivos revscript Mateuz todavía contienen esos diálogos; quedan apuntados para una limpieza coordinada de scripts/spawns del mapa porque esta pasada no modificó el mapa ni desregistró NPCs que podrían seguir presentes allí.

Referencias: [Albinius](https://tibia.gg/en/wiki/albinius), [Weakened Forest Fury](https://tibia.gg/en/wiki/weakened-forest-fury), [Forgotten Knowledge](https://tibia.gg/en/wiki/forgotten-knowledge).

### A Bearded Woman: diálogo de ambientación, sin quest mecánica

El nombre aparece en la cola por coincidencias de texto, pero el handler fuente y el Mateuz solo desarrollan la historia del actor, Captain Kid y Princess Lumelia. No hay storages, requisitos, consumo de objetos, recompensa ni transición de misión. La ficha del NPC lo fecha en Update 8.50, dentro del límite 8.60. Se registra como descarte de falso positivo, no como quest migrada.

**Pendiente Astra:** confirmar que el NPC está en el mapa previsto y que el canal presenta el diálogo sin errores. Referencia histórica: [A Bearded Woman](https://tibia.gg/en/wiki/a-bearded-woman).

### Limpieza de NPCs Forgotten Knowledge 11.02 sin spawn en el mapa actual

Se retiraron del data pack Mateuz los scripts puros de Albinius, A Dragon Mother, A Strange Chalice y A Weakened Forest Fury: todos contienen solamente ramas de Forgotten Knowledge, introducida en 11.02, y no tienen mecánicas reutilizables de 8.60. Antes de retirarlos se verificó el cruce OTBM/TSV de esta instancia: `map_spawn_count=0` para los cuatro nombres. No se tocó el mapa ni se cambió ningún NPC clásico. El tracker registra los cuatro archivos eliminados y mantiene pendiente verificar el arranque del servidor.

**Pendiente:** iniciar TFS y revisar el log de carga para confirmar que ningún XML/script externo declare esos NPCs; la ausencia de spawn en el mapa no sustituye esa validación de arranque.

### Alesar: misión de la Tear of Daraman

La misión de Alesar coincide con la guía 8.60: solo se inicia después de Mission01=3; `yes` pone Mission02=1; el objeto Tear of Daraman (source ID 2346, Mateuz ID 3233, nombres iguales) y Mission02=2 permiten entregarla; se consume una Tear y la etapa avanza a 3 para reportar con Malor. Se corrigieron dos divergencias de implementación: se quitó un `dofile` que apuntaba a `data/npc/alesar_functions.lua`, archivo inexistente; el callback completo ya estaba en el propio NPC. También se retiró el helper duplicado `data/npc/crystalserver/quests/alesar_functions.lua`, sin referencias dentro del repo. Por último se eliminó la escritura temprana de `DoorToMaridTerritory`; el fuente de Alkuriuis solo la marca al concluir con Malor la misión 3, y no se encontró ningún lector en el datapack.

**Pendiente Astra:** confirmar que Alesar se registra sin error de `dofile`, gates de Mission01/Mission02, entrega repetida o faltante de Tear, persistencia y liberación del comercio tras Malor. Referencia: [The Djinn War - Efreet Faction 8.60](https://tibia-wiki.com/8.60/en/quests/The_Djinn_War_Efreet_Faction).


### Ahmet: The Thieves Guild y Steal From Thieves

La fuente Alkuriuis incluye dos flujos clásicos de Ahmet. En The Thieves Guild, `documents` acepta Mission04=2 y pasa a 3; matar un Nomad debe pasar a 4; al volver, Ahmet pide 1,000 gp y entrega Deed of Ownership, dejando Mission04=5. El Mateuz preguntaba por una storage `RewardOasis` que no tenía ninguna escritura en el datapack, por lo que la oferta era inalcanzable. Se cambió la condición a Mission04=4 y se incorporó un `CreatureEvent` de muerte registrado al iniciar sesión, que solo avanza al personaje que mata un monstruo llamado Nomad mientras está en etapa 3. El pago quedó limitado al dinero en inventario (`removeMoney`), en concordancia con la interacción de NPC fuente. El ID fuente 8694 se corresponde con el ID Mateuz 7866 por nombre de item.

Se retiró además la rama `{book}` de Threatened Dreams, introducida después del corte 8.60. Se conservó el diálogo y el intercambio separados de Steal From Thieves: aceptar la misión, devolver la bolsa (fuente 7587 / Mateuz 235), y cobrar 100 gp y 100 brown mushrooms (fuente 2148/2789; Mateuz 3031/3725).

**Estado:** adaptación estática; Astra pendiente. Probar con un personaje de prueba en Mission04=2 y sin estado, comprobar que el diálogo no salte a la recompensa; aceptar, matar un Nomad y verificar transición 3→4; intentar pagar sin 1,000 gp transportados aunque tenga saldo bancario; pagar, comprobar un Deed of Ownership y etapa 5; reloguear y confirmar persistencia y que no pueda cobrar otra vez. Revisar también Steal From Thieves de forma independiente, incluida la bolsa consumida y cada cantidad de premio.

Referencia histórica: [The Thieves Guild Quest 8.60](https://tibia-wiki.com/8.60/en/quests/The_Thieves_Guild_Quest), [Steal From Thieves Quest 8.60](https://tibia-wiki.com/8.60/en/quests/Steal_From_Thieves_Quest). La guía 8.60 documenta que Ahmet pide matar al menos un Nomad y luego ofrece el Deed of Ownership por 1,000 gp.


### Alexander: primera varita/rod para magos

Se contrastó el diálogo de misión de Alkuriuis con el branch Mateuz: `first wand` o `first rod`, confirmación `yes` y cancelación `no`; solo Sorcerer y Druid califican, y `Storage.FirstMageWeapon` evita reclamarlo otra vez. Las recompensas conservan el nombre histórico: Alkuriuis 2190 Wand of Vortex y 2182 Snakebite Rod; Mateuz 3074 y 3066 respectivamente, confirmados por `items.xml`. No hizo falta modificar esta mecánica. Se dejó fuera de esta revisión el catálogo general de comercio de Alexander, que requiere inventario histórico separado; aquí se califica únicamente su primer arma de mago.

**Estado:** coincidencia estática con 8.60; Astra pendiente. Probar con Sorcerer y Druid nuevos que la recompensa sea correcta, cancelación sin storage, segundo intento bloqueado, personaje no-mago rechazado, capacidad y persistencia tras relog.


### Angelina: salida de Dark Cathedral

La mecánica de rescate en Angelina ya daba el dato de Lynda en Thais y avanzaba `AddonWand`/`DefaultStart`. Sin embargo, al volver a hablarle el texto ofrecía teletransportar al jugador fuera, pero el `yes` no hacía nada. Se restauró el branch de Alkuriuis: con `AddonWand >= 1`, `yes` mueve al jugador a (32659, 32340, 7) y genera el efecto de teletransporte. En el primer `yes` se conserva la respuesta y el avance original; no da un premio material. La guía histórica 8.60 confirma que Angelina entrega el contacto de Lynda al ser liberada.

**Estado:** adaptación estática; Astra pendiente. Verificar rescate y primer diálogo, volver a saludar, aceptar teleport, comprobar destino y efecto, y asegurar que el branch no repita progreso ni robe la primera interacción. Referencia: [Summoner Outfits Quest 8.60](https://tibia-wiki.com/8.60/en/quests/Summoner_Outfits_Quest).


### Angelo y Gareth: descarte de ramas posteriores a 8.60

Se revisaron ambos scripts junto con el TSV de candidatos y el spawn del OTBM asociado a esta revisión: `map_spawn_count=0` para los dos nombres. En Alkuriuis y Mateuz, Angelo solo contiene misiones de Cults of Tibia (Update 11.40) y Museum of Tibian Arts; Gareth solo contiene la cadena del museo y sus extensiones posteriores. No hay ramas de misión reutilizables de Tibia 8.60. Se retiraron los dos scripts NPC de Mateuz para no cargar esos sistemas en el servidor clásico; no se modificó el OTBM.

**Pendiente:** iniciar TFS y revisar el log de carga de scripts; comprobar que no haya registros externos del NPC fuera del mapa QA empleado. No cuenta como migración de quest 8.60 ni como prueba de Astra. Referencias: [Cults of Tibia](https://tibia.gg/en/wiki/cults-of-tibia), documentada como Update 11.40; [Museum of Tibian Arts](https://tibiaxp.com/en/locais/museum-of-tibian-arts.html), área de la cadena post-8.60.


### Addoner: excluir el vendedor centralizado de addons

La fuente Alkuriuis tiene un `Addoner.xml` que registra un NPC central para comprar varios addons con listas de objetos y storages compartidas. No es uno de los NPC oficiales de las misiones originales: sustituye a múltiples quest givers por un vendedor único. El tracker de la instancia OTBM/TSV marca cero spawns para Addoner y Mateuz no declara contraparte. No se portó este sistema custom. Esto no cierra las misiones originales de outfits: esas siguen en revisión bajo sus NPCs históricos y deben conservar sus requisitos individuales. No se cambió mapa ni código Mateuz.

**Estado:** fuera del alcance como NPC custom; las quest originales asociadas aún requieren revisión individual en sus NPCs canónicos.


### Angus y Mortimer: corrección parcial de entregas del Explorer Society

La guía 8.60 conserva ambos como representantes a los que se puede devolver el Skull of Ratha y el Giant Smithhammer. En los dos handlers Mateuz las ramas eran inalcanzables porque comprobaban `SkullOfRatha.Bag1 == 1` y `GiantSmithHammer.Hammer == 1`, pero no se encontró ninguna escritura que iniciara esas storages. Además, el hammer intentaba consumir server item 12510 (Hammer of Mighty Cheating) aunque el catálogo Mateuz identifica el Giant Smithhammer como server item 3208; se guardaba un campo `Hamer` distinto del campo leído; y ambas entregas omitían la recompensa fuente de 2 platinum coins + 50 gold (250 gp). Se corrigieron requisitos a estado incompleto (`< 1`), consumo del item correcto, storage consistente y recompensa mapeada al catálogo Mateuz: platinum coin 3035 y gold coin 3031. El skull fuente 2320 corresponde al Mateuz 3207 por nombre.

También se eliminó de Angus y Mortimer el diálogo de entrega de Explorer Brooch, que no aparece en ninguno de los dos scripts fuente; se conserva su oferta de venta de 50 gp en el shop. La guía histórica describe la devolución de Ratha por 250 gp y el flujo del hammer en esas mismas NPCs.

**Estado parcial, no cierre de Angus/Mortimer:** aún falta cotejar las cadenas completas del Explorer Society y The New Frontier, cada storage/objeto de las misiones, handoffs Angus↔Mortimer, tasas/reintentos y comercio. Astra no ejecutada. Referencia: [The Explorer Society Quest 8.60](https://tibia-wiki.com/8.60/en/quests/The_Explorer_Society_Quest), secciones Additional 5/6.

**Revisión detallada de los handoffs Angus/Mortimer (estática):** el script fuente 8.60 de Alkuriuis y ambos handlers Mateuz consumen un Skull of Ratha o un Giant Smithhammer después del `yes`; la negativa cierra el tema sin consumir. El catálogo Mateuz confirma `3207 = skull of Ratha`, `3208 = giant smithhammer`, `3035 = platinum coin` y `3031 = gold coin`. El cruce con TibiaWiki confirma que Skull of Ratha y Giant Smithhammer valen 250 gp y que Angus y Mortimer figuran como compradores; la recompensa histórica fuente, 2 platinum + 50 gold, suma 250 gp. Las ramas Mateuz usan una storage distinta por entrega, escriben `1` tras retirar el objeto y bloquean un segundo hand-in. Se comprobó la existencia del spawn de ambos NPCs en el TSV de la instancia; esta evidencia estática no demuestra que el personaje llegue al NPC ni que el mapa permita el recorrido.

**Corrección estática posterior (11-12-2026):** ambos NPCs ahora insertan las dos pilas de monedas antes de consumir el artefacto. Si no caben, se retiran las pilas parciales y el jugador conserva el objeto y la storage; si no se puede retirar el artefacto, las monedas se revierten. El código usa `Game.createItem` y `addItemEx` sin autostacking para poder revertir los objetos concretos entregados. Angus también entrega Spectral Essence (Mateuz item 4840) antes de avanzar sus storages; si no cabe, conserva el tópico para reintento. Esta comprobación es estática: no prueba el comportamiento del motor ni sustituye una ejecución en Astra.

**Alcance aún abierto:** la revisión estática de estos handoffs ya incluye rollback por falta de espacio y por fallo al retirar el objeto; eso no equivale a probar capacidad en runtime. No se certifica toda Explorer Society ni el resto de sus diálogos. Faltan Astra para capacidad, entrega repetida, rechazo, persistencia tras relog, acceso a ambos NPCs, enlace de la cadena y catálogo runtime. Referencias adicionales: [Skull of Ratha](https://tibia.fandom.com/wiki/Skull_of_Ratha), [Giant Smithhammer](https://tibia.fandom.com/wiki/Giant_Smithhammer), [The Explorer Society Quest](https://tibia.fandom.com/wiki/The_Explorer_Society_Quest).


### Appaloosa: excluir NPC de caballos (Update 9.10)

La fuente y Mateuz solo implementan alquiler de caballos/montura, world change de Horse Station y transporte en carruaje entre Venore y Thais. La historia de Appaloosa y Horse Station corresponde a Update 9.10, posterior al límite 8.60, y la instancia OTBM/TSV del tracker registra cero spawns del NPC. Se eliminó el script Mateuz completo para no cargar el sistema posterior; no hay mecánica NPC de 8.60 que adaptar y no se tocó el mapa.

**Pendiente de arranque:** revisar log TFS para confirmar que ningún registro externo invoque el script retirado. Referencias: [Appaloosa](https://tibia.gg/en/wiki/appaloosa) y [Horse Station World Change](https://tibia.gg/en/wiki/horse-station-world-change), ambos Update 9.10.


### Ariella: cookie, Pirate Hat addon y The Shattered Isles

La guía 8.60 de What a Foolish Quest pide entregar una Exploding Cookie a diez NPCs y concede “Allow Cookies?” al completar el conjunto; el item está correctamente adaptado en Mateuz por nombre (fuente 8111 → target 130). Ariella ya persistía su `CookieDelivery.Ariella`, pero el script otorgaba el achievement tras entregar solo esa cookie. Lo cambié para usar `player:getCookiesDelivered() == 10`, el mismo gate usado por los demás NPCs del pack.

Ariella también entrega Pirate Hat addon por cuatro botines: Ron's sabre 6101, Deadeye's eye patch 6102, Lissy's shirt 6100 y Brutus' hat 6099; el script los consume y concede los addons 2 de outfits pirate male/female (155 y 151). El diálogo separa oferta, aceptación, hand-in y premio; `PirateHatAddon` en 1 permite la entrega y en 2 impide repetirla. Los cuatro IDs coinciden por nombre con `items.xml` Mateuz.

La cadena The Shattered Isles está completa en Mateuz: `ReputationInSabrehaven` 1→2 ofrece la entrega, 100 breads (3600) avanzan 2→3 solo al consumirlos; el siguiente `mission` ofrece Whisper Beer y deja 4; entregar el item 6106 avanza a 5. El ítem de cerveza y el pan corresponden por nombre en el catálogo. La secuencia, cantidades y diálogos coinciden con la guía 8.60. Esta rama no aparece en el script local de Ariella de Alkuriuis, por lo que se cotejó directamente con la guía de 8.60 y el código Mateuz vigente; no se presenta como una copia de la referencia.

**Estado:** las tres ramas NPC revisadas estáticamente para 8.60; la corrección de cookie ya está en el código. Astra pendiente: probar cookie con misión activa y desactivada y total de diez entregas; aceptar/rechazar Pirate Hat, cuatro premios requeridos, consumo único y repetición bloqueada; entregar exactamente 100 breads, luego una Whisper Beer, fallar con cantidad/tipo incorrectos, relog y persistencia en etapa 5. Referencias: [What a Foolish Quest 8.60](https://tibia-wiki.com/8.60/en/quests/What_a_Foolish_Quest), [Pirate Outfits Quest 8.60](https://tibia-wiki.com/8.60/en/quests/Pirate_Outfits_Quest) y [The Shattered Isles Quest 8.60](https://tibia-wiki.com/8.60/en/quests/The_Shattered_Isles_Quest).


### Thieves Guild Mission 6: llaves de Bertram y Chantalle

La guía 8.60 documenta dos rutas alternativas para obtener la llave de Theodore Loveless: entregar el Precious Necklace a Chantalle; o, con rango Archpostman y Post Officer's Hat equipado, pedirla a Bertram si el personaje es mujer o a Chantalle si es hombre. Los handlers Mateuz ya usaban el requisito de misión 6 en etapa 1, rango 5, slot de cabeza y sexo correctos; los catálogos confirman Post Officer's Hat 3576 y la llave 7934 en Mateuz (fuente 2665 y 8762 respectivamente).

Se reparó Chantalle: las dos rutas estaban en `if` independientes, así que un hombre con el collar y el uniforme podía recibir dos llaves en una interacción. Ahora son mutuamente excluyentes. La ruta de collar consume el collar y avanza la misión solo si se pudo crear la llave; sin espacio, conserva el collar y no cambia el estado. Bertram también avanza la misión únicamente después de crear la llave. Se usa `addItem(..., false)` para impedir que el premio se tire al suelo.

**Estado:** revisión estática/adaptación lista; Astra pendiente. Probar ambos sexos y rutas por separado, rechazo sin rango/uniforme/collar, una sola llave por interacción, inventario lleno sin consumo ni avance, relog y repetición bloqueada. Referencia: [The Thieves Guild Quest 8.60](https://tibia-wiki.com/8.60/en/quests/The_Thieves_Guild_Quest), misión 6.


### Arito's Task: Nomad Parchment, handoff de Muhad y recompensa

La guía 8.60 exige obtener Nomad Parchment, presentarlo a Arito (`hi`, `nomads`, `yes`), hablar con Muhad y volver a Arito (`yes`, `acquitted`). El target Mateuz valida correctamente el parchment (server ID 7533; fuente 8267, mismo nombre), mantiene etapas `AritosTask` 1→2 en el diálogo de Muhad y solo ofrece el cierre al regresar en etapa 2. El source de Alkuriuis tiene el requisito mal expresado como `getItemCount(8267) >= 0` (siempre verdadero) y da 50 platinum.

Se corrigió el target, que pagaba 100 platinum: el premio histórico es **50 platinum coins** (fuente 2152 → Mateuz 3035). Ahora la storage pasa a 3 solo si se pudieron añadir las 50 monedas al inventario; si no hay espacio, se conserva etapa 2 y el jugador puede reclamar después sin volver a recorrer la cueva. No se consume el parchment al hablar con Arito, como indica la guía.

**Estado:** revisión/adaptación estática de Arito y handoff de Muhad lista; Astra pendiente. Probar sin parchment, con parchment, cancelación/rechazo, etapa Muhad, retorno con `acquitted`, premio exacto, inventario lleno sin avance, relog y repetición bloqueada. La ruta de entrada/salida de la cueva y su puerta requiere recorrido separado en Astra y mapeo. Referencias: [Arito's Task Quest 8.60](https://tibia-wiki.com/8.60/en/quests/Aritos_Task_Quest) y [Nomads Land Quest 8.60](https://tibia-wiki.com/8.60/en/quests/Nomads_Land_Quest).


### Asima: primer rod/wand para magos

La fuente ofrece una sola arma inicial según vocación: sorcerer recibe Wand of Vortex (fuente 2190 → Mateuz 3074) y druid recibe Snakebite Rod (fuente 2182 → Mateuz 3066). La rama Mateuz exige una de esas vocaciones, requiere confirmación `yes`, usa `Storage.FirstMageWeapon` para bloquear la segunda entrega y permite cancelar con `no`.

Se corrigió la concesión: antes se avanzaba `FirstMageWeapon` aunque `addItem` no hubiera podido crear el arma. Ahora la storage solo se escribe tras entregar el objeto; si el inventario no puede recibirlo, la conversación conserva la opción de reclamarlo al liberar espacio.

**Estado:** misión revisada/adaptada estáticamente; Astra pendiente. Probar ambas vocaciones, otras vocaciones, aceptar/cancelar, inventario lleno y reintento, storage tras relog y segundo reclamo bloqueado. Esta revisión cubre la misión de arma inicial, no el catálogo de tienda de Asima.


### Atrad: segundo addon Assassin / Assassin Katana

La guía 8.60 requiere primero el headpiece que entrega Erayo y luego hablar con Atrad mientras el personaje está en llamas. Atrad solicita ambos objetos: Behemoth Claw y Nose Ring. El código Mateuz ya requería fuego y outfit base al iniciar diálogo, llevaba estado de tarea 0→1→2, consumía los dos objetos y concedía el addon 2 de Assassin a ambos sexos; los nombres de los objetos coinciden con los IDs del script (5804 y 5930).

Se cerró el requisito que faltaba: la rama `addon/outfit` podía iniciarse sin completar a Erayo. Ahora exige `AssassinFirstAddon == 8`, estado final que Erayo escribe tras entregar las seis telas y los spools de yarn. Si aún no lo tiene, Atrad indica que primero debe obtener su headpiece.

**Estado:** revisión/adaptación estática; Astra pendiente. Probar sin addon de Erayo, con su addon completado, rechazado, entrega con solo uno de los objetos, entrega de ambos, consumo único, outfit para ambos sexos y acceso a charla solo bajo la condición de fuego. Referencia: [Assassin Outfits Quest 8.60](https://tibia-wiki.com/8.60/en/quests/Assassin_Outfits_Quest), misión Assassin Katana.


### Marco Polo y Tibian Cortes: excluir los sistemas custom de Alkuriuis

Los dos scripts fuente no corresponden a NPCs o cadenas oficiales 8.60. Marco Polo depende de `data/lib/QuestPoints/Quest.lua` y `Show.lua`, entrega marcas de mapa de un tutorial custom de Rookgaard, vende marcas y calcula puntos consultando storages de una tabla custom. Tibian Cortes es el contraparte de Main Land para canjear esos QuestPoints por beneficios. Mateuz no tiene esos handlers, y no importé ni la librería de puntos ni el tutorial custom.

El TSV de la instancia sí registra dos spawns de Marco Polo y uno de Tibian Cortes. No retiré esos spawns del OTBM en este lote: quedan señalados para revisión/eliminación en Nexa Map antes de declarar el mundo limpio. Esta clasificación excluye únicamente esos sistemas; no cierra ni descarta las quests originales de Rookgaard que el tutorial enumera.

**Estado:** no portar, custom Alkuriuis fuera del alcance de 8.60; revisión de los tres spawns del mapa pendiente. No requiere prueba Astra de misión porque no se implementó.

### Wrath of the Emperor Mission 01: Lizard Tunnel Guard y caja marcada

El mapa que alimentó el TSV de QA tiene seis spawns de Lizard Tunnel Guard, los AID 8015–8023 y 32362 de patrulla y los UID 3171–3174 de las cuatro luces. La fuente Alkuriuis registra la caja marcada por su item 12284 y la viste usando el item 12496; la traducción del mismo OTBM resuelve esos objetos a los IDs Mateuz 11328 y 11540. También se cruzaron las transformaciones de lámparas/pared con `OTMap.otbm.item-ids.tsv` y `items.xml` Mateuz.

Se añadieron handlers RevScriptSys Mateuz para usar la caja como disfraz, activar las cuatro distracciones por UID durante 60 segundos y gestionar las trampas AID de guardias. Al atrapar al jugador se restablece `CrateStatus` y se lo lleva a la celda de Zumtah. Al hablar con un guardia, el NPC limpia el disfraz y elimina la caja, igual que la referencia. Se conservaron el NPC y el flujo de misión de Mateuz; no se importó el datapack ni los sistemas globales de Alkuriuis.

**Estado:** adaptación estática, no certificada. No se ejecutó Astra. Falta comprobar en runtime los IDs de pared/piso usados por AID 8016 y el efecto de las cuatro luces, hacer recorrido normal en la caja, validar expiración a 60 segundos, captura/reintento con Zumtah, salida como escarabajo, persistencia tras relog y que el NPC no atrape fuera del estado de misión. `11257` figura como `unknown item` en el catálogo Mateuz, por eso la detección de pared queda especialmente pendiente de mapa/runtime. Referencia histórica: [Wrath of the Emperor Quest 8.60](https://tibia-wiki.com/8.60/en/quests/Wrath_of_the_Emperor_Quest).

### Lokur y Lorbas: Postman Missions y What a Foolish Quest

**Lokur.** La rama de medidas está vinculada a The Postman Missions, Update 7.24 (dentro del corte 8.60): fuente y Mateuz requieren Mission 07 en etapa 6 o superior y `MeasurementsKroox` distinto de 1; Lokur remite a Kroox y aumenta una sola vez la etapa. La adaptación Mateuz coincide estáticamente. Se dejó fuera de esta ficha el servicio bancario y guild-bank, que no es parte de la quest NPC.

**Lorbas.** Para What a Foolish Quest, los dos handlers requieren la misión en etapa 31, bloquean el segundo cookie de Lorbas, consumen un Exploding Cookie (8111 en fuente, 130 en Mateuz), persisten la entrega individual y solo otorgan `Allow Cookies?` al completar el contador de diez NPCs. No se necesitó cambio de código.

**Estado:** ambas ramas revisadas estáticamente; Astra pendiente. En Lokur: completar paso previo de Postman, hablar, ver el avance una sola vez y comprobar persistencia. En Lorbas: probar sin misión, con misión, sin cookie, hand-in exitoso, segundo intento y logro solo al llegar al décimo NPC. Referencias: [The Postman Missions Quest 8.60](https://tibia-wiki.com/8.60/en/quests/The_Postman_Missions_Quest) y [What a Foolish Quest 8.60](https://tibia-wiki.com/8.60/en/quests/What_a_Foolish_Quest).

### Loui, Lubo y Lynda: Rookgaard, Citizen addon y Mage/Summoner Wand

**Loui.** Fuente y Mateuz conservan los mismos diálogos de Rookgaard. Loui declara no tener quests; no tiene condiciones, storages, consumo ni recompensas asociados. Se retiene como lore/tutorial, no como una quest pendiente de portar.

**Lubo.** El intercambio del Citizen Backpack addon pide 100 Minotaur Leathers, los consume al aceptar el trabajo, bloquea durante dos horas y después concede el primer addon una sola vez. La rama de relato de Paradox Tower también existe en Mateuz; la guía 8.60 confirma sus palabras clave sobre Crunor's Cottage, flower guys, accident y stable. La rama de servicio de tienda queda fuera de esta ficha.

**Lynda.** El relevo de Angelina inicia el Wand addon con las cinco rods y cinco wands históricas, 10 oz de Magic Sulphur, una Soul Stone y 20 Ankhs. Mateuz separa las cuatro entregas por etapa, consume sus cantidades, aplica tres horas de espera y concede el addon una sola vez. El target usa los IDs del catálogo Mateuz y el addon correspondiente al sexo/outfit Mage-Summoner.

**Estado:** revisión estática confirmada en código; no se cambió código en este lote. Astra pendiente para Lubo: aceptar/rechazar, 99/100/100 leather, consumo, espera de 2 h, repetición; para Lynda: handoff desde Angelina, ausencia de cada ingrediente, consumo exacto por etapa, timer de 3 h con relog y premio por sexo. Loui requiere solo confirmar que el NPC cargue y responda. Referencias: [Citizen Outfits Quest 8.60](https://tibia-wiki.com/8.60/en/quests/Citizen_Outfits_Quest), [Mage Outfits Quest 8.60](https://tibia-wiki.com/8.60/en/quests/Mage_Outfits_Quest), [Summoner Outfits Quest 8.60](https://tibia-wiki.com/8.60/en/quests/Summoner_Outfits_Quest) y [The Paradox Tower Quest 8.60](https://tibia-wiki.com/8.60/en/quests/The_Paradox_Tower_Quest).

### Markwin: What a Foolish Quest y Postman Mission 10

El diálogo de What a Foolish Quest requiere etapa 31, acepta una sola cookie por personaje, consume Exploding Cookie (8111 fuente → 130 Mateuz), guarda `CookieDelivery.Markwin` y concede el achievement únicamente al llegar a diez entregas. La otra rama requiere Postman Mission 10 en etapa 1, solicita la Letter (2333 fuente → 3220 Mateuz), consume una y avanza a etapa 2. El primer saludo conserva la emboscada de guardias; la guía del cookie incluye a Markwin como uno de los NPCs de la misión.

**Estado:** ambas ramas revisadas estáticamente y ya presentes en Mateuz; Astra pendiente. Verificar entrada inicial y guardias, primera entrega de cookie, rechazo sin objeto/duplicado, progreso de diez NPCs y achievement, además de la entrega de carta bajo el requisito correcto. Referencias: [What a Foolish Quest 8.60](https://tibia-wiki.com/8.60/en/quests/What_a_Foolish_Quest), [The Postman Missions Quest 8.60](https://tibia-wiki.com/8.60/en/quests/The_Postman_Missions_Quest).

### Lugri: Wizard addon y Killing in the Name Of

**Wizard addon.** Lugri ofrece el segundo addon tras cuatro sacrificios en orden: Medusa Shield, Dragon Scale Mail, Crown Legs y Ring of the Sky. Mateuz los mapea a sus IDs de catálogo 3436, 3386, 3382 y 3006, consume cada pieza tras confirmación y concede el addon 2 de Wizard/Summoner correspondiente. La guía 8.60 coincide con los cuatro requisitos.

**Necromancers and Priestesses.** La primera tarea requiere nivel 60 y 4.000 kills del grupo válido; al completarla habilita la entrada única a Necropharus. Tras el encuentro, Lugri ofrece tareas repetibles de 1.000 kills que conceden 40.000 exp. La guía 8.60 especifica que la primera tarea no se repite y no recompensa experiencia; las repetidas sí otorgan 40.000 exp. Las etapas y la recompensa del target Mateuz coinciden, usando el sistema de kill counters de TFS.

**Estado:** revisión estática, sin cambio en este lote; Astra pendiente. Validar niveles bajo/igual 60, cantidad y tipos de kills, una sola entrada a Necropharus, avance después del boss, repetición de 1.000 kills, exp de 40.000 y sacrificios de addon en orden, inventario y reintentos. Referencias: [Wizard Outfits Quest 8.60](https://tibia-wiki.com/8.60/en/quests/Wizard_Outfits_Quest), [Killing in the Name of Quest 8.60](https://tibia-wiki.com/8.60/en/quests/Killing_in_the_Name_of_Quest).

### Lurik: Island of Dragons, Ice Music y Formorgar Mines

Se cotejaron las tres ramas entre `npc/scripts/Lurik.lua` y el NPC Mateuz. Las etapas 56–62 de Explorer Society conservan aceptación, entrega de la escala 7314, premio de 50 platinum coins, entrega del Resonance Crystal y permiso de portal. La rama de The Ice Islands acepta el Memory Crystal 7281, lo consume, espera cinco minutos y avanza Formorgar Mines 1. Los IDs 7314, 7315, 7242 y 7281 están nombrados igual en el catálogo de ítems Mateuz y la referencia.

El cruce del mapa QA actual encontró UID 3017 en 32321,31455,9 (objeto 7295) y UID 3018 en 32078,31217,7 (objeto 6966). Se añadieron acciones RevScript para dar la escala al usar el UID 3017 únicamente con etapa 57, y transformar el Resonance Crystal 7242 en la muestra 7315 al usarlo con UID 3018 únicamente en etapa 60. Se retiraron del NPC dos storages de puerta sin consumidores, pues el flujo original ya deja la etapa 35/62 en la questline. La etapa de diálogo, acciones y triggers están cotejados estáticamente; falta recorrido normal en Astra, incluyendo capacidad, reintentos, intercambio de 5.000 gp, temporizador y portales/puertas.

Referencias: [The Explorer Society 8.60](https://tibia-wiki.com/8.60/en/quests/The_Explorer_Society_Quest), [The Ice Islands 8.0](https://tibia-wiki.com/8.0/en/quests/The_Ice_Islands), [Formorgar Mines 8.60](https://tibia-wiki.com/8.60/en/quests/Formorgar_Mines_Quest).

### Lucius: The Lightbearer (evento 8.50)

La revisión ampliada y la evidencia de mapa se encuentran en [lucius-lightbearer-review.md](lucius-lightbearer-review.md). El evento queda pendiente: el handler Mateuz es vacío, el mapa QA contiene quince nodos 9043 sin AID/UID, NexaMap etiqueta el ClientID 9043 como `yalahar coal basin` y solo un nodo fue contrastado visualmente (compatible con el candidato helado de Formorgar, sin seleccionar el objeto), y la guía discrepa entre cuatro días (encabezado) y cinco (diálogo). No portar el script Alkurius de antorcha reusable de 5.000 gp ni su contador personal. Sin cambio de código, mapa o validación Astra; estado no migrado.

### Lukosch: servicio de ticket de vagonetas

La fuente y el NPC Mateuz tienen el mismo servicio semanal de 250 gp: revisan la fecha de vencimiento, aceptan o rechazan la compra y guardan siete días de vigencia. No hay misión, entrega de objetos ni recompensa de quest que migrar. El inventario de spawns del mapa QA no encuentra un Lukosch; se registra como candidato sin contenido de quest y no se considera validado en Astra.

### Lote de NPCs M: misiones, servicios y exclusiones

- **Maealil:** la línea de Blessed Stake conserva su storage 3→4 y handoff a Yberius; la rama Adventurer Stone ya fue excluida como posterior al corte. Pendiente Astra para el diálogo del ramo histórico.
- **Malor:** el último paso de Djinn War Mission 03, el permiso Efreet y la liberación de foco coinciden. Mateuz conserva además las tareas de Killing in the Name Of: 500 Blue Djinn/Marid y el seguimiento de Fahim, que sí aparecen en la guía 8.60 aunque no estén en esta copia de Alkurius.
- **Marina:** se conservan la quest Mermaid Marina (50 Honeycombs, desbloqueo de hilo y conversión repetible de 10 Spider Silk a Spool of Yarn) y los handoffs de The Shattered Isles para Poem for the Mermaid y Djinn in Love.
- **Maris:** su pista sobre Mistrock abre `WayToBeregar`; Mateuz conserva el viaje Mistrock/Fenrock y el regreso a Yalahar. La guía 8.60 pide hablar con ella en Mistrock antes de usar el pick en el crack.
- **Maritima:** los tres contadores de Quara deben seguir en cero y Questline debe ser 41; el handoff avanza a 42 y completa Mission 07.
- **Maryza:** el Cookbook cuesta 150 gp y solo se compra una vez por personaje. El ID de fuente 2347 se traduce a Mateuz 3234; el objeto habilita la misión de Bo'Ques.
- **Melchior:** saludo, elección de facción Marid y storage de inicio cotejados; no hay consumo ni premio en esta interacción.
- **Melfar:** Mission 02 de The New Frontier entrega Flask with Beaver Bait (11100 fuente → 9843 Mateuz), marca tres árboles, acepta reposición por 100 gp durante la misión y solo después completa el tramo para Ongulf.
- **Miles:** Mission 01 de The Inquisition conserva interrogación de una vez por personaje, requisito de misión activa y contador del questlog.
- **Mirabell:** el pedido de doce pies consume 24 flour (2692 fuente → 3603 Mateuz), cobra 240 gp, entrega una caja (7484 → 119) y mantiene la ventana de entrega de 20 minutos.
- **Miraia:** las cuatro entregas del Oriental addon 2 femenino coinciden (100 Ape Fur, 100 Fish Fins, 2 Enchanted Chicken Wings y 100 Blue Piece of Cloth). Scarab Cheese usa el ID Mateuz 169. Se corrigió el diálogo de `outfit`/`task` para que el personaje masculino reciba la indicación de visitar a Razan en lugar de quedarse sin respuesta.
- **Marvin:** su script solo administra votos de financiación con storages custom y no tiene spawn en el mapa QA; se excluye del global clásico.
- **Mazarius:** su rama pertenece a Ferumbras' Ascension (10.90) y no tiene spawn en el mapa QA; se excluye del corte 8.60.

**Estado del lote:** 10 diálogos/servicios históricos revisados, con la corrección estática indicada para Miraia; Astra pendiente en todos los flujos que tienen spawn. Marvin y Mazarius no se portan. Referencias: [The Djinn War 8.60](https://tibia-wiki.com/8.60/en/quests/The_Djinn_War_Marid_Faction), [Mermaid Marina 8.60](https://tibia-wiki.com/8.60/en/quests/The_Mermaid_Marina_Quest), [Hidden City of Beregar 8.60](https://tibia-wiki.com/8.60/en/quests/The_Hidden_City_of_Beregar_Quest), [In Service of Yalahar 8.60](https://tibia-wiki.com/8.60/en/quests/In_Service_of_Yalahar_Quest), [The New Frontier 8.60](https://tibia-wiki.com/8.60/en/quests/The_New_Frontier_Quest), [The Inquisition 8.60](https://tibia-wiki.com/8.60/en/quests/The_Inquisition_Quest), [What a Foolish Quest 8.60](https://tibia-wiki.com/8.60/en/quests/What_a_Foolish_Quest), [Oriental Outfits 8.60](https://tibia-wiki.com/8.60/en/quests/Oriental_Outfits_Quest), [Ferumbras' Ascension implementation history](https://tibia.gg/en/wiki/ferumbras-ascension-quest), [Maryza 8.0](https://tibia-wiki.com/8.0/en/Npcs/Maryza).

### Lote NPC de N: Meriana, Yalahar, Darashia, Port Hope, Svargrond y Beregar

- **Morgan:** el paso `firebird` entrega el addon de Pirate y las dos ramas de forja consumen 100 Iron Ore más Royal Steel para Warrior, o 100 Iron Ore más Huge Chunk of Crude Iron para Knight. Mateuz también conserva la carta de Shattered Isles a Eremo, con ReputationInSabrehaven 5→6→8; la guía histórica confirma el encargo aunque este script de Alkurius no lo contiene.
- **Mr. West:** con Questline 24, las storages MrWestDoor 1/2 distinguen la negociación del combate. El handoff avanza a Questline 25 y Mission04 3/4, guardando MrWestStatus 1/2 para la ruta posterior.
- **Muhad:** la respuesta a “Arito” y la aceptación opcional inician la siguiente misión de los Nomads. El target deja AritosTask en 2 y activa el acceso de cueva; no cobra ni entrega objeto en este diálogo. El premio de Arito se registró en su propia ficha.
- **Myra:** nueve entregas ordenadas de ingredientes (70/20/40/35/10/60/40/15/30 unidades) con consumo exacto y avance del storage/questlog; después remite a Zoltan. La comparación incluye el handoff fuera de este NPC.
- **Nah'Bob:** What a Foolish Quest permite una única entrega de Exploding Cookie con Mission 10 en etapa 31, consume el cookie y marca el contador personal; el permiso de tienda de Marid es una condición separada.
- **Nilsor:** Nibelor 5 pide siete ingredientes en orden, cobra 25 gp por el waterskin, los consume al aceptar cada entrega y habilita la salida en trineo al llegar a etapa 28 y luego 29.
- **Nokmir:** la secuencia Justice for All termina al pasar de etapa 5 a 6 y activar DoorNorthMine. El destino y el acceso físico requieren comprobarse contra el mapa y Astra.
- **Noodles:** las tres pruebas de olfato avanzan Postman Mission 06 de 7 a 10 sin consumir la Banana Skin, Dirty Fur ni Mouldy Cheese. Se restauró el alias histórico `cheese`, que permite la frase de la guía sin cambiar requisito de objeto o etapa.
- **Murim, Muzir y Naji:** los scripts enlazados son servicios bancarios/cambio de monedas. No tienen transición, entrega ni recompensa de misión; Naji menciona Paw and Fur solo como diálogo.
- **Navigator:** el storyline del deepling y el addon pertenecen a contenido posterior al corte 8.60; el TSV de la instancia no contiene spawn. Se excluye el relato, conservando catalogada su contraparte de tienda.
- **Noozer:** la rama Misguided/Cults of Tibia es posterior a 8.60 y no tiene spawn en el TSV de QA; no se porta.
- **Mortimer:** sigue pendiente. El archivo concentra etapas de Explorer Society y New Frontier además de tienda; no se cierra sin cruzar todos los handoffs y recompensas.

**Estado del lote:** 11 scripts con revisión estática de misión/servicio, 2 excluidos por corte histórico y 1 aún en triage (Mortimer). La única corrección de código en esta tanda es el alias de Noodles; no se ejecutó Astra. Referencias: [The Shattered Isles 8.60](https://tibia-wiki.com/8.60/en/quests/The_Shattered_Isles_Quest), [Pirate Outfits 8.60](https://tibia-wiki.com/8.60/en/quests/Pirate_Outfits_Quest), [Warrior Outfits 8.60](https://tibia-wiki.com/8.60/en/quests/Warrior_Outfits_Quest), [Knight Outfits 8.60](https://tibia-wiki.com/8.60/en/quests/Knight_Outfits_Quest), [In Service of Yalahar 8.60](https://tibia-wiki.com/8.60/en/quests/In_Service_of_Yalahar_Quest), [Arito's Task 8.60](https://tibia-wiki.com/8.60/en/quests/Aritos_Task_Quest), [Mage/Summoner Outfits 8.60](https://tibia-wiki.com/8.60/en/quests/Summoner_Outfits_Quest), [What a Foolish Quest 8.60](https://tibia-wiki.com/8.60/en/quests/What_a_Foolish_Quest), [Postman Missions 8.60](https://tibia-wiki.com/8.60/en/quests/The_Postman_Missions_Quest), [The Ice Islands 8.60](https://tibia-wiki.com/8.60/en/quests/The_Ice_Islands), [Hidden City of Beregar 8.60](https://tibia-wiki.com/8.60/en/quests/The_Hidden_City_of_Beregar_Quest), [Deepling Outfit](https://tibia.gg/en/wiki/deepling-outfit), [Cults of Tibia](https://tibia-wiki.com/15.00/en/quests/Cults_of_Tibia_Quest).

### Continuación del lote N y primeros NPC de O

- **Nor:** entrega el Memory Crystal en The Ice Islands Mission 08, únicamente en estado 2; el target entrega el mismo artículo 7281 y avanza a 3.
- **Norma:** el Citizen hat de Rookgaard pide Legion Helmet, 100 Chicken Feathers y 50 Honeycombs. Mateuz consume los tres ítems mapeados, concede el addon 2 una sola vez y conserva el diálogo de retorno.
- **Nurik:** Thieves Guild Mission 04 requiere la apariencia de disfraz y etapa 6; consume el Deed of Ownership (8694 fuente → 7866 Mateuz), entrega The Famous Mina Losa Painting (8699 → 7871) y avanza a 7.
- **Oliver:** In Service of Yalahar Mission 02 solo acepta report en etapas 8 y 12, avanza Questline/Mission02 juntas y mantiene sus pistas de fábrica y zona hundida.
- **Olrik:** Postman Mission 07 solicita sus medidas una vez; el jugador paga 5 gp y el contador sube solo cuando confirma.
- **Ongulf:** se revisaron el inicio de The New Frontier y los handoffs del proyecto hasta la tarea de apoyo a seis aliados. El target mantiene las etapas y subobjetivos; la guía lo fecha en 8.54, dentro del corte.
- **Ocelus:** las storages de Poem for the Mermaid y Djinn in Love condicionan la secuencia; el cierre consume Love Poem Scroll (8189 fuente → 6119 Mateuz) y completa el traspaso de misión.
- **Oswald:** Thieves Guild Mission 03 pide consentimiento y 1.000 gp, entrega Invitation (8761 fuente → ID Mateuz 7933 verificado en `items.xml`) y avanza el estado una sola vez.
- **Oressa:** solo aconseja a novatos; sin storages/requisitos/recompensas de misión y sin spawn en TSV.
- **Orockle:** su rama pertenece a War Against The Hive, añadida en 9.40; sin spawn en TSV y fuera de alcance.

**Estado de esta continuación:** ocho NPC con mecánica histórica cotejada estáticamente, un NPC de lore sin quest y una exclusión posterior a 8.60. No se ejecutó Astra. Mortimer, Oblivion, Oldrak y Omrabas permanecen abiertos por la amplitud de sus cadenas. Referencias: [The Ice Islands 8.60](https://tibia-wiki.com/8.60/en/quests/The_Ice_Islands), [Citizen Outfits on Rook 8.60](https://tibia-wiki.com/8.60/en/quests/Citizen_Outfits_Quest_on_Rook), [The Thieves Guild 8.60](https://tibia-wiki.com/8.60/en/quests/The_Thieves_Guild_Quest), [In Service of Yalahar 8.60](https://tibia-wiki.com/8.60/en/quests/In_Service_of_Yalahar_Quest), [Postman Missions 8.60](https://tibia-wiki.com/8.60/en/quests/The_Postman_Missions_Quest), [The New Frontier 8.54](https://tibia-wiki.com/15.00/en/quests/The_New_Frontier_Quest), [The Shattered Isles 8.60](https://tibia-wiki.com/8.60/en/quests/The_Shattered_Isles_Quest), [War Against the Hive 9.40](https://tibia.gg/en/wiki/war-against-the-hive), [Orockle's introduction 9.40](https://tibia-wiki.com/15.00/en/Npcs/Orockle).

### Continuación O: Demon Oak y corte de Gravedigger of Drefia

- **Oldrak:** el NPC está en el TSV de QA (32817, 32261, 12). La guía 8.60 de Demon Oak confirma el flujo `demon oak` → `axe` → `yes`, hacha sencilla y 1.000 gp para recibir Hallowed Axe, y el diálogo de reporte al terminar. El catálogo Mateuz confirma Axe 3274 y Hallowed Axe 919 (la referencia Alkuriuis usa IDs legacy 2386 y 8293); el pago Mateuz `removeMoneyBank` equivale a retirar el total de inventario/banco. Se corrigió el orden de la guarda `Progress == 2`: antes quedaba inalcanzable debajo de `Done < 1`, por lo que al volver antes de abatir el árbol Oldrak reiniciaba el diálogo de entrada. Se conserva también la reposición del Holy Tible (2836) por 1.000 gp y la pista de Hugo del Paradox Tower, ambos contenidos previos al corte. Revisión estática; recorrido completo, entrega de hacha y vuelta desde Demon Oak siguen pendientes de Astra y del mapa.
- **Oblivion y Omrabas:** sus ramas corresponden a The Gravedigger of Drefia, implementada en Update 10.10, posterior al límite 8.60. El TSV de esta instancia registra cero spawns para ambos. Se clasifican fuera de alcance; no se copian ni se habilitan en este mapa 8.60. Sus contrapartes ya presentes en el datapack Mateuz no certifican disponibilidad en el mundo.
- **Pendientes de esta zona:** Mortimer sigue abierto por las cadenas largas de Explorer Society/New Frontier. No se tocaron esas misiones ni mapa en este lote.

**Estado del lote:** una corrección estática en Oldrak; dos NPC excluidos por fecha de introducción y ausencia de spawn; cero pruebas Astra. Referencias: [Demon Oak 8.60](https://tibia-wiki.com/8.60/en/quests/The_Demon_Oak_Quest), [The Pits of Inferno / Holy Tible](https://tibia.gg/en/wiki/the-pits-of-inferno), [The Paradox Tower](https://tibia.gg/en/wiki/the-paradox-tower), [Gravedigger of Drefia (Update 10.10)](https://tibia.gg/en/wiki/the-gravedigger-of-drefia), [Oblivion introducido en 10.10](https://tibia.gg/en/wiki/oblivion).

### Explorer Society: handlers de ice delivery, butterfly hunt y plant collection

La guía histórica 8.60 confirma el encargo de hielo de Folda, las tres especies de mariposa (purple, blue, red) y la colección secuencial de jungle bells, witches cauldron y giant jungle rose. Al cruzar ambas tablas `items.xml` se encontró que la secuencia de entrega de Angus y Mortimer quitaba los IDs 4864/4865/4866 en un orden que no corresponde a los nombres Mateuz: red/purple/blue. Se corrigió para consumir purple 4865, blue 4866 y red 4864.

Se añadieron handlers TFS 1.8 en `data/scripts/actions/quests/explorer_society/`: Ice Pick 4872 sobre sharp icicles Mateuz 4994 crea Icicle 4837 y avanza 6→7; Butterfly Conservation Kit vacío 4863 sobre los cadáveres de cada especie captura los ítems 4865/4866/4864 y avanza los estados de captura compatibles con el diálogo Mateuz; Botanist's Container vacío 4867 sobre jungle bells 3874, witches cauldron 3885 y giant jungle rose 3878 crea los recipientes llenos 4868/4870/4869 y avanza las tres etapas en orden. Las plantas, cadáveres, herramientas y recompensas se verificaron por nombre/ID en el catálogo Mateuz; el mapeo de cadáveres se cotejó con los `corpse` de cada monster Lua. No se importó el ramal extra de Griffinclaw Flower presente en el script de Alkuriuis.

**Estado:** adaptación estática de estos tres subflujos; Angus y Mortimer siguen pendientes de triage integral porque Explorer Society incluye más misiones, handoffs y puertas que aún no se cotejaron. Astra y la ruta del mapa no se probaron. Referencia: [The Explorer Society Quest 8.60](https://tibia-wiki.com/8.60/en/quests/The_Explorer_Society_Quest), especialmente The Ice Delivery, The Butterfly Hunt y The Plant Collection.

### Carlin / Yalahar / Thais: Padreia, Palimuth y Partos

- **Padreia / The Exterminator:** la quest fue implementada en 8.10, así que está dentro del corte 8.60. Se cotejó fuente, Mateuz, nombres de objetos y disparadores del TSV. El flujo es `mission` → `yes` (frasco Mateuz 135, storage 1) → usarlo en agua Mateuz 622 con AID 4207 (storage 2; el frasco se transforma en vial vacío 2874) → reportar a Padreia (cuatro gemas únicas, storage 3). Mateuz usa IDs 3033/3032/3030/3029 y el catálogo confirma que corresponden a las cuatro gemas pequeñas; las IDs fuente 2146/2147/2149/2150 no son equivalentes en el catálogo Mateuz (dos incluso están reservadas). La recompensa se revierte si no puede entregarse completa y solo se cobra una vez. El TSV registra los dos tiles de agua 32306,31821,9 y 32306,31822,9. Queda recorrido y diálogo de cierre pendientes en Astra.
- **Palimuth / In Service of Yalahar:** cadena histórica 8.4, incluida en 8.60. Se encontró una guarda mal formada: `not player:getStorageValue(...) == 54` nunca podía ser verdadera, porque Lua compara el booleano producido por `not` con el número 54. Se corrigió a `player:getStorageValue(...) ~= 54`; con ello recupera la respuesta normal de `job` y conserva el handoff especial de vampiric crest en etapa 54. No se declara migrada la cadena completa: quedan por cotejar sus diez misiones, decisiones de facción, consumos/recompensas y transiciones contra la guía, y recorrerla en Astra.
- **Partos / The Djinn War - Efreet Faction:** misión 1 verificada estáticamente. Solo al tener la storage Efreet Mission01=1, decir `supplies` provoca su respuesta y cambia el valor a 2, permitiendo reportar el hallazgo a Baa'leal. Sin requisito rechaza el tema. Sus respuestas a `ankrahmun`, `prison`, `jail` y `cell` son diálogo de ambientación, sin recompensa ni estado. Falta validar junto a Baa'leal el handoff y el pago final de 600 gp en Astra.

**Estado del lote:** tres candidatos inspeccionados; una corrección lógica en Palimuth; adaptaciones estáticas de los flujos existentes de Padreia y Partos; cero pruebas Astra. Referencias: [The Exterminator (Update 8.10)](https://tibia.gg/en/wiki/the-exterminator-quest), [The Djinn War - Efreet Faction](https://tibia-wiki.com/8.60/en/quests/The_Djinn_War_Efreet_Faction), [In Service of Yalahar 8.60](https://tibia-wiki.com/8.60/en/quests/In_Service_of_Yalahar_Quest).

### Continuación P: Thieves Guild, Yalahar y NPC sin misión 8.60

- **Percybald / Thieves Guild Mission 04:** la guía histórica 8.60 especifica cinco respuestas teatrales, en orden: `I don't think so, dear doctor!`, `Watch out! It's a trap!`, `Look! It's Lucky, the wonder dog!`, `Ahhhhhh!`, `Hahaha! Now drop your weapons or else...`. Mateuz tenía un intercambio adicional sobre Princess Buttercup, que no aparece en esa secuencia y desplazaba todas las respuestas posteriores. Se eliminó y se realinearon los topics para conceder Disguise Kit Mateuz 7865 y avanzar Mission04 5→6 tras las cinco respuestas. También se retiró la rama Royal Costume Outfit: tokens de oro/plata, storages y addons no forman parte de esta misión 8.60 ni del script Alkuriuis.
- **Peter / In Service of Yalahar:** la fuente enumera factory y trade tras pass; Mateuz ya registra ambos destinos con StdModule.travel (Factory Quarter 32859,31302,7; Trade Quarter 32854,31302,7). La inspeccion del callback sugeria que faltaba trade, pero el modulo de keywords lo resuelve; no se agrego un handler duplicado. Se ajusto el prompt al nombre historico Trade Quarter. Los tiles y el avance de reportes siguen pendientes de Astra.\nactory and 	rade after pass; Mateuz already registers both destinations with StdModule.travel (Factory Quarter 32859,31302,7; Trade Quarter 32854,31302,7). The callback initially suggested 	rade was missing, but the keyword module handles it; no duplicate handler was added. The prompt now uses the historical name Trade Quarter. The QA map tiles and report progression remain unverified in Astra.\n- **Palomino:** no tiene misión en el script fuente y el TSV de QA no registra spawn. Sus servicios de coach entre Thais y Venore y renta del Rented Horse pertenecen a la introducción de horse stations/mounts (9.1/9.10), posterior al corte; no se migran a la base 8.60.

**Estado de la continuación:** una corrección de diálogo de misión y una ruta de tránsito Yalahar recuperada; una fuente excluida por contenido posterior; cero pruebas Astra. Referencias: [The Thieves Guild Quest 8.60, Mission 04](https://tibia-wiki.com/8.60/en/quests/The_Thieves_Guild_Quest), [In Service of Yalahar 8.60](https://tibia-wiki.com/8.60/en/quests/In_Service_of_Yalahar_Quest), [Palomino (Update 9.10)](https://tibia.gg/en/wiki/palomino), [Coach transport (Update 9.1)](https://www.tibiawiki.com.br/wiki/Carruagem).


### Lote P2: transporte clásico y Queen Eloise

- **Petros:** se retiraron los destinos Gray Island, Krailos e Issavi (posteriores al corte) y se restauró Edron; `sail`/`passage` ahora enumeran Venore, Port Hope, Liberty Bay, Ankrahmun, Yalahar y Edron. Se conserva el requisito de rutas de Yalahar de In Service of Yalahar. Astra debe confirmar desembarcos, cobros y bloqueo por storage.
- **Pino:** se retiraron Issavi/Marapur y el alias Zao; se restauraron Farmine, Darashia, Kazordoon, Femor Hills, Svargrond y Edron, con tarifas del diálogo clásico cotejado en la referencia local. Farmine conserva el bloqueo mientras The New Frontier Mission 10 no esté completada. Astra debe confirmar tarifas, consumos, destinos y guarda.
- **Pompan:** se retiraron Blue Quiver, Quiver, Red Quiver, Diamond Arrow y Spectral Bolt, munición/equipo posteriores a 8.60. Se conserva el catálogo de The New Frontier (8.54), incluida su guarda de acceso. Astra debe confirmar qué ofrece la tienda según storage.
- **Queen Eloise:** se retiró la rama de donación Golden Outfit, añadida después de 8.60; se conservan promoción y diálogo histórico relacionado con Postman Missions. También se eliminó el callback huérfano que apuntaba a la función retirada.

**Estado:** cuatro fuentes revisadas estáticamente; cero recorridos Astra en este lote. No se afirma validación de diálogos, rutas, cobros ni recompensas en ejecución. Referencias: [The New Frontier 8.54](https://tibia-wiki.com/8.60/en/quests/The_New_Frontier_Quest), [In Service of Yalahar 8.60](https://tibia-wiki.com/8.60/en/quests/In_Service_of_Yalahar_Quest), [Postman Missions 8.60](https://tibia-wiki.com/8.60/en/quests/The_Postman_Missions_Quest), [Diamond Arrow / update 11.40](https://tibia.fandom.com/wiki/Updates/11.40.5409), [Quiver / update 12.55](https://tibia.gg/en/wiki/quiver), [Golden Outfit update 12.15](https://tibia.fandom.com/wiki/Updates/12.15.8659), [Gray Island / update 9.40](https://tibia.gg/en/wiki/gray-island), [Krailos / update 10.90](https://tibia.gg/en/wiki/krailos).


### Lote R: Djinn War, Shattered Isles, Oriental Outfit e Isle of Evil

- **Rata'Mari / Djinn War, Marid Mission 02:** la guía histórica pide acceso a la facción Marid, saludo con contraseña `PIEDPIPER`, pedir `spy report`, entregar Cheese y devolver Spy Report a Fa'Hradin. Mateuz conserva el gate `Mission02`, avance de Rata'Mari 0→1→2 y entrega de Cheese (server ID 3607) por Spy Report (3232); esos nombres/IDs están en el catálogo Mateuz. Revisión estática; falta interacción y handoff Astra.
- **Raymond Striker / The Shattered Isles:** el código Mateuz cubre sus handoffs de la cadena: Eleonore/mermaid, reputación, catapulta, mapas de la taberna, pillow de Klaus, Model Ship y Pirate Outfit. Reparé la task 8.5 de piratas: el evento de muerte ahora cuenta los cuatro tipos clásicos (Marauder, Cutthroat, Buccaneer, Corsair), completa el contador hasta 3,000 para cada participante registrado en el daño, y marca el jefe aleatorio del escondite como derrotado. El conteo de repeticiones usa `PlayerStorageKeys.raymondPirateTaskRepeatCount` (100164), reservado en Mateuz, y ya no depende de `tasks.GrizzlyAdams`/`REPEATSTORAGE_BASE`, que no existen en Mateuz. Es revisión estática; diálogo, recompensas, puerta/portal del jefe y repetición quedan pendientes de Astra.
- **Razan / Oriental Outfit:** se corrigió la respuesta para personajes femeninos (`outfit`/`task`, que deben dirigirse a Miraia) y el cierre ahora desbloquea addon 2 para ambos outfits (146 masculino y 150 femenino), como hace el script de referencia. Los cuatro consumos y el stage storage ya coincidían. No probado en Astra.
- **Rapanaio / The Isle of Evil:** confirmado como quest oficial de update 8.50, presente en el corte 8.60. La contraparte Mateuz actual solo ofrece lore genérico. No se cierra ni se copia el script Alkuriuis: usa storages hardcoded 45101/45103 y omite/reduce varios pasos oficiales. La guía exige ocho etapas; entregar plan de migración con storage namespaced, cuatro trabajos iniciales, permiso/recompensa de Scutty por seis Carrion Worms con Worm Punisher calentado, Nautical Map y transporte en la embarcación submarina, llegada a la isla, secuencia de jefes y reporte de la Fan Club Membership Card a Rapanaio y King Tibianus. Antes de escribir acciones hay que cotejar items, IDs, AIDs/UIDs y ubicación de cada disparador en el mapa Cliente ID; confirmar también los dos NPC Rapanaio de viaje/quest y Scutty/King en XML/mapa. Se mantiene abierto como migración integral, no como «sin código».

**Estado:** cuatro NPC revisados estáticamente; correcciones de código en Raymond y Razan; una quest histórica larga sigue identificada como faltante; cero pruebas Astra en este lote. Referencias: [Oriental Outfits Quest 8.60](https://tibia-wiki.com/8.60/en/quests/Oriental_Outfits_Quest), [The Shattered Isles Quest 8.60](https://tibia-wiki.com/8.60/en/quests/The_Shattered_Isles_Quest), [Killing in the Name of... 8.60](https://tibia-wiki.com/8.60/en/quests/Killing_in_the_Name_of_Quest), [archivo de discusión de julio de 2009](https://tibia.fandom.com/wiki/Talk:Killing_in_the_Name_of..._Quest/Spoiler/Archive_1), [Djinn War - Marid Faction](https://tibia-wiki.com/8.0/en/quests/The_Djinn_War_Marid_Faction), [The Isle of Evil Quest 8.60](https://tibia-wiki.com/8.60/en/quests/The_Isle_of_Evil_Quest).


**Comprobación adicional de la referencia de Rapanaio:** el único action de la subcarpeta Evil Island revisado calienta el Worm Punisher al usarlo sobre el objeto crucible 8641 y lo deja matar cualquier criatura llamada `Rotworm`; no implementa el requisito oficial de calentar el martillo durante diez segundos, golpear seis Carrion Worms ni el castigo/reinicio por pegar al worm equivocado. Es código custom de Alkuriuis, no se trasladará literal. Los nombres Mateuz en `items.xml` confirman la traducción de catálogo: fuente Worm Punisher 10152 → Mateuz 9234; Heated Worm Punisher 10119 → 9201; Mechanical Fishing Rod 10223 → 9306; Mechanical Fish 10224/objeto equivalente → 9307; Nautical Map 10225 → 9308; Fan Club Membership Card 10308 → 9391. Para el mapa aún hace falta localizar el crisol, los Carrion Worms, cofres y rutas de barco en el OTBM Cliente ID.


### Lote S: Simon the Beggar / Beggar Outfit

- **Simon the Beggar:** la guía histórica 8.0 indica que los personajes femeninos reciben Gypsy Dress como primer addon y después pueden continuar con la misión del staff para el segundo addon. En Mateuz, el branch entregaba outfit 157 addon 1, pero no marcaba `BeggarOutfit=10` ni `BeggarFirstAddonDoor=1`; por eso la conversación del segundo addon quedaba bloqueada para mujeres. Al entregar el vestido, ahora registra ambos estados y envía el efecto visual, siguiendo el cierre equivalente para el primer addon.
- **Estado de validación:** cambio y comparación estática con [Beggar Outfits Quest 8.0](https://tibia-wiki.com/8.0/en/quests/Beggar_Outfits_Quest). No ejecutado en Astra; falta verificar la conversación, outfit tras reloguear, inicio y entrega de la misión del staff, consumos y repetición.


### Lote S2: Avar Tar / What a Foolish Quest

- **Avar Tar:** se mantiene la entrega de cookie de What a Foolish Quest (introducida en 8.60): requisito de etapa 31, consumo de la cookie Mateuz 130 (equivalente al ID fuente 8111), storage único, contador de diez entregas para `Allow Cookies?` y reacción/fin de interacción. Se retiró la rama Demon Outfit y sus recompensas, contenido introducido en update 9.80 y fuera del corte. El script Alkuriuis también contiene esa rama posterior, por lo que no se tomó como referencia histórica.
- **Estado de validación:** comparación estática con [What a Foolish Quest 8.60](https://tibia-wiki.com/8.60/en/quests/What_a_Foolish_Quest), [Allow Cookies? 8.60](https://tibia-wiki.com/8.60/en/Achievements/Allow_Cookies) y [Demon Outfits Quest](https://tibia.gg/en/wiki/demon-outfits-quest). No ejecutado en Astra; falta probar consumo, storage, achievement y liberación del canal NPC.


### Revisión parcial: Bozo / What a Foolish Quest, Mission 10

- La guía histórica 8.60 confirma la entrega de cookies a diez NPCs. Se comparó solo esta etapa con Alkuriuis y Mateuz: aceptar `mission` en questline 30 da diez Exploding Cookies (fuente 8111 / Mateuz 130), avanza Mission10 a 1 y questline a 31; el reporte requiere las diez entregas y avanza Mission10 a 2 y questline a 32. Los NPC individuales registran su entrega y el achievement se obtiene al llegar al total de diez.
- Esta revisión **no cierra la cadena completa de Bozo**: las otras diez misiones, consumos, storages, items, acciones enlazadas y premios siguen por revisar. Tampoco se ejecutó en Astra. Referencia: [What a Foolish Quest 8.60](https://tibia-wiki.com/8.60/en/quests/What_a_Foolish_Quest).


### Awareness of the Emperor: Wrath of the Emperor, Missions 11-12

- **Mission 11:** la guía 8.60 indica que, tras pedir misión y aceptar, se continúa por el teletransportador del mapa hacia la sala de los cuatro avatares y luego al encuentro final. Se quitó de Mateuz el `teleportTo(33360, 31397, 9)` que saltaba esa ruta y tres storages de acceso sin consumidores en el datapack (`AwarnessEmperor`, `Wote10`, `BossRoom`). Se mantienen los cambios oficiales `Questline=31` y `Mission11=1`.
- **Mission 12:** al entregar el reporte final, Mateuz ahora registra `Mission12=0` junto a `Questline=33`, como el fuente Alkuriuis; así se reconoce el inicio de Just Rewards antes del diálogo y cobro con Izsh. Se eliminó también un `SleepingDragon=2` no consumido en el datapack.
- **Validación:** revisión estática con [Wrath of the Emperor 8.60, Missions 11-12](https://tibia-wiki.com/8.60/en/quests/Wrath_of_the_Emperor_Quest) y el NPC fuente. No ejecutado en Astra: hay que verificar la ruta por el portal, el quest log, encuentro con Zalamon y handoff de Izsh.


### Halvar: Barbarian Arena (8.0) — migración integral pendiente

- La guía 8.60 identifica la Barbarian Arena como sistema de tres dificultades, con tarifas de 1,000 / 5,000 / 10,000 gp y requisito de haber superado la Barbarian Test y las dificultades anteriores. La charla de Halvar coincide en precios y etapas, pero el script Mateuz lee `ARENA[arenaId]` sin que exista declaración `ARENA` en el datapack. La fuente Alkuriuis sí define esa tabla en `data/lib/quests/svargrond_arena.lua`.
- El barrido de archivos del datapack Mateuz encuentra los monstruos de las arenas pero no los handlers de actions, movements y creaturescripts del sistema; por tanto no basta arreglar el callback del NPC. Esta entrada queda **requiere migración integral**, sin declarar que Halvar o la arena funcionan. Hay que portar las etapas, arenas, accesos, salida por muerte/timeout, recompensas y storages, cotejarlos con el mapa Cliente ID y luego probarlos en Astra.
- Referencias: [Barbarian Arena Quest 8.60](https://tibia-wiki.com/8.60/en/quests/Barbarian_Arena_Quest), [Barbarian Test Quest 8.0](https://tibia-wiki.com/8.0/en/quests/Barbarian_Test_Quest). Sin ejecución Astra.


### Sven: Barbarian Test / cierre de Questlog

- Se cotejaron los handoffs de Sven con el flujo histórico de la Barbarian Test: iniciar la prueba, aceptar, entregar Honeycomb para 20 usos del barril, comprobar la misión del oso, pasar a empujar al mamut y completar como honorary barbarian. El target ya consumía el honeycomb y otorgaba Mead Horn y Honorary Barbarian cuando correspondía.
- **Defecto corregido:** el branch `hug` iniciaba Mission03 pero no cerraba `Mission02` (Bear Hugging); el branch `mammoth` avanzaba Questline a 8 pero no cerraba `Mission03`. Ahora registra `Mission02=3` al pasar a Mammoth Pushing y `Mission03=3` al completar la prueba, como el NPC fuente Alkuriuis.
- **Corrección de handoff:** la entrega del Mead Horn 7140 ahora ocurre antes del avance Questline 3→4/Mission02=1, sin permitir que el objeto caiga en el suelo. Si el inventario no tiene espacio, el jugador conserva el stage 3 y puede reintentar. El snapshot 8.60 confirma que Sven entrega el horn al aprobar Barbarian Booze y que se usa para llenarlo en el barril.
- **Estado:** corrección y revisión estática; no probado en Astra. El barril, el contador de sorbos, los triggers de abrazo/empuje, la ciudadanía y el logro requieren validación dentro del juego. Referencias: [Barbarian Test Quest 8.0](https://tibia-wiki.com/8.0/en/quests/Barbarian_Test_Quest), [The Ice Islands Quest 8.60](https://tibia-wiki.com/8.60/en/quests/The_Ice_Islands).


### Hjaern: Ice Islands, Norseman Outfit y What a Foolish Quest

- **Ice Islands:** revisados los estados de Nibelor 1 (inicio en questline 3, reporte en 4→5), Secret of Helheim (29→30), The Contact (31→32) y Retaliation. La etapa final exige los cuatro obeliscos en estado 5 antes de consumir el Spirit Charm of Cold, dar acceso a Yakchal y otorgar el Norseman Outfit.
- **Norseman Outfit:** los intercambios de Frostheart Shards usan 5 para addon 1 y 10 adicionales para addon 2; con questline 44 se pueden vender los restantes a 2,000 gp cada uno. Estos flujos están en los límites 8.0/8.60 y el código target coincide estáticamente con guía y fuente.
- **What a Foolish Quest:** Hjaern acepta una cookie solo durante questline 31 y una sola vez, consume el Exploding Cookie target 130, registra la entrega y concede `Allow Cookies?` al completar diez NPCs.
- **Estado:** revisión estática del NPC; sin prueba Astra. Pendientes los triggers de obeliscos/amuletos, rutas y handoffs de Nilsor, Lurik, Tylaf y Silfind, persistencia de outfits, venta de shards y achievement. Referencias: [The Ice Islands Quest 8.60](https://tibia-wiki.com/8.60/en/quests/The_Ice_Islands), [Norseman Outfits Quest 8.60](https://tibia-wiki.com/8.60/en/quests/Norseman_Outfits_Quest), [What a Foolish Quest 8.60](https://tibia-wiki.com/8.60/en/quests/What_a_Foolish_Quest).


### Santiago: tutorial y hand-in de Cockroach Legs

- El código Mateuz usa `questKV("the-beginning")` para la secuencia de Santiago; al entrar en greeting stage 5/6 intenta consumir tres piernas, da 100 XP una vez y avanza a stage 7; las etapas siguientes cubren salud, daño, comida y derivación a Zirella.
- Se verificó que las IDs de servidor cambiaron entre packs: club fuente `2382` (Alkuriuis) → Mateuz `3270` (nombre `club`, attack 7); cockroach leg fuente `8710` → Mateuz `7882`; coat `3562` se mantiene como `coat`. El código actual usa los IDs Mateuz correctos.
- **Validación:** estática únicamente. El reporte anterior de que Santiago no avanzaba al entregar tres patas requiere reproducirse en Astra; revisar el `questKV`, el disparador del cofre y el ciclo greet/focus con personaje limpio antes de declarar la etapa funcional.
- **Corrección de handoffs:** los objetos de reemplazo Coat 3562, Club 3270 (ambos caminos de confirmación) y Fish 3578 ahora se añaden con `canDropOnMap=false` antes de guardar progreso o cerrar el diálogo. Si el inventario está lleno, la etapa queda abierta para reintentar. El PASS de The Beginning del 25 de noviembre cubre el recorrido normal previo; no prueba estas rutas de capacidad ni la versión actual, por lo que se requiere retest Astra.


### Lee'Delle: Studded Legs Quest (Rookgaard)

- La guía 8.60 describe la ruta a Wasp Tower, recoger una Honey Flower del parche y cambiarla con Lee'Delle por Studded Legs; cada flor adicional también puede cambiarse. No hay storage ni límite de una sola recompensa.
- Alkuriuis consume el item server ID `2103` y entrega `2468`. En el catálogo Mateuz los nombres corresponden a `2984` (Honey Flower) y `3362` (Studded Legs); no se copiaron IDs del pack fuente. El NPC Mateuz usa `StdModule.exchangeItem`, que solo consume el objeto después de que el premio cabe en inventario, y permite repetir el intercambio por cada flor.
- **Dictamen:** flujo de NPC correcto por revisión estática; no hice cambios al handler porque ya coincide. Astra sigue pendiente para diálogo, adquisición de la flor, entrega con capacidad libre/llena y repetición.
- Referencia histórica: [Studded Legs Quest 8.60](https://tibia-wiki.com/8.60/en/quests/Studded_Legs_Quest).

### Hyacinth: clasificación de candidato

- El script fuente Alkuriuis aporta diálogo, pistas y enseñanza de hechizos, pero no contiene una misión de entrega, storage o premio que portar. Por eso no cuenta como quest NPC 8.60.
- El target Mateuz tiene injertada The Rookie Guard: Mission 04, que fue añadida en 9.10. Esa rama está fuera del corte histórico y queda señalada para limpieza coordinada con el resto de la cadena Rookie Guard; no se reporta como misión 8.60.
- Fuentes: [The Rookie Guard, historial 9.10](https://tibia.gg/en/wiki/the-rookie-guard) y `references/alkurius860-source/forgottenserver86/data/npc/scripts/Hyacinth.lua`. No se ejecutó Astra.


### Tom: Druid Outfits Quest on Rook (addon 1)

- La fuente 8.60 exige 50 Bear Paws y 50 Wolf Paws; al confirmar, consume ambas cantidades y concede el primer addon del Druid Outfit. La versión Rookgaard está dentro del alcance (Update 7.8).
- Mateuz conserva el flujo con storage dedicado `DruidBodyAddonRook`, requiere ambos lotes antes de consumir, cambia a estado completado y concede addon 1 para los dos sexos (`148` y `144`). La revisión comparada con Alkuriuis confirma que no se copió un server ID distinto para las patas.
- **Dictamen:** adaptación consistente por revisión estática; Astra pendiente para aceptación, inventario insuficiente/suficiente, doble cobro, outfit persistente tras relogueo y requisito premium.
- El mismo target `tom.lua` también trae The Rookie Guard Mission 06, contenido 9.10. Se excluye de esta ficha 8.60; no se confunde con el addon clásico de Tom.
- Referencias: [Druid Outfits Quest on Rook 8.0](https://tibia-wiki.com/8.0/en/quests/Druid_Outfits_Quest_on_Rook), [Druid Outfit 8.60](https://tibia-wiki.com/8.60/en/Outfits/Druid), [The Rookie Guard, historial 9.10](https://tibia.gg/en/wiki/the-rookie-guard).


### Tom: Druid Outfits Quest on Rook (addon 1)

- La fuente 8.60 exige 50 Bear Paws y 50 Wolf Paws; al confirmar, consume ambas cantidades y concede el primer addon del Druid Outfit. La versión Rookgaard está dentro del alcance (Update 7.8).
- Mateuz conserva el flujo con storage dedicado `DruidBodyAddonRook`, requiere ambos lotes antes de consumir, cambia a estado completado y concede addon 1 para los dos sexos (`148` y `144`). La revisión comparada con Alkuriuis confirma que no se copió un server ID distinto para las patas.
- **Dictamen:** adaptación consistente por revisión estática; Astra pendiente para aceptación, inventario insuficiente/suficiente, doble cobro, outfit persistente tras relogueo y requisito premium.
- El mismo target `tom.lua` también trae The Rookie Guard Mission 06, contenido 9.10. Se excluye de esta ficha 8.60; no se confunde con el addon clásico de Tom.
- Referencias: [Druid Outfits Quest on Rook 8.0](https://tibia-wiki.com/8.0/en/quests/Druid_Outfits_Quest_on_Rook), [Druid Outfit 8.60](https://tibia-wiki.com/8.60/en/Outfits/Druid), [The Rookie Guard, historial 9.10](https://tibia.gg/en/wiki/the-rookie-guard).


### Berenice: The Undersea Kingdom — Calassa handoff

- La guía 8.60 clasifica el envío a Calassa como misión adicional que requiere rango **Relic Hunter**; indica que ese rango llega después de terminar las tres misiones Journeyman. Berenice en Mateuz pedía `TheOrcPowder > 34` y `QuestLine > 44`, lo cual no expresaba el rango requerido. El handler ahora exige los tres cierres que escriben Angus/Mortimer: Lizard Urn `29`, Bonelord Secret `32` y Orc Powder `35`.
- El hand-in anterior consumía `21378` (`torn log book`). El NPC fuente y el catálogo Mateuz identifican el objeto de la quest como server ID `6124`, `damaged logbook`; ahora consume ese ID. Se quitó también el setter `CalassaDoor`, que no tenía consumidor en el datapack.
- Revisión del OTBM Cliente ID activo confirmó el cofre UID `3114` / AID `2001` en `(31937, 32771, 13)` y la puerta AID `1093` / UID `3113` en `(31939, 32771, 13)`. El target no tenía trigger para el UID del cofre: se añadió la acción que entrega `6124` y cambia CalassaQuest `1 → 2` solo cuando el objeto cabe en inventario. La puerta genérica ahora valida AID `1093` mientras CalassaQuest está en `1..2`; fuera de ese estado permanece sellada.
- **Dictamen:** NPC, trigger del logbook y acceso a puerta adaptados estáticamente a Mateuz. No probado en Astra. Pendientes recorrido hasta Calassa, ranking, puerta, cofre con capacidad llena/libre, entrega a Berenice, transición `2 → 3`, reintento y regreso por ruta normal.
- Referencias: [The Explorer Society Quest 8.60](https://tibia-wiki.com/8.60/en/quests/The_Explorer_Society_Quest), secciones sobre el ascenso a Relic Hunter y The Undersea Kingdom.

### Barry: reporte de Mission 02 y paso entre quarters

El handler original Alkuriuis y Mateuz coinciden estáticamente: `report` avanza Questline 9→10 o 11→12 y suma uno a Mission02; `pass` ofrece Magician o Sunken y teletransporta a los mismos destinos de fuente, `(32885,31157,7)` y `(32884,31162,7)`. No hay requisito de item ni recompensa en este diálogo; Astra queda pendiente para verificar etapas, salida y retorno real en el mapa. TibiaWiki ubica a Barry entre Magician y Sunken Quarter y describe el diálogo `pass` seguido del quarter elegido.

Al cotejar spawn, se detectó que el auditor sumaba el atributo `z` del NPC al `centerz`. El loader Mateuz define el `z` opcional del hijo como piso absoluto y usa `centerz` solo si falta; `x/y` sí son offsets. Corregí `audit_alkurius.py` y regeneré las coordenadas derivadas en ambos CSV sin reemplazar estados manuales. Barry queda en `(32884,31160,7)`, coincidiendo con el spawn XML y la ubicación wiki; también se recalcularon los pisos de todos los NPCs candidatos.

**Estado:** revisión estática del flujo de Barry; no probado en Astra. La corrección del auditor no certifica que cada NPC pueda alcanzarse por ruta ni que todos los tiles de destino existan. Referencias: [Yalahar Guard NPCs](https://tibia.fandom.com/wiki/Yalahar_Guard_NPCs), [Barry](https://tibia.fandom.com/wiki/Barry).


### Guardias de Yalahar: reportes de Watching the Watchmen y cruces entre quarters

Se cotejaron las siete contrapartes activas contra Alkuriuis y la guía de Yalahar: Barry, Bruce, Hal, Oliver, Peter, Reed y Tony. Los reportes avanzan solo en los puntos de diálogo del source, sumando uno a Questline y Mission02; los cruces no consumen objetos ni modifican storages de quest. La página wiki confirma que son los guardias entre quarters y que el paso se pide con `pass` y luego el destino. Los flujos de Barry, Bruce, Hal, Oliver, Reed y Tony coinciden estáticamente con fuente; sus spawns están presentes en z=7 tras corregir el parser.

Peter tenía rutas directas por las keywords `factory` y `trade` antes de decir `pass`, y la rama de diálogo no daba la opción de Trade Quarter. Se retiró el bypass, se repuso la selección de los dos destinos y se conservó la descripción de cada quarter fuera del estado de selección. Las coordenadas registradas son: Barry Magician `(32885,31157,7)` / Sunken `(32884,31162,7)`; Bruce Alchemist `(32738,31113,7)` / Cemetery `(32743,31113,7)`; Hal Arena `(32688,31193,7)` / Alchemist `(32688,31188,7)`; Oliver Factory `(32895,31231,7)` / Sunken `(32895,31226,7)`; Peter Factory `(32859,31302,7)` / Trade `(32854,31302,7)`; Reed Cemetery `(32799,31103,7)` / Magician `(32804,31103,7)`; Tony Arena `(32695,31254,7)` / Foreigner `(32695,31259,7)`.

**Estado:** revisión estática de los siete flujos; Peter corregido estáticamente. Ningún cruce se ha recorrido en Astra en este lote. Falta verificar acercamiento a cada guardia, palabra de selección, existencia/seguridad del tile destino, ida y retorno; y cada transición de report en personajes con storages 7–13. Referencias: [Yalahar Guard NPCs](https://tibia.fandom.com/wiki/Yalahar_Guard_NPCs), [In Service of Yalahar Quest](https://tibia.fandom.com/wiki/In_Service_of_Yalahar_Quest).


### Ceiron: Druid Outfits Quest, parte del NPC

El índice 8.60 contiene la guía de Druid Outfits y el script legacy de Ceiron forma parte del contenido de Alkuriuis 8.60. Se cotejaron todas sus ramas con el handler Mateuz: Outfit/Faolan, cuatro tareas y confirmaciones, entrega de muestra de Griffinclaw, recipiente para agua, 100 Demon Dust, Wolf Tooth Chain, permiso `DruidAmuletDoor`, y devolución por pérdida del waterskin a cambio de 1000 gp. La progresión local usa `DruidHatAddon` de 0 a 9; las entregas avanzan etapa solo después de consumir el objeto requerido.

Se corrigió una diferencia: la fuente acepta la palabra `mission` junto con `griffinclaw`/`container` para volver a la pregunta de entrega en la etapa 1; Mateuz no la reconocía. Los catálogos identifican la divergencia de IDs: source 4869 es el Botanist's Container vacío, Mateuz lo representa en 4867; el texto de items.xml marca 4867 como vacío y 4868–4870 como muestras de otras plantas. Los items de la cadena 5937, 5938, 5939, 5906 y 5940 están presentes en el catálogo Mateuz con sus nombres esperados. El reembolso de waterskin de 1000 gp usa `removeMoneyBank` en Mateuz, alias de `removeTotalMoney`; comparado con el helper fuente `removeMoneyNpc`, ambos retiran primero del inventario y luego del saldo bancario. Spawn de Ceiron: `(32661,31715,7)`.

La reauditoría encontró que los handoffs del Botanist's Container y del primer Ceiron's Waterskin avanzaban storages antes de comprobar espacio, y el reemplazo de 1000 gp cobraba antes de entregar. Ahora los tres objetos se añaden sin ground-drop; los dos primeros avances ocurren tras entrega exitosa, y la tarifa del reemplazo se cobra después de crear el waterskin. Si falta espacio, el diálogo permite reintentar; si falla el pago se elimina el waterskin nuevo y no se avanza la conversación.

**Estado:** correcciones de handoff revisadas estáticamente; no es cierre de toda la Druid Outfits Quest. Falta comprobar el recorrido de Griffinclaw y agua, las dos entregas de objetos en mapa, el cofre de la cadena, llegada normal a A Majestic Warwolf, capacidad/reintentos y recorrido completo en Astra. El handler de A Majestic Warwolf está cotejado estáticamente: exige Ceiron stage 9, ofrece el addon con `addon`/`outfit`, y `yes` entrega addons 2 y cierra stage 10. Referencias: [Druid Outfits Quest 8.60](https://tibia-wiki.com/8.60/en/quests/Druid_Outfits_Quest), [Druid Outfit 8.50](https://tibia-wiki.com/8.50/en/Outfits/Druid), [TibiaWiki Druid Outfits Quest](https://tibia.fandom.com/wiki/Druid_Outfits_Quest).


### Ustan: addon corporal de Druid Outfits

La rama de Ustan en Alkuriuis y Mateuz coincide estáticamente con la guía 8.60: al pedir `addon` el NPC inicia el encargo una vez; con `paws` pregunta por 50 Bear Paws y 50 Wolf Paws; `yes` solo progresa si hay 50 de cada uno, consume ambos lotes, deja `DruidBodyAddon` en 2 y concede addon 1 a los outfits Druid masculino/femenino (148/144). Los IDs 5896/5897 coinciden por nombre en el catálogo Mateuz y Ustan tiene spawn en `(32580,32757,6)`. La rama está dentro de un NPC que también enseña hechizos; esos hechizos no se consideran quests ni se revisaron en este lote.

**Estado:** revisión estática del encargo de Ustan; Astra pendiente para comprobar cantidad exacta, consumo, ambos outfits, persistencia tras relog y repetición bloqueada. Referencias: [Druid Outfit 8.0](https://tibia-wiki.com/8.0/en/Outfits/Druid), [Druid Outfits Quest 8.60](https://tibia-wiki.com/8.60/en/quests/Druid_Outfits_Quest).

### Djinn War — Bo'Ques, Fa'Hradin y Gabel (Marid, misiones 1–3)

Se cotejaron los tres handoffs NPC de la cadena Marid contra los scripts originales de Alkuriuis, sus contrapartes Mateuz y la guía histórica. Bo'Ques acepta una sola vez la misión del cookbook (Mission01 0→1), consume el cookbook Mateuz `3234` al confirmar y avanza 1→2 con tres Small Sapphires `3029`; la fuente usa los IDs legacy `2347` y `2146`, que no se copiaron. Fa'Hradin exige Mission01=2, al aceptar pone Mission02=1 y habilita el acceso de la puerta trasera; para cerrar la misión exige el estado RataMari=2 y el Spyreport Mateuz `3232`, que consume antes de avanzar Mission02 a 2. Gabel requiere Mission02=2, pone Mission03=1 al aceptar y solo debe completar cuando la acción del mapa haya cambiado Mission03 a 2; el `yes` final pone Mission03=3, abre el acceso Marid y concede `Marid Ally`.

Los tres NPCs aparecen en los spawns del OTBM/TSV de esta instancia: Bo'Ques `(33102,32521,5)`, Fa'Hradin `(33104,32540,5)` y Gabel `(33101,32520,1)` según el inventario de spawns. Bo'Ques y Fa'Hradin coinciden estáticamente con la fuente. Se encontró que faltaba en Mateuz el trigger UID `3024` de intercambio de lámparas descrito en `actions/scripts/quest/systems/system2.lua`; se portó de forma acotada en `data/scripts/actions/quests/djinn_war_marid_lamp.lua`, sin copiar el sistema genérico. El handler consume la lámpara encantada Mateuz `3231`, entrega la lámpara dormida Mateuz `3263` y avanza Mission03 de 1 a 2 solo cuando el premio cabe en el inventario. La fila TSV del UID señala `(33048,32630,1)` con AID `2001`; esa fixture y posición requieren revisión visual en Nexa antes de certificar el mapa. Falta validar en Astra la secuencia normal, consumos y premio, capacidad, storage y que Gabel no permita terminar antes del intercambio. El recorrido NPC no acredita por sí solo el mapa ni el resto de la quest.

Referencias: [The Djinn War — Marid Faction](https://tibia.fandom.com/wiki/The_Djinn_War_-_Marid_Faction), [guía histórica de la misión Marid](https://tibia.gg/en/wiki/the-djinn-war-marid-faction), y scripts fuente `Bo'ques.lua`, `Fa'hradin.lua`, `Gabel.lua` y `Rata'mari.lua`.

### Lote S: Postman Missions 05–07 — Fibula, uniformes y medidas

La guía histórica 8.60 incluye las diez misiones de Postman; el corte del lote cubre solo los handoffs verificados en esta revisión. Dermot recibe el Present cuando Mission05=2; aceptar consume el item Mateuz `3218` (`present`) y cambia a 3. Su venta clásica de llave de Fibula cobra 2,000 gp y entrega la wooden key Mateuz `2968` con AID `3940`. Kevin y Hugo encadenan Mission06: Kevin abre stage 1; Hugo informa sobre el pattern y cambia a 2; Kevin a 3; Talphion avanza el diálogo de `dress pattern` en cuatro respuestas y cierra en 4; Kevin/Eloise/Noodles gestionan stages 5–10; Hugo al final pasa 11→12. La rama de Hugo correspondiente a Beggar Outfit queda sin auditar en esta ficha.

En Mission07, Kevin inicia en 1 y pide seis contribuciones: Benjamin, Kroox (la medida de Lokur), Dove, Liane, Chrystal y Olrik. Las cinco ramas directas y la de Kroox incrementan una vez cada una, con storages individuales; Dove consume Grapes (source 2681 → Mateuz 3592), Liane consume 12 Arrows (source 2544 → Mateuz 3447), y Olrik usa su apuesta. Al completar seis, el total correcto es 7; Kevin debe continuar y poner Mission07=8 para abrir Mission08.

**Defectos corregidos:** Mateuz esperaba Mission07=8 y guardaba 9, desplazando el contador una etapa; ahora Kevin espera 7 y registra 8. Lokur en Mateuz bloqueaba la derivación hasta la etapa 6 y aumentaba el contador sin entregar medidas; el source solo lo refiere a Kroox con Mission07 activo. Ahora Lokur no incrementa progreso y Kroox habilita su entrega desde Mission07>=1. Esto permite reunir las seis medidas en el orden que describe la quest, sin inventar una séptima.

**Alcance y estado:** adaptación estática de los handoffs de Dermot, Dove, Liane, Talphion, Benjamin y Chrystal; Kevin/Hugo son parciales porque Kevin conserva otras misiones pendientes y Hugo incluye la rama Beggar Outfit; Kroox es parcial porque también contiene Sam's Old Backpack. Lokur y Olrik tenían fichas previas; se corrigió Lokur y no se volvió a validar Olrik. Todos requieren Astra para validar conversación, consumos, dados, persistencia, recompensa, orden libre y cierre; no se ejecutó el cliente en este lote.

**Corrección adicional de Dermot:** la relectura del handler encontró que la compra descontaba 2,000 gp antes de intentar crear la wooden key; si el inventario estaba lleno, el cobro podía quedar hecho sin entregar la llave. Mateuz ahora intenta añadir la llave 2968 sin permitir ground-drop, cobra solo si la entrega funciona y retira la llave si el pago falla. El AID 3940 se aplica únicamente tras cobrar. La guía 8.60 confirma el precio de 2,000 gp y que la llave 3940 abre el acceso del Deeper Fibula Quest. Pendiente probar en Astra: inventario lleno/reintento, oro en inventario y banco, sin fondos, AID 3940 y puerta correcta.

Referencias: [The Postman Missions Quest 8.60](https://tibia-wiki.com/8.60/en/quests/The_Postman_Missions_Quest), [guía histórica del Mission 05–06](https://tibia.fandom.com/wiki/The_Postman_Missions_Quest/Spoiler), scripts fuente `Kevin.lua`, `Dermot.lua`, `Hugo.lua`, `Talphion.lua`, `Benjamin.lua`, `Kroox.lua`, `Dove.lua`, `Liane.lua` y `Chrystal.lua`.


### Lote T: Budrik, Bron y Bunny Bonecrusher

**Budrik — To Outfox a Fox (Update 8.1):** la guía 8.60 describe aceptar con `mission`/`yes`, llevar el Mining Helmet y reportarlo con `mission`; se entrega otro Mining Helmet. Source Alkuriuis usa IDs 7497 y 7939, ambos catalogados allí como Mining Helmet; Mateuz utiliza 139 y 875, igualmente llamados Mining Helmet en su catálogo. El handoff y el avance 0→1→2 están presentes estáticamente. No confundir esos IDs entre packs.

La misma fuente inicia también la tarea de Killing in the Name Of (Update 8.5): 5,000 minotaurs, seguida por un intento contra The Horned Fox. El flag compartido está mapeado en Mateuz como `PlayerStorageKeys.killingInTheNameOfJoin=100157`; no es un storage sin definir. La tarea, sin embargo, no queda funcional por ese mapeo: una búsqueda en `src/` y `data/` no encontró escritor de `MonsterKillCount.MinotaurCount` ni `BossKillCount.FoxCount`; el NPC solo inicializa/lee estos valores. Además, su handoff terminal decía gracias repetidamente sin grabar la etapa final. La guía histórica confirma las 5,000 muertes y la caza de Fox.

**Corrección estática (2026-12-05):** el NPC acepta ahora también `task` (la fuente Alkuriuis usa ese keyword, además de la guía 8.60 que usa `mission`) y el reporte tras `BudrikMinos == 2` / `FoxCount == 1` avanza a etapa 3; las conversaciones posteriores responden que la tarea ya se completó, como la fuente. La rama aún no está funcionalmente completa: falta implementar y verificar el conteo de los cuatro tipos de minotauro, el crédito de muerte del Horned Fox y su marcador/ruta. No se ejecutó Astra.

Referencias: [To Outfox a Fox Quest 8.60](https://tibia-wiki.com/8.60/en/quests/To_Outfox_a_Fox_Quest), [Killing in the Name of... Quest 8.60](https://tibia-wiki.com/8.60/en/quests/Killing_in_the_Name_of_Quest).

**Bron — Barbarian Outfits Quest (Update 7.8):** comparación estática de la rama Bronze/source y Mateuz: la secuencia de diálogo con Ajax, Fighting Spirit (5884), 50 piezas verdes y 50 rojas, 10 spools of yarn (5886), Warrior’s Sweat (5885) y addon 2 coincide con la guía. El handler consume los materiales de las etapas esperadas y concede addon a ambos sexos. Esta ficha cubre a Bron, no la ejecución integral de Ajax, los comerciantes de materiales ni persistencia; Astra pendiente.

**Bunny Bonecrusher — Tower Defence (Update 8.1):** el script fuente Alkuriuis solo contiene diálogo militar y no implementa la quest. Mateuz ya tiene un handler que da el paquete, valida el password de Thanita y otorga cuatro tipos de flechas. No presentarlo como portación hecha desde ese script. Queda parcial porque falta cotejar en Mateuz el handoff con Thanita, la acción Fire Bug sobre la cama, el paso/puerta del Goblin Leader, el password por personaje, capacity y consumos; Astra pendiente.

Referencias históricas: [To Outfox a Fox Quest 8.60](https://tibia-wiki.com/8.60/en/quests/To_Outfox_a_Fox_Quest), [Barbarian Outfits Quest 8.60](https://tibia-wiki.com/8.60/en/quests/Barbarian_Outfits_Quest), [Tower Defence Quest 8.60](https://tibia-wiki.com/8.60/en/quests/Tower_Defence_Quest).


### Daniel Steelsoul y el marcador común de Killing in the Name Of

La guía histórica confirma que Against the Spider Cult es de Update 8.1, pide nivel 42 y recompensa Terra Amulet. El NPC Mateuz exige nivel 42, inicia la cadena en stage 1, entrega Terra Amulet en stage 5 cuando se reporta, respeta capacidad y cierra stage 6. Los IDs fuente/Mateuz son 7887/814; ambos catálogos llaman al objeto Terra Amulet. La activación por NPC coincide estáticamente; falta comprobar los cuatro egg actions y el hand-in en Astra.

También se cotejaron las cuatro tareas de Daniel descritas para Edron en la guía 8.60: 100 trolls (200 XP/200 gp), 150 goblins (300 XP/250 gp), 300 rotworms (1000 XP/400 gp) y 500 cyclopes (3000 XP/800 gp). Los umbrales, recompensas y diálogos de los NPC Mateuz coinciden en revisión estática. Esto no confirma que el evento de muertes incremente los contadores ni que la geografía permita todos los recorridos. Las tablas de cacería de otras ciudades se dejan para su propia revisión, sin incorporar entradas posteriores al corte.

**Corrección compartida:** el árbol fuente Alkuriuis define `JOIN_STOR=100157` en su librería Killing in the Name Of. Mateuz tenía referencias sin definición en Budrik, Daniel Steelsoul, Grizzly Adams, Gabel, Malor, Lugri y Raymond Striker. Se agregó `PlayerStorageKeys.killingInTheNameOfJoin=100157` como clave nombrada del destino y se reemplazaron las referencias en esos siete handlers. La búsqueda estática confirmó que ya no quedan usos de `JOIN_STOR` sin resolver en `data/npc`; no se ejecutó el servidor/Astra. Se conserva el identificador histórico porque la librería fuente lo utiliza como estado compartido de inscripción/rango y no existe otro uso de `100157` en el datapack Mateuz antes de esta adición.

Referencias: [Killing in the Name Of Quest 8.60](https://tibia-wiki.com/8.60/en/quests/Killing_in_the_Name_of_Quest), [Against the Spider Cult Quest 8.60](https://tibia-wiki.com/8.60/en/quests/Against_the_Spider_Cult_Quest).


### Brodrosch: transporte de Cormaya y Farmine, exclusión de Gnomprona

Se cotejó el NPC fuente con Mateuz. Se conserva la ruta a Cormaya y el cambio de Postman Mission 01 de 4→5 al tomar el viaje; también la ruta a Farmine con destinos según etapa de The New Frontier (Update 8.54). Se retiró del handler Mateuz la ruta y la opción de diálogo a Gnomprona: esa zona fue añadida en Update 12.90 y no pertenece al mundo 8.60.

El spawn del inventario es Brodrosch `(32659,31957,15)`. Estado: adaptación estática del NPC y limpieza de la rama posterior; sin pruebas Astra. Pendiente validar precio/condición, los distintos pisos de Farmine, Postman handoff, llegada a Cormaya y retornos. Fuentes: [The New Frontier Quest 8.60](https://tibia-wiki.com/8.60/en/quests/The_New_Frontier_Quest), [Gnomprona](https://tibia.fandom.com/wiki/Gnomprona) (Update 12.90).


### Azalea: corte de Adventurer’s Stone 9.80

La comparación del candidato no encontró misión clásica de Azalea en Alkuriuis: el NPC maneja bendiciones, curación y diálogo. Retiré del handler Mateuz la rama de reemplazo de Adventurer’s Stone, incluidos item 16277 y storage `Storage.Quest.U9_80.AdventurersGuild.FreeStone.Alia`; la piedra fue implementada en Update 9.80. Se conservaron las bendiciones y servicios clásicos, que quedan fuera de esta migración. Estado: revisión estática; no se ejecutó Astra.

Referencia histórica: [Adventurer’s Stone](https://tibia.gg/en/wiki/adventurers-stone), historial de implementación 9.80.


### Barnabas Dee y Barazbaz: exclusión de Dark Trails / Oramond 10.50

La revisión de ambos source/target confirma que sus ramas de misión son de Dark Trails/Oramond: Barazbaz maneja handoffs de ritual, archivos, sewers y notebook; Barnabas está ligado al handoff de The Powder of the Stars. Mateuz las guarda bajo `Storage.Quest.U10_50`. Dark Trails y Oramond pertenecen a Update 10.50, fuera del corte 8.60. Ninguno aparece en el mapa QA (spawn count 0) ni en `data/world` spawn XML. Se retiraron los dos scripts NPC del destino, evitando dejar esas misiones post-8.60 registradas en el pack; no hay rama 8.60 que adaptar. Astra no aplica sin NPC ni spawn del mapa base. Referencia: [Dark Trails Quest, Update 10.50](https://tibia-wiki.com/live/en/quests/Dark_Trails_Quest).


### Baxter: Machinery of War, revisión estática y brechas de migración

Machinery of War está dentro del corte: TibiaGG la fecha en Update 8.20 y lista nivel 50. La guía define tres tareas: reparar 4 outposts y 2 walls (44 Bricklayers’ Kits), incendiar 8 ballistae, 8 catapults y seis ruedas de siege towers, y consultar los war plans; las reparaciones/equipos tienen enfriamiento de unas 6–7 horas y el informe de planes da 1,000 XP, repetible tras varios días. Los rangos dependen del total de achievements. Referencia: [Machinery of War Quest](https://tibia.gg/pt-br/wiki/machinery-of-war-quest).

La fuente Alkuriuis `Baxter.lua` usa un solo storage 45210 para estados incompatibles; `bricklayerKit.lua` solo marca una transición, no cuenta cada una de las seis ubicaciones, consume el kit sin comprobar que la transformación haya sido válida y da 100 XP por cada uso. `fireBug.lua` tampoco mantiene contadores por cada máquina: concede XP por uso y cambia el storage en el primer objeto. Mateuz `baxter.lua` actualmente solo tiene trade, sin conversación de misión. No se copió esa lógica defectuosa ni se marcó como migrada. Falta identificar los IDs server-side de los objetos en el OTBM ClientID que usa Mateuz y comprobar transforms/reutilización; después implementar progreso persistente, cooldowns y rangos. Astra pendiente.


### Machinery of War: cotejo del OTBM Mateuz

Se escaneó en modo lectura el mapa activo `OTMap-ClientID.otbm` (SHA-256 y posiciones completos en [machinery-of-war-map-review.md](machinery-of-war-map-review.md)). El parser encuentra 44 segmentos rotos `6280–6283`, agrupados espacialmente alrededor de los seis marcadores fuente: siete por cada uno de cuatro outposts y ocho por cada uno de dos muros. Los dos objetos de planes tienen AID 45210, item 8070/8071, en `(32974,31773,8)` y `(32975,31773,8)`. El sidecar de traducción del mapa server-ID confirma las conversiones del Fire Bug `5468→5467`, Bricklayers’ Kit `8613→7785`, walls `6281–6284→6280–6283` e intact walls `1025/1026→1270/1271`.

La lectura del selector de Alkuriuis y el mapa muestra 11 targets `5609` (catapult) y 9 targets `5697` (ballista), mientras la guía describe 8 de cada máquina; los item IDs `5701–5703` aparecen seis veces cada uno, sin probar por sí solos la cantidad de ruedas físicas. Se conserva Baxter como parcial: antes de portar tareas de equipo hay que resolver visualmente cuáles son objetivos en Nexa, y definir cooldown de mundo y restauración de objetos/raid sin persistencia incorrecta al reiniciar. Astra aún no ejecutado.
### Boozer: The Ultimate Booze (Update 8.10)

Se cotejó la conversación de Boozer, el flujo de la botella y el premio descrito por la guía: iniciar con `mission`/`yes`, llenar la botella vacía en el cask de brown ale de Kazordoon y regresar por 100 XP, una Light Shovel y 10 Platinum Coins. En Mateuz los IDs son `138` (empty beer bottle), `136` (beer bottle), `5538` (cask), `5710` (light shovel) y `3035` (platinum coin). El mapa Cliente ID activo incluye el cask en `(32573,31906,4)` y Boozer aparece en `(32921,32068,5)`. La referencia legacy usa 7496→7495 y cask 8176; no se copiaron esos IDs al datapack destino.

Se añadió `data/scripts/actions/quests/ultimate_booze_bottle.lua`: la botella solo se transforma si se usa sobre el cask Mateuz y avanza la etapa 1→2; el llenado puede usarse fuera de la misión, como el objeto original. Boozer entrega una sola botella al aceptar, vuelve a explicar el siguiente paso cuando está en etapa 1, consume una botella llena al cerrar y solo entonces marca etapa 3 y concede la recompensa. Si no hay capacidad para ambos premios, conserva el progreso y el objeto para reintentar. Se agregó la misión al quest log de Tibia Tales.

**Estado:** adaptación estática de la ruta de NPC y del objeto. El diálogo, gates por storage, consumo y bloqueo de repetición se inspeccionaron en código; el cask y spawn de NPC se localizaron en los datos de esta instancia. Astra no se ejecutó: quedan por probar la acción de llenar, el regreso a Boozer, recompensa y experiencia, falta de capacidad, bottle incorrecta y repetición tras completar.

Referencia: [The Ultimate Booze Quest — TibiaGG, Update 8.10](https://tibia.gg/en/wiki/the-ultimate-booze-quest); fuente legacy Alkuriuis `UltimateBoozebeerBottle.lua` usada solo para comparar el comportamiento y traducir IDs.

### Billy y Bolfona/Frafnar: canjes clásicos de Rookgaard y Beregar

**Billy — Small Health Potion (Update 8.20):** la guía 8.60 describe el canje de una Pan por una Small Health Potion y permite repetirlo con cada pan adicional. La rama Mateuz utiliza IDs destino `3466` (Pan) y `7876` (Small Health Potion), entrega el premio antes de retirar el requisito mediante `StdModule.exchangeItem`, y conserva las respuestas sin objeto. El NPC aparece en `(32040,32205,7)`. La fuente Alkuriuis `2563→8704` fue cotejada por nombre, sin reutilizar sus IDs.

**Bolfona/Frafnar — Sweet as Chocolate Cake (Update 8.40):** el recorrido consta de aceptar con Frafnar, entregar el Chocolate Cake a Bolfona, contestar `Frafnar` y volver para abrir el acceso occidental de la mina. Bolfona consume el item Mateuz `8019` y cambia el storage de 1→2; Frafnar cierra en 3 y habilita `DoorWestMine`. Si el jugador se equivoca al decir el nombre, el cake se consume, pero la guía confirma que se puede volver a Frafnar y contestar `yes` para continuar. El source usa chocolate cake `8847`; no se copiaron IDs legacy. Spawns: Billy `(32040,32205,7)`, Bolfona `(32533,31437,10)`; Frafnar queda enlazado en su ficha NPC.

**Estado:** revisión estática de estos handoffs NPC; no equivale a completar el mapa ni la cadena de Beregar. Astra pendiente para confirmar intercambio, consumos, storages, reintento, repetición de Billy y acceso a la mina.

Referencias: [Small Health Potion Quest 8.60](https://tibia-wiki.com/8.60/en/quests/Small_Health_Potion_Quest), [The Hidden City of Beregar — Sweet as Chocolate Cake](https://tibia.gg/en/wiki/the-hidden-city-of-beregar).

### Carina: What a Foolish Quest — Scared Carina (Update 8.10)

Se cotejó la rama de miedo con el handler Mateuz: al responder `yes` al diálogo de mouse, consume el Toy Mouse `123` y fija `ScaredCarina=1`, igual que el source con el ID legacy `7487`. También se revisó el intercambio secundario de la carta de Chantalle por el Precious Necklace: source `8768→8767`, Mateuz `7940→7939`; el pago de 5,000 gp usa `removeMoneyBank`, que conserva el cobro entre inventario y banco. El spawn del NPC está en `(33015,32047,6)`.

**Estado:** adaptación estática de la rama NPC y traducción de IDs; no se ejecutó en Astra. Pendiente probar requisito del toy mouse, storage, pago, consumo de carta, entrega del collar, capacidad y diálogo/reintento.

Referencia: [What a Foolish Quest 8.60](https://tibia-wiki.com/8.60/en/quests/What_a_Foolish_Quest).

### Charlotta: The Errand — The Shattered Isles (8.0)

La guía 8.60 indica que Eleonore entrega 200 gp; Charlotta recibe el pago y devuelve al jugador con la contraseña `peg leg`. El script fuente consume 200 gp con `removeMoneyNpc` y avanza `TheErrand` de 1 a 2. La contraparte Mateuz conserva los mismos estados, diálogo y pago usando `removeMoneyBank`, con el helper del destino que cubre el saldo del inventario y el banco. El spawn registrado es `(32268,32841,7)`.

**Estado:** revisión estática del handoff NPC; sin ejecución Astra. Falta probar la ruta desde Eleonore, pago exacto, estado 2, contraseña con Eleonore y pasos siguientes de The Shattered Isles.

Referencia: [The Shattered Isles Quest 8.60 — Mission 2: The Errand](https://tibia-wiki.com/8.60/en/quests/The_Shattered_Isles_Quest).

### Broken Servant Sentry: excluir Elementalist Outfits (Update 9.10)

El source Alkuriuis y la contraparte Mateuz implementan únicamente Elementalist Outfit y sus addons: 20 Slime Moulds, Mage's Cap y Elemental Spikes. La fuente oficial de historia la fecha en Update 9.10, fuera del corte 8.60. El inventario del mapa de QA no contiene spawn del NPC y no se encontraron otras referencias de uso al script Mateuz, por lo que se retiró `data/npc/crystalserver/quests/broken_servant_sentry.lua`.

**Estado:** excluido del set de migración 8.60 con causa confirmada en la versión y sin spawn de mapa; no requiere prueba Astra.

Referencia: [Elementalist Outfits Quest — Update 9.10](https://tibia.gg/en/wiki/elementalist-outfits-quest).

### Cael: Tomes of Knowledge y gates de The New Frontier (Update 8.54)

Se cotejó el handler Mateuz completo con Cael de Alkuriuis. El tramo de turn-in requiere New Frontier Mission 08 completada para aceptar los primeros seis tomos y Mission 10 para tomos posteriores; consume un Tome Mateuz `10217`, incrementa `TomeofKnowledge` hasta 12, y en los umbrales 7/8/10 habilita Snake Head Teleport, Corruption Hole y Zao Palace Doors. Con 12 tomos, las entregas posteriores conservan la rama de 5,000 XP del source. También se revisaron los 13 tópicos de respuesta, el intercambio de Red Lantern→Dragon Statue Kit y Red Cloth→Dragon Throne Kit, los crests de Warmaster addons y el acceso al trade desde 6 tomos. El item Mateuz `10217` está nombrado Tome of Knowledge en `items.xml`; el spawn de Cael figura en `(33028,31513,10)`.

La revisión se limita a este NPC: no certifica que los tomos se obtengan, que las puertas/teleports abran o que toda The New Frontier esté completa. El código Mateuz usa los estados del pack y no se portó la storage custom de QuestPoints de Alkuriuis.

**Estado:** cotejo estático/adaptación de Cael dentro del corte 8.54/8.60; Astra y transiciones de mapa pendientes. No se encontró una diferencia inequívoca que amerite cambiar código en este handler.

Referencias: [Tomes of Knowledge Quest 8.60](https://tibia-wiki.com/8.60/en/quests/Tomes_of_Knowledge_Quest), [The New Frontier Quest 8.60](https://tibia-wiki.com/8.60/en/quests/The_New_Frontier_Quest).

### Carlos: The Beginning, tutorial de Rookgaard (Update 8.20)

La guía histórica describe el flujo de Carlos: aceptar la ayuda de outfit, volver después de usar Set Outfit, aceptar la tarea de comida, cazar carne o jamón, vender el alimento por 2 gp y continuar hacia el puente. Se cotejaron las etapas de `greeting`/`journal` con el `CarlosNpcGreetStorage`/`CarlosQuestLog` legacy y el uso del intercambio; los items Mateuz `3577` (meat) y `3582` (ham) coinciden por nombre, y el shop conserva 2 gp por unidad. Mateuz usa `questKV("the-beginning"):scoped("carlos")` para guardar greeting, journal y habilitación del trade; el tutorial no es un NPC de misión aislada sino una parte de la cadena inicial junto a Santiago y Zirella.

La contraparte conserva los handoffs y el cierre tras la venta; incluye una hint hacia el puente. El diálogo de despedida omite la nota del source sobre `skip tutorial` en personajes futuros. El check del puente queda en el mapa/script de transición, fuera de este NPC.

**Estado:** revisión estática del NPC; no valida The Beginning completa, el estado persistente de `questKV`, la salida de la tienda ni el cruce del puente. Astra pendiente para probar outfit, loot/hunt, venta, quest log, relog y paso normal.

Referencias: [The Beginning — Update 8.20](https://tibia.gg/en/wiki/the-beginning), [Carlos NPC](https://tibia.gg/en/wiki/carlos).

### Chavis: excluir Oramond / To Take Roots (Update 10.50)

La contraparte source/target solo gestiona recolectar cinco Juicy Roots para sumar un voto a la misión de Oramond. La guía de historia fecha a Chavis y la tarea en Update 10.50, posterior a 8.60. El TSV del mapa de QA da cero spawns y no se hallaron otras referencias locales al NPC; se retiró `data/npc/crystalserver/quests/chavis.lua`.

**Estado:** excluido del alcance 8.60 con versión y ausencia de spawn confirmadas; no requiere Astra.

Referencia: [Chavis — Update 10.50](https://tibia.gg/en/wiki/chavis).

### A Beggar: retirar handoff de Dark Trails (Update 10.50)

El NPC source/target solo contiene el handoff de Dark Trails hacia el Beggar King y Chavis. A Beggar no tiene spawn en el mapa QA. Se eliminó `data/npc/crystalserver/quests/a_beggar.lua`, que además contenía la única referencia textual restante a Chavis después de retirar su script.

**Estado:** excluido de 8.60 por ser parte de Dark Trails 10.50 y no tener spawn; no requiere Astra.

Referencia: [Dark Trails Quest — Update 10.50](https://tibia.gg/en/wiki/dark-trails).


### Dorian: The Thieves Guild Quest (Update 8.20; 8 misiones)

Se comparó `Dorian.lua` de Alkuriuis con `data/npc/crystalserver/shops/mixed/dorian.lua` de Mateuz y con los IDs/nombres de ambos `items.xml`. Los ocho handoffs mantienen el orden de etapas, el diálogo para unirse con `thieves`, las preguntas de confirmación y los consumos: 10 tusks (`3956` source → `3044` Mateuz), valuable vase (`8760` → `227`), invitation (`8761` → `7933`), Mina Losa painting (`8699` → `7871`), stolen golden goblet (`8698` → `7870`), fishnapped goldfish (`8764` → `7936`) y compromising letter (`8763` → `7935`). En la misión 8 Dorian entrega el note (`8701` → `7873`); al reportar completion actualiza misión 8, questline y `Door`. El árbol de storage de Mateuz usa el namespace compat `Storage.Quest.U8_2.TheThievesGuildQuest`, compartido por sus NPCs relacionados.

Se quitó el alias `join`: en la guía y el source clásico la admisión se inicia con `thieves`. No se detectó divergencia adicional en este handler. La guía confirma ocho misiones y fecha la quest en Update 8.20. Las rutas de Oswald, Ahmet, Percybald, Nurik, Snake Eye, Herbert, Chantalle/Bertram, el portal y la recompensa de la puerta no quedan certificadas por esta revisión individual.

**Estado:** cotejo estático/adaptación del handoff de Dorian. Astra pendiente; la cadena completa, sus NPCs de apoyo, mapa, consumos y recompensa de puerta aún requieren recorrido normal antes de declarar la quest completa.

### Nurik: canje de Mission 04 seguro ante capacidad insuficiente

La guía 8.60 confirma que el Nurik del depot de Venore recibe el Deed of Ownership disfrazado de embajador enano y entrega The Famous Mina Losa Painting. El handler Mateuz consumía el documento antes de `addItem(7871)`, cuyo resultado no se comprobaba. Ahora verifica el documento, crea y entrega la pintura con `addItemEx` antes de consumir el deed; si no cabe, elimina el objeto temporal, informa cómo reintentar y mantiene el documento y la etapa. Si la retirada del documento falla tras la entrega, elimina exactamente el objeto de pintura recién creado y no avanza el storage.

**Estado:** corrección estática del handoff; Astra pendiente para revisar apariencia lookType 66, secuencia de cuatro confirmaciones, capacidad llena, entrega/reintento, etapa 7 y reporte posterior a Dorian.

Referencia: [The Thieves Guild Quest 8.60](https://tibia-wiki.com/8.60/en/quests/The_Thieves_Guild_Quest).


### NPCs auxiliares: Herbert y Snake Eye; Theodore Loveless

Se cotejaron por separado los handoffs restantes alrededor de Dorian y el NPC que recibe el cigar de Bozo. **Herbert** solo ofrece la carta para Mission 06 activa; solicita 1,000 gp y entrega `letter to Chantalle` (source `8768` → Mateuz `7940`). **Snake Eye** conserva el avance de Mission 04 de 1 a 2 al preguntar `documents` y remite a Ahmet; su rama separada de Travelling Trader queda fuera de este cotejo. **Theodore Loveless** consume un Cigar al confirmar `yes` en la misión de Bozo, establece la storage de Cigar y reproduce el efecto; el item mapea de `7499` a `141` por nombre.

**Estado:** revisión estática de handoffs NPC; Astra pendiente. Esto no cierra The Thieves Guild ni What a Foolish Quest: faltan los recorridos conectados, objetos/acciones de mapa y las verificaciones de Bozo/Chantalle.

Referencias: [The Thieves Guild Quest 8.60](https://tibia-wiki.com/8.60/en/quests/The_Thieves_Guild_Quest), [What a Foolish Quest 8.60](https://tibia-wiki.com/8.60/en/quests/What_a_Foolish_Quest).


### Arkulius y Briasol: Elemental Spheres; Travelling Trader Mission 04

**Arkulius.** La guía 8.60 fecha Elemental Spheres en Update 8.20 y confirma nivel 80 y tres misiones. El diálogo del NPC Mateuz conserva el gate de nivel, la aceptación, los cuatro requisitos elementales por vocación, el paso al estado 2 y el turno final de neutral matter que asigna la recompensa correspondiente. Se cotejaron los nombres de los objetos y la traducción de IDs (fuente → Mateuz): Eternal Flame `8304→946`, Mother Soil `8305→947`, Flawless Ice Crystal `8300→942`, Pure Energy `8306→948`, Neutral Matter `8310→954`; recompensas Dragon Robe `8867→8039`, Greenwood Coat `8869→8041`, The Ironworker `8853→8025` y Windborn Colossus Armor `8883→8055`. La revisión no valida máquinas, portales, boss, grupo de cuatro vocaciones ni el rescate completo de Alverus.

**Briasol.** La rama de Fine Vase solo responde con Travelling Trader Mission 04 activa; cobra 1,000 gp, pasa la misión a etapa 2 y entrega Fine Vase. El ID source `7582` corresponde a Mateuz `227` por nombre de item. El handoff posterior a Rashid y la fragilidad/rotura del objeto quedan fuera de esta revisión.

**Estado:** ambos cotejos son estáticos; no equivalen a completar las quests. Astra pendiente para los flujos normales y sus dependencias de mapa.

Referencias: [Elemental Spheres Quest 8.60](https://tibia-wiki.com/8.60/en/quests/Elemental_Spheres_Quest), [The Travelling Trader Quest 8.60](https://tibia-wiki.com/8.60/en/quests/The_Travelling_Trader_Quest).


### Revisión parcial: Buddel y Captain Haba

**Buddel.** La fuente Alkuriuis exige Barbarian Test antes de viajar. El Mateuz actual añade la opción clásica de Dwarven Ring y destinos erróneos por ebriedad, respaldados por referencias históricas. La revisión posterior confirmó que el bloqueo de Helheim antes de Ice Islands Questline 30 corresponde al permiso que Hjaern concede en la cadena 8.60; no se debe retirar como custom. La secuencia `no`/`yes`, consumo del anillo, probabilidad/destino exactos y rutas de regreso aún requieren cotejo.

**Captain Haba.** La guía 8.60 fecha The Hunt for the Sea Serpent en Update 8.20 y describe dos misiones. El NPC source consume cinco Fish, Northern Pike, Green Perch y Rainbow Trout en ese orden; Mateuz conserva cuatro handoffs con los stages `FishForASerpent` 1→5 y los items mapean por nombre. La aventura no queda cerrada: Mateuz abre el viaje estableciendo `QuestLine=1`, pero la rama de saludo y cuevas espera `QuestLine=2`; una búsqueda exhaustiva del pack no halló el setter de 2. Tampoco aparece un setter para `Direction`, aunque el Captain Haba (Open Sea) depende de ese valor para resolver las respuestas al vigía. El teletransporte difiere entre source (`31947,31045,6`) y Mateuz (`31942,31047,6`); falta verificar ambos en el mapa.

**Corrección estática del quiz de instrucciones (2026-12-05).** En `captain_haba_open_sea.lua`, los tres condicionales comparaban `getTopic()==1`; las respuestas `straight`, `larboard` y `starboard` no podían avanzar de forma ordenada, y caían en las ramas de navegación real que escriben `SuccessSwitch`/`Direction`. Ahora cada topic (1/2/3) valida una respuesta, muestra corrección si falla, avanza o cierra el quiz y evita ejecutar la lógica de la cacería durante el tutorial. Esto arregla solo el entrenamiento conversacional; no completa el teletransporte, el estado de descubrimiento, los disparadores del telescopio/grúa ni la cacería.

**Estado:** revisión y adaptación parcial; el gate Helheim de Buddel queda reconciliado estáticamente. Captain Haba aún requiere disparadores/estados de mapa y recorrido en Astra; Buddel requiere reconciliar detalles de viaje y runtime. No se alteró el estado de la quest ni las posiciones hasta localizar el evento/mapa que debe producir la transición de la cacería.

Referencias: [The Hunt for the Sea Serpent Quest 8.60](https://tibia-wiki.com/8.60/en/quests/The_Hunt_for_the_Sea_Serpent_Quest), [The Ice Islands Quest 8.60](https://tibia-wiki.com/8.60/en/quests/The_Ice_Islands), [Buddel — mechanics and ring travel](https://tibia.fandom.com/wiki/Buddel).


### Captain Bluebear: Postman Mission 01 y corte de rutas 8.60

Se cotejó el handoff de viaje a Carlin: al completar la travesía, si Postman Mission 01 estaba en etapa 1, Mateuz la avanza a 2 como el source. Se eliminaron del NPC Mateuz las rutas y menciones de Roshamuul, Oramond y Krailos: fueron incorporadas en updates 10.30, 10.50 y 10.90 respectivamente. Se conservaron las rutas clásicas del source (Carlin, Ab'Dendriel, Edron, Venore, Port Hope, Svargrond, Liberty Bay y Yalahar) y el gate de Searoutes Around Yalahar.

**Estado:** adaptación estática del NPC dentro de 8.60. Astra pendiente para precios, destinos, requisito de Yalahar y la progresión de Postman Mission 01.

Referencias: [anuncio oficial del Update 10.30: Roshamuul](https://www.tibia.com/news/?id=2626&subtopic=newsarchive), [Oramond — Update 10.50](https://tibia.fandom.com/wiki/Updates/10.50), [Krailos — Update 10.90](https://tibia.gg/en/wiki/krailos).
### Costello: White Raven Monastery y Rest in Hallowed Ground

Se cotejaron los dos handoffs del NPC con la referencia Alkuriuis, Mateuz y guías históricas. **The White Raven Monastery** está dentro del corte (Update 7.24): aceptar la investigación habilita las puertas; entregar el Monk's Diary consume el objeto 3212 y da un Blessed Ankh 3214 una sola vez. **Rest in Hallowed Ground** también está dentro del corte (Update 8.10): Costello entrega el special flask 133 cuando la misión de Amanda está activa y se confirma su nombre, y avanza el questline. Los nombres de los tres IDs coinciden con `items.xml` de Mateuz. Se conserva la exigencia de completar la investigación antes de pedir agua, coherente con el requisito histórico de la misión.

**Estado:** revisión estática únicamente; Astra pendiente para aceptar/rehusar, consumo, capacidad, repetición, storages y entrega a Amanda. Las guías consultadas registran ambas cadenas antes de 8.60.

Referencias: [The White Raven Monastery Quest 8.0](https://tibia-wiki.com/8.0/en/quests/The_White_Raven_Monastery_Quest), [Rest in Hallowed Ground Quest (Update 8.10)](https://tibia.gg/en/wiki/rest-in-hallowed-ground-quest).

### Cranky Lizard Crone: addons de Wayfarer y The Spirit Will Get You

Los handoffs de addon sí son contenido histórico (Update 8.60): Old Cape (`12657` Alkuriuis → `11701` Mateuz) y Sedge Hat (`12656` → `11700`) se consumen una vez para otorgar addons 1 y 2. Los nombres de los IDs Mateuz están confirmados en `items.xml`. Pero la NPC también inicia y concluye **The Spirit Will Get You**, y el handler fuente de Alkuriuis no contiene esa misión: solo implementa los dos addons. Mateuz tampoco tiene el diálogo que pide tres Faded Last Wills ni el cierre/recompensa de misión. El storage `22040` encontrado en `QuestPoints/Quest.lua` pertenece al índice custom de puntos y no prueba que exista lógica de quest. La guía 8.60 confirma la misión, el requisito de Northern Zao/Wrath of the Emperor y su función de habilitar addons.

**Estado:** parcial; no se añadió lógica inventada. Falta encontrar/confirmar en el mapa los tres contenedores de Faded Last Will, establecer un storage canónico del pack y completar el handler antes de integrar. Astra no ejecutado.

Referencias: [The Spirit Will Get You Quest 8.60](https://tibia-wiki.com/8.60/en/quests/The_Spirit_Will_Get_You_Quest), [Wayfarer Outfits Quest 8.60](https://tibia-wiki.com/8.60/en/quests/Wayfarer_Outfits_Quest), [The Spirit Will Get You — guide](https://tibia.fandom.com/wiki/The_Spirit_Will_Get_You_Quest/Spoiler).

### Curos: Days of Doom y An Uneasy Alliance

Ambas cadenas pertenecen al corte 8.60 (An Uneasy Alliance, Update 8.54). El handoff está presente en Mateuz; el Tome of Knowledge de recompensa `10217` coincide por nombre con el item source `11134`, mientras que Alkuriuis usa una rama extra con storage numérico custom `45220`, sustituida en Mateuz por `Storage.Quest.U8_54.AnUneasyAlliance`. El recorrido Days of Doom mantiene etapas consistentes con el Ongulf Mateuz, pero los números son uno menores que el source en todos los pasos cotejados (inicio 16 vs. 17; cierre 19/20 vs. 20/21). No se cambió porque la cadena Mateuz usa su propia tabla de etapas. Además, la búsqueda en el datapack solo halló lecturas/escrituras de Questline y QuestDoor en Curos: no se localizaron escritores para QuestDoor=1 ni AnUneasyAlliance Questline=4, ni el evento que marca la muerte del rebelde o la destrucción del artefacto.

**Estado:** parcial; verificar acciones/storages del mapa Cliente ID y eventos faltantes antes de considerar completos el combate cronometrado, la primera misión de An Uneasy Alliance, el scrying device y el cobro del tomo. Astra no ejecutado.

**Corrección estática de recompensa (2026-12-05).** En el estado `AnUneasyAlliance.Questline == 4`, Curos avanzaba directamente a 5 y llamaba `addItem(10217)` sin comprobar si el Tome of Knowledge cabía; con inventario lleno podía perderse la recompensa y quedar bloqueada la repetición del diálogo. Ahora primero crea y entrega el tomo con `addItemEx`; si falla, elimina el objeto temporal, conserva el stage 4 y permite reintentar tras hacer espacio. La storage solo avanza después de entregar el tomo. El ID 10217 coincide con el nombre del reward de Mateuz y corresponde por nombre al source Alkuriuis 11134. No resuelve los setters de `QuestDoor`/stage 4 ni valida los mecanismos en Astra.

**Diálogo de Days of Doom (2026-12-05).** La guía 8.60 detalla el orden `mission` → `prove` → `test`; Mateuz pedía `mission` y luego saltaba directamente a `test`. Restauré el paso `prove`, su respuesta de transición y el topic separado; `test` ahora solo inicia el examen si el jugador mantiene Questline 16 y está en el topic correcto. La finalización del combate, acceso al ring y avance post-combate siguen sin probarse porque no se halló el evento de mapa que completa el examen. Esto no cierra Days of Doom ni An Uneasy Alliance.

Referencia: [The New Frontier Quest 8.60, Mission 06](https://tibia-wiki.com/8.60/en/quests/The_New_Frontier_Quest).

**Estado actualizado:** parcial; handoff del tomo recuperable está adaptado estáticamente; triggers de mapa, progresión de las dos quests y recorrido Astra siguen pendientes.

Referencias: [The New Frontier Quest 8.60](https://tibia-wiki.com/8.60/en/quests/The_New_Frontier_Quest), [An Uneasy Alliance Quest 8.60](https://tibia-wiki.com/8.60/en/quests/An_Uneasy_Alliance).

**Reconciliación de la variante de diálogo (2026-12-11).** Reabrí la guía archivada 8.60 de Mission 06: especifica literalmente `mission` → `prove` → `test`, y tras la supervivencia de dos minutos requiere volver a hablar con Curos. El script Alkurius disponible en `references/` salta de `mission` a `test`, así que no es autoridad para retirar `prove`; la secuencia actual de Mateuz sí coincide con la guía y sus topics 1/2 restringen correctamente las dos respuestas. El paso de combate y la transición posterior quedan sin validar en Astra. No cambié código en esta revisión.

### Hairycles: The Ape City, Shaman Outfit y entrega WAFQ

Revisión estática del NPC de Mateuz frente a la guía histórica 8.60 y al candidato Alkuriuis. La guía 8.60 confirma las nueve misiones principales de The Ape City; el handler Mateuz conserva la cadena secuencial por Questline y separa los gates de Whisper Moss, Parchment Decyphering, los tres casks, Holy Ape Hair y Snake Destroyer. Se revisaron además la misión de Shaman Outfit tras Questline 18, el requisito de entrega única de cookie de What a Foolish Quest (Questline 31) y el permiso de trade tras completar la amistad. Estas ramas son compatibles con el alcance 8.60; no se encontraron ramas post-8.60 dentro de este handler.

La aceptación de misiones actualiza storages/puertas; los hand-ins de Whisper Moss, cough syrup, parchment, Hydra Egg, Witches' Cap y Holy Ape Hair validan y consumen el item requerido antes de avanzar. Para pérdida del parchment, el diálogo ofrece la vía de reposición solo si el jugador tenía el marcador de obtención. La misión final entrega Snake Destroyer y espera el storage de destrucción para cerrar la quest. La rama de cookie registra la entrega una vez por personaje. Una búsqueda global en `data/` encontró solo los handlers Hairycles y The Blind Prophet para esta cadena: no hay escritor Lua para `ParchmentDecyphering`, `Casks`, `HolyApeHair` ni `SnakeDestroyer`; sí existe el lector del requisito `Questline >= 15` para el transporte del Blind Prophet. El checkout de migración tampoco contiene el OTBM (solo los TSV de item IDs), así que no se pueden confirmar AIDs/UIDs del mapa usado ni portar esos mecanismos a ciegas.

**Estado:** cadena NPC estáticamente revisada contra 8.60; no se considera quest funcionalmente terminada porque faltan los escritores de las cuatro storages anteriores y no está el OTBM fuente para asociar los objetos/posiciones. No se modificó el mapa; Astra no ejecutado.

Referencia histórica: [The Ape City Quest 8.60](https://tibia-wiki.com/8.60/en/quests/The_Ape_City), misiones 4–9 y sus handoffs.

### Dalbrect: acceso y viaje a Isle of the Kings

El handoff de White Raven Monastery queda cotejado estáticamente. El source usa el Family Brooch `2318`, que corresponde por nombre a Mateuz `3205`; el destino de barco y la tarifa de 10 gp son iguales. Mateuz consume una pieza tras dos confirmaciones, registra el acceso en el quest KV por jugador y permite volver a viajar pagando de nuevo. No se ve una repetición gratuita ni un segundo cobro del brooch.

**Estado:** NPC revisado; Astra pendiente para pago, destino, repetición del viaje, compatibilidad de las puertas de la isla con el nuevo quest KV y quest log.

Referencia: [The White Raven Monastery Quest 8.0](https://tibia-wiki.com/8.0/en/quests/The_White_Raven_Monastery_Quest).

### Exclusiones: Denominator y Doctor Gnomedix

**Denominator** solo ejecuta el examen de Cults of Tibia / Mystery of the Ancient Tome, contenido de Update 11.40. **Doctor Gnomedix** solo atiende la revisión de oído de Bigfoot's Burden, añadido en Update 9.60. El inventario del mapa QA registra cero spawns para ambos. Se eliminaron los handlers Mateuz aislados del pack 8.60; no hay una rama NPC clásica que migrar ni se modificó el mapa.

Referencias: [Cults of Tibia (Update 11.40)](https://tibia.gg/en/wiki/cults-of-tibia), [Bigfoot's Burden (Update 9.60)](https://tibia.gg/en/wiki/bigfoots-burden).

### Dukosch: vendedor de tickets de Ore Wagon

La venta de boletos semanales del Ore Wagon se introdujo con el sistema de Kazordoon (Update 8.20), pero la ficha histórica del NPC específico Dukosch lo registra en Update 9.80. El candidato del mapa QA no tiene ningún spawn Dukosch. Se retiró únicamente su handler Mateuz aislado del datapack 8.60; no se elimina el ticket ni los vendedores clásicos que ya lo ofrecen.

Referencia: [Dukosch — history 9.80](https://tibia.gg/en/wiki/dukosch), [Ore Wagon system — update 8.20](https://tibia.gg/en/wiki/update-8-20).

### Capitanes: Fearless y Greyhound

**Captain Fearless:** el handler ya conservaba fares, destinos, descuento Postman y la condición de Searoutes Around Yalahar del source; se eliminaron Krailos, Gray Island e Issavi por ser contenido posterior a 8.60, también de voces y prompts. Se mantuvieron las rutas clásicas y la alternativa de Darashia por barco fantasma.

**Captain Greyhound:** el script Mateuz omitía Port Hope presente en el source. Se restauró el trayecto de 160 gp a `Position(32527,32784,6)` y se agregó Port Hope a los seis prompts de viaje. Las demás rutas/condiciones cotejadas coinciden con el source 8.60.

**Estado:** adaptación estática; Astra pendiente para tarifas cobradas, destinos, descuentos, gate de Yalahar y la variante aleatoria de Darashia. No se validó el transporte en runtime.

Referencias: fuente local Alkuriuis 8.60 `Captain Fearless.lua` y `Captain Greyhound.lua`; [referencia histórica 8.60](https://tibia-wiki.com/8.60/en). La exclusión se contrastó con las implementaciones de Gray Island (9.40), Krailos (10.90) e Issavi (12.0).

### Exclusión de Captain Chelop

Captain Chelop presta el único servicio de su script: viajes para la misión de Roshamuul. La isla de Roshamuul fue introducida en Update 10.30, fuera del corte solicitado, y el mapa QA tiene cero spawns del NPC. Se retiró el handler Mateuz aislado; no se alteraron las rutas clásicas de barco.

Referencia: [archivo oficial de Tibia: Roshamuul y versión 10.30](https://www.tibia.com/news/?id=3777&subtopic=newsarchive).

### Captain Max: Explorer Society, Yalahar y retorno de Calassa

El capitán de Liberty Bay conserva los gates clásicos de Calassa (Explorer Society) y Yalahar (The Way to Yalahar), con tarifas de 200 y 400 gp. Mateuz usa las storages equivalentes. La posición de llegada a Yalahar difiere: source `Position(32816,31272,6)`, Mateuz `Position(32804,31270,6)`. El OTBM configurado para Astra (SHA-256 `FF8A454A8228800C69440ECA08805149844ACC306CE7AA219D5AA13BC36DAD89`) contiene ambas tiles; la primera tiene item 486 (wooden floor) y la segunda 408 (wooden floor). Esto no selecciona la correcta ni prueba transitabilidad.

La misma instancia de `OTMap-spawn.xml` sí incluye `Captain Max Calassa` en `(31915,32710,6)` y `Captain Max` en Liberty Bay `(32298,32895,6)`, corrigiendo la nota previa de que solo aparecía uno. El punto de regreso `(32298,32895,6)` existe, con item 4971 (ventilation grille); validar arrival/path y bindings en Astra.

**Estado:** gate/precios y presencia estática de spawns/tiles confirmados; las dos filas siguen parciales hasta inspección visual de Nexa y recorrido Astra. Ver [`Captain Max`](captain-max-review.md) para evidencias por coordenada.

Referencias: [Captain Max — rutas y requisitos](https://tibia.gg/en/wiki/captain-max), [The Way to Yalahar](https://tibia.gg/en/wiki/in-service-of-yalahar).

### Capitanes: Seagull, Seahorse, Sinbeard y Waverider

Seagull conserva rutas clásicas y el gate de Searoutes Around Yalahar; se retiró Gray Island de la ruta activa y de los seis prompts porque Gray Island se añadió en Update 9.40. Seahorse conserva los destinos clásicos, el avance de Postman Mission 01 al llegar a Venore y su tarifa; se retiraron Krailos (10.90), Gray Island (9.40) y Oramond (10.50), además de sus menciones en los prompts. Sinbeard conserva las rutas y el gate de Yalahar. Su diálogo sí anuncia Travora, que existe desde 8.53, pero no hay una ruta funcional registrada; se clasifica parcial hasta confirmar tarifa/destino históricos, sin retirarla ni inventar coordenadas.

Waverider se cotejó sin cambios: la rama `peg leg` requiere el acceso a Meriana y cobra 50 gp; `passage` cobra 200 gp y lleva a Treasure Island. Las posiciones y el consumo de dinero coinciden semánticamente; `removeMoneyBank` en Mateuz delega al cobro total de inventario y banco, equivalente a `removeMoneyNpc` de la fuente. El retorno y las conversaciones quedan pendientes de Astra.

**Estado:** adaptaciones estáticas de Seagull y Seahorse; Waverider revisado estáticamente; Sinbeard parcial por Travora. No se ejecutó Astra y estos transportes no se marcan como probados. Referencias: [Captain Waverider y su historial (7.8)](https://tibia.gg/en/wiki/captain-waverider), [The Shattered Isles 8.60](https://tibia-wiki.com/8.60/en/quests/The_Shattered_Isles), [Gray Island (Update 9.40)](https://tibia.gg/en/wiki/gray-island), [Krailos (Update 10.90)](https://tibia.gg/en/wiki/krailos), [Oramond (Update 10.50)](https://tibia.gg/en/wiki/oramond), [Travora (Update 8.53)](https://tibia.gg/en/wiki/travora).

### Chartan: Wrath of the Emperor, misiones 01–02

Se cotejaron los tres handoffs del NPC: Zalamon avanza la cadena 2→3 y cierra Mission 01; aceptar el trabajo del complejo avanza a 4 / Mission 02:1; reportar el teleporter reparado cierra en Questline 6 / Mission 02:3. Los estados y palabras coinciden con la fuente Alkuriuis. Mateuz añade `TeleportAccess.Rebel=1` en el reporte final para la condición del teleport del pack; se conserva porque completa el handoff con el script de teletransporte y no sustituye NPCs ni sistemas de Alkuriuis. No entrega/repite una llave desde este NPC en la fuente revisada. **Estado:** adaptación revisada estáticamente; queda pendiente comprobar el teleport y quest log en Astra.

Referencia: [Wrath of the Emperor Quest 8.60](https://tibia-wiki.com/8.60/en/quests/Wrath_of_the_Emperor_Quest).

### Chemar: gate de Farmine / The New Frontier

El viaje a Farmine cuesta 60 gp con el descuento de Postman; el source permite el trayecto cuando `Mission10` vale 1 y Mateuz lo restringe hasta el valor 2. La revisión de `Ongulf`/`Chrak` confirma la secuencia destino: Chrak establece 1 tras Mortal Combat y Ongulf termina Mission 10 en 2, así que el gate Mateuz corresponde al cierre de la cadena. Se conserva el alias `zao` hacia Farmine. Se retiraron las rutas de Issavi (12.20) y Marapur (12.90) y sus menciones en `fly`; los destinos clásicos, tarifa, keyword `hills` y descuento permanecen. El NPC no cobra otro objeto ni escribe storage al viajar.

**Estado:** adaptación estática; aún falta comprobar con personajes antes y después de Mission 10, el cobro y destino en Astra. Referencias: [The New Frontier Quest 8.60, Mission 10](https://tibia-wiki.com/8.60/en/quests/The_New_Frontier_Quest), [Chemar](https://www.tibiawiki.com.br/wiki/Chemar), [Issavi (Update 12.20)](https://tibia.gg/en/wiki/issavi), [Marapur (Update 12.90)](https://tibia.gg/en/wiki/marapur).

### Chester Kahs: Secret Service, rama TBI

La rama de Thais cubre TBI Missions 1–7, dentro de 8.60. Revisé los turn-ins y las recompensas principales contra el catálogo Mateuz: Life Crystal/Life Ring, Suspicious Signet Ring, Amazon Disguise Kit, Technomancer Beard y Mysterious Package tienen equivalentes por nombre. Corregí dos IDs que no correspondían: Mission 2 pedía el ID Mateuz `5956` (Lottery Ticket) en vez de parchment `2814`; Mission 3 pedía `5952` (Poem Scroll) en vez de scroll `2815`. El reporte de Mission 4 consume Intelligence Reports `348`. No se afirma que los objetos existan en el mapa todavía: el OTBM/acciones de esas zonas y el recorrido normal quedan por validar.

**Estado:** adaptación estática corregida; falta probar diálogo, cada entrega, repeticiones, mapa y quest log en Astra. Referencia: [Secret Service Quest 8.60](https://tibia-wiki.com/8.60/en/quests/Secret_Service_Quest).

### Chondur: Shaman Outfit, The Shattered Isles y Blessed Stake

Cerré la revisión estática de las ramas de misión de Chondur con el script Alkuriuis, el handler Mateuz, los IDs de `data/items/items.xml` y las guías históricas.

- **Shaman Outfit:** el addon requiere el atuendo base y progresa por las dos tareas originales: 1 Mandrake + 5 Voodoo Dolls para el staff; luego 5 Tribal Masks + 5 Banana Staves para la máscara. Eliminé el gate personalizado de The Counterspell, Djinn in Love y reputación de Sabrehaven, y limité el inicio y los dos turn-ins a sus etapas activas para impedir reclamar por saltarse la tarea. Se retiró `Way of the Shaman`, ya que el logro se incorporó en 8.62; los dos addons permanecen dentro de 8.60.
- **The Shattered Isles:** Chondur inicia la etapa de reputación 10→11 y luego acepta **una** Pirate Voodoo Doll por confirmación, cinco veces; un storage dedicado cuenta las entregas y solo la quinta cierra la maldición y avanza reputación 11→12. Así el contador no adelanta la reputación compartida que Duncan y Raymond usan para abrir misiones posteriores. Esta secuencia coincide con la guía 8.60, que describe cinco misiones breves de una muñeca cada una. También se conserva la secuencia del Counterspell: Spellbook, confirmación, Dead Chicken, Dead Rat y Dead Sheep. Los IDs Mateuz 4330, 3994 y 4095 corresponden a Dead Chicken, Dead Rat y Dead Sheep.
- **Blessed Stake:** separé la segunda mención de `stake` del cobro: ahora pregunta si desea recibir la oración; `yes` valida la etapa, Wooden Stake y enfriamiento. El Blessed Wooden Stake se entrega antes de consumir el Wooden Stake y de iniciar los siete días, por lo que una falta de capacidad permite reintentar sin perder el material. El logro `Blessed!` se conserva en la etapa original 8.60.

**Estado:** revisión estática cerrada, sin prueba Astra. Pendiente comprobar diálogo en juego, cinco entregas y contador tras relog, requisitos/consumos, estados persistentes, addon de ambos sexos, premio con capacidad llena, repetición y cooldown; además, los portales/acciones del mapa de The Shattered Isles requieren validación por separado.

Referencias: [Chondur Alkuriuis](https://github.com/Javiieer/RealMap-Global-860-darktibia/blob/main/data/npc/scripts/Chondur.lua), [Shaman Outfits Quest 8.60](https://tibia-wiki.com/8.60/en/quests/Shaman_Outfits_Quest), [Shaman Outfit 8.60](https://tibia-wiki.com/8.60/es/Outfits/Shaman), [The Shattered Isles 8.60](https://tibia-wiki.com/8.60/en/quests/The_Shattered_Isles_Quest), [The Blessed Stake](https://tibia-wiki.com/8.0/en/quests/The_Blessed_Stake_Quest), [Way of the Shaman: añadido en 8.62](https://tibia-wiki.com/15.00/en/Achievements/Way_of_the_Shaman).

### Banshee Queen: Wizard Outfit addon 1

El candidato Alkuriuis `Banshee Queen.lua` no tiene spawn en el mapa QA y duplica una parte de la NPC oficial con otro nombre. Mateuz ya tiene el handler `The Queen Of The Banshees` para el addon 1: exige que WizardOutfits llegue al estado 5/6 desde Lugri, consume 50 Holy Orchids (`5922`), aplica ambos sexos del addon y cierra el estado en 7. Eso corresponde al orden histórico de Wizard Outfits Quest; no añadí otro NPC ni copié la rama duplicada. Sigue pendiente confirmar spawn/mapa y recompensa en Astra.

Referencia: [Wizard Outfits Quest 8.60](https://tibia-wiki.com/8.60/en/quests/Wizard_Outfits_Quest).

### Exclusión de Commander Stone

Commander Stone solo maneja tareas de Bigfoot's Burden, contenido introducido en 9.60. No tiene spawn en el mapa QA. Se eliminó el handler aislado `npc/crystalserver/quests/commander_stone.lua`; no se tocaron otros sistemas ni el mapa.

Referencia: [Bigfoot's Burden (Update 9.60)](https://tibia.gg/en/wiki/bigfoots-burden).

### Cipfried: diálogo y curación de Rookgaard

El cotejo de ambos handlers muestra guía/tutorial, pistas de Rookgaard, bendiciones generales y curación; no hay turn-in, item de quest, storage ni recompensa de misión. La keyword `quest`/`mission` deriva al jugador hacia los ciudadanos y sus quests en ambos códigos. No requiere migrar una misión. **Estado:** revisión estática; solo falta probar carga del NPC y curación en Astra.

### Cornelia: Warrior Outfits Quest, addon 1

La secuencia coincide estáticamente: al llegar a `WarriorShoulderAddon=5`, Cornelia inicia la espera y avanza a 6; fija 3600 segundos para personajes femeninos y 7200 para masculinos; antes del plazo informa que aún no está listo, y al vencer concede el addon 1 a ambos outfits Warrior y pasa el estado a 7. Los storages del source se tradujeron a `Storage.Quest.U7_8.WarriorOutfits`. **Estado:** revisado estáticamente; falta probar el temporizador por sexo, la entrega y la repetición en Astra.

Referencia: [Warrior Outfits Quest 8.60](https://tibia-wiki.com/8.60/en/quests/Warrior_Outfits_Quest).

## 2026-12-05: Duncan, Eclesius y candidatos de servicio

| NPC fuente | Contraparte Mateuz | Dictamen estático | Pendiente |
|---|---|---|---|
| Duncan | `npc/crystalserver/shops/mixed/duncan.lua` | El addon Pirate consume 100 eye patches (6098), 100 peg legs (6126) y 100 hooks (6097) en etapas. Mateuz conserva el atlas (6108) de Shattered Isles y el huevo de tortuga de Nargor (6125), handoffs que no aparecen en el script Alkuriuis recortado pero sí en 8.60. Corregí el gate del huevo para aceptar Ray's Mission 2 o reputación Friendly (estado 12); antes solo aceptaba la primera condición. El turn-in consume un huevo, registra estado 2 y reputación 14; el logro depende del avance de Ice Islands. | Probar en Astra ambos caminos de inicio, consumo único, persistencia, reputación, logro y mapa/puerta/nido de Nargor. |
| Eclesius | `npc/crystalserver/services/eclesius.lua` | Parcial. The Scatterbrained Sorcerer está en 8.60 desde 8.50: incluye cinco tareas diarias y seis misiones. Mateuz ahora separa la aceptación del asistente (100 XP, storage 45215=0) de Mission 1; Irmana y el turno del Dark Hat están enlazados estáticamente. | Portar cinco tareas y Missions 2-6 desde la guía 8.60, enlazar acciones del mapa/cooldowns y verificar la cadena en Astra. |
| Irmana | `npc/crystalserver/shops/mixed/irmana.lua` | Parcial junto con Eclesius. La guía 8.60 pide Dark Hat hecho con Minotaur Leather ×1 y Bat Wing ×2; Mateuz no implementa ese handoff. El item Mateuz es 9127. El source usa ID 10046, así que no se copia. | Portar con storage dedicado y probar Eclesius→Irmana→Eclesius en Astra. |
| Ebenizer | `npc/crystalserver/services/ebenizer.lua` | Servicio bancario. El candidato fuente implementa depósito/retiro/transferencia y banca de gremio; no contiene storage de quest, handoff ni premio de misión. | No aplica a migración de quests. Servicio bancario en auditoría separada. |
| Edala | `npc/crystalserver/quests/edala.lua` | Se retiró la entrega de Diapason y el estado diario de tocar Lyre: la ficha histórica marca el objeto no disponible en 8.60 y disponible desde 9.10. Se conserva el NPC para bendición y curación. | Confirmar carga del NPC/servicios en Astra. Mantener fuera del corte 8.60 la cadena Diapason. |
| Lothar | `npc/crystalserver/shops/buy/lothar.lua` | Se retiró la pista sobre Diapason, ligada al sistema posterior a 8.60. El mapa QA escaneado no tiene spawn de Lothar. | No contar como quest ni confirmar spawn; reconsiderar solo si el mapa base agrega el NPC. |

Fuentes históricas: [The Scatterbrained Sorcerer Quest 8.60](https://tibia-wiki.com/8.60/en/quests/The_Scatterbrained_Sorcerer_Quest), [The Shattered Isles Quest 8.60](https://tibia-wiki.com/8.60/en/quests/The_Shattered_Isles_Quest), [Diapason 8.60](https://tibia-wiki.com/8.60/en/Items/Diapason). Shattered Isles permite empezar el encargo del huevo junto con Ray's Mission 2 o tras alcanzar Friendly; el huevo no da recompensa directa. Este lote no se ejecutó en Astra.

### 2026-12-05: lote NPC E (revisión estática)

| NPC fuente | Contraparte Mateuz | Dictamen | Siguiente verificación |
|---|---|---|---|
| Edgar-Ellen | `quests/edgar-ellen.lua` | Lore y poesía, sin storage ni mecánica de misión. Sin spawn en el mapa QA. No hay quest que portar. | Si se añade al mapa, verificar carga y diálogo en Astra. |
| Eighty | `services/eighty.lua` | Banca, no quest. Sin spawn en el mapa QA. Se excluye de la migración de misiones. | Auditoría separada del servicio bancario si el mapa lo usa. |
| Elane | `shops/mixed/elane.lua` | Revisadas estáticamente Hunter Outfit addon 1 y Sniper Gloves: insumos, consumos, storage y premio compatibles con la guía 8.60; spawn en (32343,32236,7). | Probar cada entrega, premium/free trade y repetición en Astra. |
| Eleonore | `quests/eleonore.lua` | Revisados anillo, recompensa, errand con Charlotta y contraseña peg leg; spawn en (32331,32763,5). | Probar el camino con anillo y el camino donde lo recuperó el pretendiente; revisar pago y estados en Astra. |
| Elgar | `services/elgar.lua` | Banca y cambio de monedas, sin misión. Spawn (32070,32335,7). | Servicio fuera de este lote de quests. |
| Elliott | `quests/elliott.lua` | Handler del sistema Oramond/Dark Trails U10_50, posterior a 8.60; sin spawn. No se migra. Archivo Mateuz aislado queda señalado para limpieza global. | Confirmar que el mapa final siga sin spawn antes de retirar archivos fuera de alcance. |
| Elyen Ravenlock | `quests/elyen_ravenlock.lua` | Gravedigger of Drefia U10_10, posterior a 8.60; sin spawn. No se migra. Archivo Mateuz aislado queda señalado para limpieza global. | Confirmar que el mapa final siga sin spawn antes de retirar archivos fuera de alcance. |
| Emma | `shops/buy/emma.lua` | CGB Secret Service Missions 01–07 revisadas estáticamente; objetos se cotejaron por nombre en `items.xml`; spawn (32384,31781,6). | Astra debe probar cada reporte, consumo, crate de rust bugs y misión final. |
| Emperor Kruzak | `quests/emperor_kruzak.lua` | Se eliminó Golden Outfit, de Update 12.15; se conserva promoción, sin quest clásica NPC. Spawn (32624,31923,3). | Verificar saludo/promoción en Astra. |
| King Tibianus | `quests/king_tibianus.lua` | Se eliminó Golden Outfit y callback de saludo inexistente. Se conserva la rama 8.54 de New Frontier Mission 05 con recuperación mediante Flask of Crown Polisher (10009), además de respuesta para estado completado. Spawn (32311,32172,6). | Probar ruta flatter, fallo, flask consumido una vez, persistencia y estado ya completado en Astra. |
| Queen Eloise | `quests/queen_eloise.lua` | Se eliminó el callback de saludo inexistente; se mantienen saludo por keyword, promoción, Postman uniforms y diálogo clásico. Golden Outfit ya se había retirado. Spawn (32314,31754,7). | Astra: saludo, uniforme Postman y promoción. |

La clasificación usa el mapa QA auditado en `npc-migration-status.csv`; no se cambiaron mapa, servidor en ejecución ni instancia de producción. No hubo ejecución Astra en este lote. Referencias: [Hunter Outfits 8.60](https://tibia-wiki.com/8.60/en/quests/Hunter_Outfits_Quest), [The Shattered Isles 8.60](https://tibia-wiki.com/8.60/en/quests/The_Shattered_Isles_Quest), [Secret Service 8.60](https://tibia-wiki.com/8.60/en/quests/Secret_Service_Quest), [The New Frontier 8.60](https://tibia-wiki.com/8.60/en/quests/The_New_Frontier_Quest), [Golden Outfit history](https://tibia.gg/en/wiki/golden-outfits-quest).

### 2026-12-05: lote F–G (revisión estática y corte 8.60)

| NPC fuente | Resultado de cotejo | Estado / siguiente paso |
|---|---|---|
| Emperor Rehal | Hidden City of Beregar: Justice for All consume el anillo correcto (12661 source → 8777 Mateuz por nombre) y Royal Rescue entrega Dwarven Legs al cerrar el rescate. | Estático; recorrido de Beregar pendiente Astra. |
| Erayo | Se corrigieron keywords a `blue cloth`, `green cloth`, `red cloth`, `brown cloth`, `yellow cloth`, `white cloth`, `spools of yarn`/`yarn`; el NPC ya no exige `Shipwrecked==2`, gate ajeno al addon y ausente de la guía 8.60. Se conservan cantidades, consumos, orden y addon. | Código corregido estáticamente; sin recorrido Astra. |
| Eruaran | Dream Warden de Roshamuul (10.30), sin spawn en el mapa QA. | Fuera del corte; sin portación. |
| Esrik | Gates de tienda para 3/9 tomos coinciden; el stock Mateuz contiene equipo de ejercicio/armas de Monje posteriores y omite al menos la línea clásica Spear del source. | Parcial: reconciliar inventario 8.60; tres spawns. |
| Eva, Ferks, Finarfin | Banca/servicios, sin misión, recompensa ni transición de quest. | No aplica a migración de quests. |
| Ezebeth | Dark Trails/Glooth Engineer de Oramond 10.50; cero spawns. | Fuera del corte. |
| Fenech | First Mage Weapon entrega una sola arma según vocación y guarda bloqueo de repetición. | Estático; Astra pendiente. |
| Flora | Evento Glooth Fairy de Rathleton, posterior a 8.60; cero spawns. | Fuera del corte. |
| Frafnar | Sweet as Chocolate Cake: inicio, confirmación con Bolfona y flag de acceso a mina occidental. | Estático; crafting, cake/baúl y ruta pendientes Astra/mapa. |
| Freezhild | AVIN 06 consume Weapons Crate (7707 fuente → 405 Mateuz por nombre) y avanza estado 1→2. | Estático; Astra pendiente. |
| Frosty | Intercambio de monturas Percht; cero spawns, fuera del alcance 8.60. | Fuera del corte. |
| Gamel | AVIN 01: Secret Letter (12666 fuente → 402 Mateuz), ambush y reporte con consumo, estado 1→2→3. | Estático; Astra pendiente. |
| Gamon | The Blessed Stake: gate de quest, 5000 gp y wooden stake 5941. | Estático; Astra pendiente. |
| Gate Guardian | Wrath of the Emperor Mission 05: gate, confirmación y teleport al destino codificado (33114,31197,7). | Estático; destino/questlog Astra pendiente. |
| Gelidrazah's Thirst | NPC de The First Dragon, Update 11.03; cero spawns. | Fuera del corte. |
| Gerimor | Feyrist/Cults of Tibia, Update 11.40; cero spawns. | Fuera del corte. |
| Gewen | Historial del NPC: Update 9.80. QA map conserva un spawn; su ticket semanal no se migra al corte 8.60. | Revisión de mapa pendiente; no se tocó OTBM ni producción. |
| Ghost Of A Priest | Tres pisos, cada handoff cuesta 5000 gp y entrega una pieza. IDs Mateuz 11368–11370 verificados como Sceptre Parts por nombre; no copiar IDs source. | Estático; pisos, pagos, estado/repetición y questlog Astra pendientes. |

Referencias: [Assassin Outfits 8.60](https://tibia-wiki.com/8.60/en/quests/Assassin_Outfits_Quest), [Hidden City of Beregar 8.60](https://tibia-wiki.com/8.60/en/quests/The_Hidden_City_of_Beregar_Quest), [Secret Service 8.60](https://tibia-wiki.com/8.60/en/quests/Secret_Service_Quest), [The New Frontier 8.60](https://tibia-wiki.com/8.60/en/quests/The_New_Frontier_Quest), [The Blessed Stake](https://tibia-wiki.com/8.60/en/quests/The_Blessed_Stake_Quest), [Gewen (historial 9.80)](https://tibia.gg/en/wiki/gewen), [Eruaran (10.30)](https://tibia.gg/en/wiki/eruaran), [Gelidrazah's Thirst (11.03)](https://tibia.gg/en/wiki/gelidrazahs-thirst), [Gerimor (11.40)](https://tibia.gg/en/wiki/gerimor).

No se ejecutó Astra en este lote. No se modificó mapa ni producción.


### 2026-12-05: lote G–H y candidatos Gnome (revisión estática)

| NPC fuente | Resultado de cotejo | Estado / siguiente paso |
|---|---|---|
| Gnomes (17 scripts candidatos) | Bigfoot’s Burden y los NPC de Gnomegate pertenecen a Update 9.60; estos candidatos no tienen spawn en el mapa QA. | Fuera de alcance 8.60; no se borraron handlers ni se tocó mapa. Reconfirmar ausencias antes de cualquier limpieza del registro/mapa. |
| Gregor | Se quitó un gate Mateuz que exigía The Ape City Questline > 15 antes de hablar de Knight addon 2. La guía 8.60 Knight Outfits no establece esa dependencia; se conserva el flujo por tareas del casco. | Corregido estáticamente; probar cadena y persistencia del addon en Astra. |
| Grizzly Adams | El sistema Killing in the Name depende de múltiples NPCs, registros de tareas, contadores de criaturas y cooldown/repetición. | Parcial; requiere reconciliar la lista completa y sus handlers relacionados antes de cerrar. |
| Grof the Guard | Inquisition Mission 01 entrevista y avance de GrofGuard/Mission01 comparados con fuente. | Estático; probar junto con Henricus y los guards de la misión en Astra. |
| Grombur | The Good Guard y Justice for All; fuente consume bunch of troll hair 9689; destino consume el ítem del catálogo Mateuz 8774. | Estático; confirmar objeto, consumo único y handoff a Beregar en Astra. |
| Gurbasch | The New Frontier Mission 05 stages y frases de paso cotejados. | Estático; probar secuencia y reporte en Astra. |
| Habdel | El target exige sexo masculino y Explorer Society The Orc Powder >= 35 para su diálogo Oriental addon. | Parcial; no se cambia sin cotejo exacto para ambos sexos con fuente histórica/guía 8.60. |
| Hairycles | El handler grande combina The Ape City con otras ramas de diálogo; necesita separar etapas originales de contenido adicional y revisar todos los storages. | Parcial; no declarar migrado hasta revisar cada rama 8.60 y posterior. |
| Hanna | Citizen Outfit hat addon: etapas, hat/feathers/fine cloth, consumos y addons comparados con fuente. | Estático; probar items, premio único y repetición en Astra. |
| Harlow | Blood Brothers/Vengoth access handler y gate VengothAccess cotejados con la contraparte fuente. | Estático; probar requisito, acceso y regreso en Astra. |
| Haroun | Trades de Marid Djinn y gate de facción cotejados; item IDs se conservan del catálogo destino. | Estático como servicio asociado; probar pares, cantidades, fallos y repetición en Astra. |
| Henricus | Secuencia de Inquisition comparada; source item 7494 y Mateuz item 133 se llaman ambos “special flask” en sus catálogos. | Estático, ID destino sin sustitución numérica; probar recompensa y questlog en Astra. |
| Humgolf | The New Frontier Mission 05: bribe item 10026, flags de keyword y transición comparados. | Estático; probar pago, dos ramas y entrega final en Astra. |

Fuentes históricas: [Knight Outfits 8.60](https://tibia-wiki.com/8.60/en/quests/Knight_Outfits_Quest), [The Ape City 8.50](https://tibia-wiki.com/8.50/en/quests/The_Ape_City), [The Inquisition 8.60](https://tibia-wiki.com/8.60/en/quests/The_Inquisition_Quest), [Beregar 8.60](https://tibia-wiki.com/8.60/en/quests/The_Hidden_City_of_Beregar_Quest), [The New Frontier 8.60](https://tibia-wiki.com/8.60/en/quests/The_New_Frontier_Quest), [Bigfoot’s Burden (Update 9.60)](https://tibia-wiki.com/live/en/quests/Bigfoots_Burden_Quest).

Recuento recalculado directamente desde las 393 filas: 197 estáticas, 24 parciales, 50 sin alcance 8.60/no quest, 119 pendientes, 2 integrales pendientes y 1 sin registro XML. No hubo ejecución Astra ni cambio de mapa en este lote.


### 2026-12-05: lote I–J (revisión estática)

| NPC | Hallazgo | Estado |
|---|---|---|
| Grof, The Guard | Inquisition Mission 01; misma secuencia del handoff GrofGuard y avance Mission01 que el counterpart. | Estático; Astra pendiente con Henricus y guards. |
| Ishina | Oriental Outfit addon 1: rama femenina, comienza la misión y entrega Jewelled Belt al devolver Coral Comb. | Estático; confirmar gate/consumo en Astra. |
| Ivalisse | Rama Forgotten Knowledge, posterior a 8.60, sin spawn en el mapa QA. | Fuera de alcance; no se cambió mapa/registro. |
| Iwar | Rama Cults of Tibia, posterior a 8.60; no aparece en el mapa QA. | Fuera de alcance. |
| Iyad | The New Frontier Mission 10, handoff de diálogo y storage. | Estático; Astra pendiente. |
| Izsh | Wrath of the Emperor: reporte de misión y transición al magistrado. | Estático; Astra pendiente. |
| Jacob | Oramond/abandoned sewer access posterior a 8.60; sin spawn QA. | Fuera de alcance. |
| Jamesfrancis | Cults of Tibia Minotaur tasks, posterior a 8.60; sin spawn QA. | Fuera de alcance. |
| Jean Pierre | Hot Cuisine mezcla numerosas recetas y consumibles; no se cerró aún el cotejo completo de ingredientes, cantidades y set histórico exacto. | Parcial; revisar plato por plato. |
| Jefrey, Jessica | NPCs de banco/transferencias, sin transición de quest ni recompensa de misión. | No aplica a migración de quests. |
| Jerom | Handoff de Family Necklace a Elvenhair Rope con storage; counterparts cotejados. | Estático; probar consumo/repetición Astra. |
| Jondrin | Handoff de medición de Oramond (storage 10050), posterior a 8.60; sin spawn QA. | Fuera de alcance. |
| Jorge | Saludo/servicio sin estado de quest en la fuente. | No aplica. |
| Julius | Blood Brothers: storage, misión y acceso a Vengoth cotejados con fuente. | Estático; Astra pendiente. |

Referencias: [Oriental Outfits 8.60](https://tibia-wiki.com/8.60/en/quests/Oriental_Outfits_Quest), [The New Frontier 8.60](https://tibia-wiki.com/8.60/en/quests/The_New_Frontier_Quest), [Wrath of the Emperor 8.60](https://tibia-wiki.com/8.60/en/quests/Wrath_of_the_Emperor_Quest), [Hot Cuisine 8.60](https://tibia-wiki.com/8.60/en/quests/Hot_Cuisine_Quest), [Bigfoot’s Burden 9.60](https://tibia-wiki.com/live/en/quests/Bigfoots_Burden_Quest).

El triage sigue siendo estático: no hubo recorrido Astra ni cambios de mapa. Los cinco handlers fuera de 8.60 se mantienen aislados y sin spawn confirmado; no se borraron automáticamente.


### 2026-12-05: lote K–L (revisión estática)

| NPC | Resultado | Estado |
|---|---|---|
| Karith | Searoutes: contador de cinco ciudades únicas y ocho rutas clásicas cotejados; no aparece Travora en el target. | Estático; verificar ofertas, contador, tarifas y viajes en Astra. |
| Karl | AVIN Mission 03: barril de cerveza se mapea de source 7706 a Mateuz 404; ambos catálogo dicen barrel of beer. | Estático; probar entrega/consumo y retorno. |
| Kawill | Solo otorga Spark of the Phoenix blessing flag; no contiene misión u objetivo de quest. | No aplica a migración de misiones; conservar como servicio clásico. |
| Kazzan | To Appease the Mighty está en alcance (Update 8.1), pero comparte handler con What a Foolish Quest. | Parcial; reconciliar ambos árboles completos y gates de facción. |
| Klom Stonecutter | Handler de Dangerous Depths/Subterranean, posterior a 8.60; sin spawn QA. | Fuera de alcance; no borrar script/mapa automáticamente. |
| Kulag, The Guard | Inquisition Mission 01 y avance guard/storage cotejados. | Estático; probar secuencia completa en Astra. |
| Lazaran | Unnatural Selection (8.54) y New Frontier están mezcladas con tareas repetibles de color, mushroom y hunt de fecha aún no aislada. Corregí la entrega del Skull of a Caveman y el canje final del Tribal Crest para no perder progreso/requisitos por falta de capacidad. | Adaptación estática parcial; faltan resolver las tareas repetibles y probar los handoffs en Astra. |
| Leeland | New Frontier Mission 05, frase de negociación y resultado persistentemente almacenado cotejados. | Estático; probar aciertos/errores y retry. |
| Legola | Hunter Outfit addon 2: consume Sniper Gloves y habilita addons; guía 8.60 confirma entrega a Legola o Elane. | Estático; Astra pendiente. |
| Rabaz | An Interest in Botany: misión, acceso al almanaque, muestras y recompensa cotejados; item objetivo 11699 en Mateuz. | Estático; falta probar acciones del mapa y recuperación/recompensa. |
| Rachel | First Mage Weapon: elige recompensa por vocación y marca concesión única. | Estático; probar cuatro vocaciones/capacidad en Astra. |
| Rehon | Royal Rescue: entrega de Royal Seal, consumo y transición cotejados con fuente. | Estático; probar el objeto y estado en Astra. |

Referencias históricas: [Searoutes / In Service of Yalahar 8.60](https://tibia-wiki.com/8.60/en/quests/In_Service_of_Yalahar_Quest), [Secret Service 8.60](https://tibia-wiki.com/8.60/en/quests/Secret_Service_Quest), [To Appease the Mighty 8.60](https://tibia-wiki.com/8.60/en/quests/To_Appease_the_Mighty_Quest), [Unnatural Selection 8.60](https://tibia-wiki.com/8.60/en/quests/Unnatural_Selection_Quest), [Hunter Outfits 8.60](https://tibia-wiki.com/8.60/en/quests/Hunter_Outfits_Quest), [An Interest in Botany 8.60](https://tibia-wiki.com/8.60/en/quests/An_Interest_In_Botany_Quest).

Recuento de las 393 filas tras este lote: 211 estáticas, 27 parciales, 60 sin alcance 8.60/no quest, 92 pendientes, 2 integrales pendientes y 1 sin registro XML. Revisión estática únicamente; Astra no ejecutado, mapa sin modificar.


### 2026-12-05: lote P–S (revisión estática)

| NPC | Resultado | Estado |
|---|---|---|
| Pukosch | Vendedor de boleto del sistema de vagones, introducido en 9.8; no spawn en el mapa QA. | Fuera de alcance 8.60; no se borró registro automáticamente. |
| Pydar | Respuesta genérica “ask around”; no implementa objetivo, requisito, storage ni recompensa. | No aplica a migración de misiones. |
| Roswitha | Handler Dark Trails/Oramond posterior a 8.60; no spawn QA. | Fuera de alcance. |
| Rottin Wood | Rottin Wood and the Married Men figura como Update 8.70; no spawn QA. | Fuera de alcance 8.60. |
| Sam | Knight addon 2 confirmado como rama clásica, pero NPC comparte handler con What a Foolish Quest, backpack y trades. | Parcial hasta reconciliar cada rama del handler compartido. |
| Santa Claus | Intercambio estacional aleatorio; queda abierto hasta verificar el pool y la regla de una vez por evento en la versión histórica. | Pendiente, no clasificar como migrado. |
| Sandomo | Handler de reconstrucción de puente/recompensa Roshamuul, NPC implementado en 10.30; no spawn QA. | Fuera de alcance 8.60. |
| Servant Sentry | Their Master’s Voice es world change introducido en 9.10; no spawn QA. | Fuera de alcance. |
| Seymour | Present box se consume y da Legion Helmet 2480, sin storage de uso único; el intercambio se puede repetir con otra caja. | Estático; falta confirmar con Astra. |
| Shauna | Handoff de Efreet Mission 01 storage 2→3 cotejado con fuente. | Estático; falta confirmar con Astra junto al recorrido de Djinn War. |

Referencias históricas: [Rottin Wood and the Married Men (8.70)](https://tibia.gg/en/wiki/rottin-wood-and-the-married-men), [Pukosch (9.8)](https://tibiawiki.com.br/wiki/Pukosch), [Their Master’s Voice (9.10)](https://tibia.gg/en/wiki/their-masters-voice-world-change), [Sandomo (10.30)](https://tibia.gg/en/wiki/sandomo), [Knight Outfits 8.60](https://tibia-wiki.com/8.60/en/quests/Knight_Outfits_Quest).

Sin ejecución Astra ni cambios de mapa. Conteo desde las 393 filas: 213 estáticas, 28 parciales, 66 fuera de alcance/no quest, 83 pendientes, 2 integrales pendientes y 1 sin XML.


### 2026-12-05: lote T–U (revisión estática)

| NPC | Resultado | Estado |
|---|---|---|
| Tamerin | In Service of Yalahar: recuperación de misión y almacenamiento de stages comparados; quedan ítems/rutas. | Estático parcial por handler; Astra pendiente. |
| Tamoril | La rama First Dragon pertenece a Update 11.02/11.03; Tamoril como NPC de Yalahar se añadió en 8.40 y conserva funciones de entrenador/recolector. | Retirar solo la rama posterior; conservar NPC y spawn clásico. |
| Tereban | A Father’s Burden (8.60), ocho handoffs de componentes y reporte final. | Parcial: revisar cada ID, cantidad, XP, Old Cape y oro contra fuente. |
| Telas | New Frontier Mission 05: gate y storage BribeTelas revisados. | Parcial hasta cotejar keywords y resultado de toda la negociación. |
| Tehlim | Beregar Royal Rescue, transición a stage 4 revisada. | Parcial hasta confirmar ID/consumo de item y cierre con Rehon. |
| The Beggar King | Rama de Dark Trails/Oramond posterior a 8.60; sin spawn QA. | Fuera de alcance; no se tocó mapa. |
| The First Dragon | Quest NPC añadida en 11.02/11.03; sin spawn QA. | Fuera de alcance. |
| The Orc King | Handler mezcla Djinn War Mission 03 con What a Foolish Quest. | Parcial; revisar exclusividad de facción, recompensa y ramas compartidas. |
| The Queen of the Banshees | Un NPC comparte Queen of the Banshees, Explorer Society y Wizard Outfit. | Parcial; auditar gates, regalos y ramas modernas además del trabajo previo de sellos. |
| Tim / Walter, The Guard | Handoffs individuales Inquisition Mission 01, flags de guardia y contador comparados. | Estático; probar entrevistas/conteo conjuntos en Astra. |
| Timothy | Inicio de la cadena Way to Yalahar con transición Questline 1→2 y entrega de objeto. | Estático; confirmar item y acceso en Astra. |
| Uncle | AVIN Secret Service (misiones 01–07) y trades relacionados. | Parcial por cadena multi-misión; revisar cada consumo, bribe y stage. |
| Ubaid / Umar | Facciones Efreet/Marid y tratado To Appease the Mighty comparten handlers. | Parcial hasta verificar puertas mutuamente excluyentes, saludos, tratado y premio. |
| Uzon | Postman Mission 01 report y varios viajes. | Parcial; validar stage, destino/costo y gates por separado. |

Referencias: [A Father’s Burden 8.60](https://tibia-wiki.com/8.60/en/quests/A_Fathers_Burden_Quest), [New Frontier 8.60](https://tibia-wiki.com/8.60/en/quests/The_New_Frontier_Quest), [Inquisition 8.60](https://tibia-wiki.com/8.60/en/quests/The_Inquisition_Quest), [Queen of the Banshees 8.60](https://tibia-wiki.com/8.60/en/quests/The_Queen_of_the_Banshees_Quest), [First Dragon update 11.03](https://tibia.gg/en/wiki/update-11-03-4246).

No se ejecutó Astra ni se modificó mapa. La rama posterior de Tamoril quedó marcada para extracción; el spawn corresponde al NPC clásico y no es una presencia posterior.

Conteo desde las 393 filas: 217 estáticas, 37 parciales, 69 sin alcance 8.60/no quest, 67 pendientes, 2 integrales pendientes y 1 sin XML.


### Tamoril follow-up: retirar solo First Dragon y conservar el NPC clásico

La revisión anterior había clasificado el NPC completo por su diálogo de The First Dragon. La guía de Tamoril confirma que es un sorcerer trainer y collector agregado en 8.40; la quest First Dragon se agregó en Update 11.02. Removí del handler Mateuz únicamente el gate estacional enero 14–febrero 12, los topics First Dragon y sus escrituras `Storage.Quest.U11_02.TheFirstDragon.*`. Conservé el registro de Tamoril, el saludo, las keywords de hechizos y la tienda; no alteré el mapa ni la posición (32912,31018,5).

**Estado:** rama 11.02 retirada estáticamente; se conserva el NPC clásico. En la revisión de catálogo, el destino Mateuz tenía 63 ofertas de hechizos. Ajusté la lista al catálogo de 44 hechizos que aparece en la ficha snapshot 8.60, retirando las 19 entradas que no figuran ahí, y quité White Gem para dejar los seis artículos de compra del snapshot. También alineé los listados por categoría y nivel con las ofertas conservadas. No se ejecutó Astra: confirmar keywords, aprendizaje, vocation/premium/level gates, precios, tienda y ausencia de First Dragon en runtime.

Referencias: [Tamoril 8.60](https://tibia-wiki.com/8.60/en/Npcs/Tamoril) (NPC añadido en 8.40, catálogo de 44 hechizos y seis artículos), [Tamoril actual](https://tibia-wiki.com/live/en/Npcs/Tamoril) (incluye la White Gem y hechizos posteriores que no se conservaron), [The First Dragon Quest](https://tibia.gg/en/wiki/the-first-dragon-quest) (Update 11.02); fuente Alkuriuis `npc/scripts/Tamoril.lua`; destino `data/npc/crystalserver/shops/mixed/tamoril.lua`.


### 2026-12-05: lote V–Z (revisión estática)

| NPC | Resultado | Estado |
|---|---|---|
| Virgil, Wentworth, Znozel | Solo banco/transferencias en sus handlers; sin misión ni recompensa de quest. | No aplica a migración de misiones. |
| Willard | The Travelling Trader Mission 02: recepción/entrega del paquete y avance a Rashid. | Estático; probar objeto sellado y reporte en Astra. |
| Willie | Studded Shield Quest: Banana (2676) por Studded Shield (2526), repetible con otra banana; versión histórica 6.0. | Estático; Astra pendiente. |
| Xodet | Hechizos/servicios de tienda, sin objetivo o transición de quest. | No aplica a migración de misiones. |
| Zedrulon the Fallen | Cleric de Roshamuul introducido en 10.30; no spawn en mapa QA. | Fuera de 8.60; no se borró automáticamente. |
| Zirella | NPC tutorial de Rookgaard documentado desde 8.20; sus varias etapas sí caben en el alcance histórico. | Parcial; revisar diálogos/storages e indicaciones de mapa, no excluirla. |
| Zizzle | Wrath of the Emperor Mission 08, storage 25→26 y questlog. | Estático; Astra pendiente. |
| Zlak | Wrath of the Emperor Missions 05–07; gates y storages cotejados. | Estático; probar la cadena completa en Astra. |
| Ztiss | New Frontier Mission 07→08, storages y salida hacia hidden boat cotejados. | Estático; validar la ruta y questlog en Astra. |

### Revisión puntual posterior: Zirella, Collecting Wood

La ficha [zirella-review.md](zirella-review.md) aclara la interpretación: el carro ya tiene una rama y el jugador añade una, sumando dos en total. El PASS anterior de Astra verifica la entrega de la rama del árbol, el reporte con 50 EXP y la continuación al cofre de la pala. No se cambió la mecánica ni el mapa; solo se afinó el diálogo para explicar la rama que ya tiene el carro.

El mismo PASS cubrió la cadena NPC de The Beginning en sus otros tramos: Santiago dio el equipo/tutorial tras la entrega de tres patas y 100 EXP; Carlos abrió el selector de atuendo, recibió la carne por comercio a 2 gp y habilitó el cruce. Se enlazaron esas evidencias en sus filas del CSV desde [the-beginning-astra.md](../quest-research/the-beginning-astra.md); no se presenta como una ejecución Astra de este turno.

Referencias: [Studded Shield Quest (6.0)](https://tibia.gg/en/wiki/studded-shield-quest), [The Travelling Trader Quest](https://raelam.tech/encyclopedia.php?lang=en&quest=the-travelling-trader-quest), [Zirella (8.20)](https://tibia.gg/en/wiki/zirella), [Zedrulon the Fallen (10.30)](https://tibia.gg/en/wiki/zedrulon-the-fallen), [Wrath of the Emperor 8.60](https://tibia-wiki.com/8.60/en/quests/Wrath_of_the_Emperor_Quest), [The New Frontier 8.60](https://tibia-wiki.com/8.60/en/quests/The_New_Frontier_Quest).

No se ejecutó Astra ni se modificó mapa. Conteo recalculado de 393 scripts fuente: 222 estáticos, 38 parciales, 74 no quest/fuera de alcance, 56 pendientes, 2 integrales pendientes y 1 no registrado. “Estático” no equivale a probado en juego.


### 2026-12-05: lote de servicios y cadenas R–T (revisión estática)

| NPC | Resultado | Estado |
|---|---|---|
| Kaya, Kepar, Plunderpurse, Rokyn | Handlers de banca/transferencia; sin misión/objetivo/recompensa NPC. | No aplica a migración de quests. |
| Raffael | Cambio de denominaciones monetarias únicamente. | No aplica. |
| Sane Mage | Menciona slimes en diálogo, sin implementar tarea, storage ni reward. | No aplica. |
| Siestaar | Servicio de banco, no quest. | No aplica. |
| Lardoc Bashsmite | Dangerous Depths, 11.50; sin spawn QA. | Fuera de 8.60. |
| Sinclair | Spirit Hunters, 8.70; sin spawn QA. | Fuera de 8.60. |
| Tigo | Cults of Tibia, 11.40; sin spawn QA. | Fuera de 8.60. |
| Tomruk The Ruddy | Gravedigger of Drefia, 10.10; sin spawn QA. | Fuera de 8.60. |
| Tibra | Blessed Stake: stage 2 recibe prayer line y avanza a stage 3; luego dirige a Maealil. | Estático; Astra pendiente. |
| Rashid | Travelling Trader comparte handler entre 9 spawns, siete días/misiones y tienda. | Parcial; revisar horarios, cooldown, entregas y recompensa por misión. |
| Sandra | Mage outfit addon con múltiples materiales, stages y ramas alternativas. | Parcial; revisar todos los consumos y addons. |
| The Bone Master / The Dream Master | Brotherhood/Nightmare outfits; handlers emparejados con stages y gastos altos. | Parcial; cotejo completo de requisitos y faction exclusivity. |
| Vescu | Varias entregas en cadena (Bonelord Eyes, Red Dragon Scales, Lizard Scales y siguientes). | Parcial; falta cotejo de cantidades/IDs/reward de la cadena completa. |
| Santa Claus | Presente estacional, no cadena permanente. La selección de recompensas debe cotejarse y el cooldown/evento queda sin verificar. | Parcial/evento; no contar como quest funcional. |

Referencias: [Dangerous Depths 11.50](https://tibia.gg/en/wiki/dangerous-depths), [Spirit Hunters 8.70](https://tibia.gg/en/wiki/spirithunters-quest), [Cults of Tibia 11.40](https://tibia.gg/en/wiki/cults-of-tibia), [Gravedigger of Drefia 10.10](https://tibia.gg/en/wiki/the-gravedigger-of-drefia), [The Blessed Stake 8.60](https://tibia-wiki.com/8.60/en/quests/The_Blessed_Stake_Quest), [Travelling Trader 8.60](https://tibia-wiki.com/8.60/en/quests/The_Travelling_Trader_Quest).

No se ejecutó Astra ni se cambió mapa. Recuento: 223 estáticas, 44 parciales, 85 sin quest 8.60/fuera de alcance, 38 pendientes, 2 integrales y 1 sin XML, en 393 filas fuente.


### 2026-12-05: corrección Sinatuki (revisión estática)

| NPC / quest | Cambio y cotejo | Estado |
|---|---|---|
| Sinatuki — Sinatuki Quest (8.0) | La guía histórica requiere 100 Green Perches y/o Rainbow Trouts en total por acceso Nibelor y entrega cinco Shards. El script Alkuriuis premiaba tanto al entregar 99 como 100 peces, sin persistir progreso ni impedir reclamar el premio repetidamente. Mateuz ahora guarda el conteo acumulado, acepta ambos tipos de pez, consume como máximo hasta 100 y concede cinco Shards una sola vez. La recompensa se intenta añadir antes de consumir el último lote para conservar los peces si no cabe en inventario. | Adaptada estáticamente; recorrido, storages y capacidad pendientes de Astra. |

Referencias: [Sinatuki Quest 8.0 (Tibia-Wiki)](https://tibia-wiki.com/8.0/en/quests/Sinatuki_Quest), [Sinatuki Quest (TibiaGG)](https://tibia.gg/en/wiki/sinatuki-quest). El alcance de la interacción presupone completar Barbarian Test y The Ice Islands hasta Cure the Dogs, como indica la guía.

No se ejecutó Astra, no se compiló el server y no se modificó el mapa. Conteo histórico de las 393 filas fuente en ese lote: 224 estáticas, 44 parciales, 85 sin quest 8.60/fuera de alcance, 37 pendientes de triage, 2 migraciones integrales pendientes y 1 fuente sin XML. El recálculo posterior confirma 384 nombres distintos de NPC en esas 393 filas (hay handlers repetidos); ni las 393 filas ni los 384 NPCs son conteos de quests únicas.


### 2026-12-05: Topsy y Storkus (revisión estática)

| NPC / misión | Cambio y cotejo | Estado |
|---|---|---|
| Topsy — primera varita/rod | El source Alkuriuis usa 2190/2182; el catálogo Mateuz identifica las equivalencias correctas 3074 Wand of Vortex y 3066 Snakebite Rod. Se conserva la selección por vocación y la marca de regalo único. Se corrigió la entrega para que un inventario sin espacio no marque el regalo como reclamado. | Adaptación estática; Astra pendiente. No tiene questlog de misión. |
| Storkus — The Inquisition, misión 3 y Vampire Hunter | La guía requiere 20 Vampire Dusts y después The Ring of the Count. El almacenamiento Mateuz reserva 1 como estado inicial y 21 como final; el progreso entregado es `storage - 1`. Corregido el contador para mostrar lo entregado y cotejados los seis umbrales/recompensas de Vampire Hunter; la muñeca del rango final ya conserva opción de reintento ante inventario lleno. | Adaptación y cotejo estáticos; diálogos, consumos, puerta y persistencia aún pendientes de Astra. |

**Revisión adicional y corrección de capacidad (2026-12-05).** Cotejé la secuencia completa de rangos con la guía histórica: se entregan 1, 4, 5, 10, 30 y 50 tokens por rango (100 en total); experiencia 1k, 5k, 10k, 20k, 50k y 100k; la última entrega da Vampire Doll y abre la puerta del rango final. Los IDs del source Alkuriuis (token 9020, muñeca 9019) no se copiaron: el catálogo Mateuz los identifica por nombre como token 8192 y muñeca 8191. Antes de este ajuste, el rango 6, sus 100k XP y Door=1 se guardaban incluso si `addItem(8191)` no cabía. Ahora la muñeca debe caber primero; si no, los 50 tokens y el progreso se conservan para reintento. El consumo y cierre de rango solo ocurren después de entregar el objeto.

**Estado:** segmento de canje de rangos cotejado y parcheado estáticamente; diálogos, todos los rangos, puerta, logros, persistencia y repetición aún requieren prueba Astra. No se marca completa la Vampire Hunter Quest ni The Inquisition.

Referencias: [The Inquisition Quest 8.60](https://tibia-wiki.com/8.60/en/quests/The_Inquisition_Quest), [Topsy NPC 8.60](https://tibia-wiki.com/8.60/es/Npcs/Topsy), [First Wand/Rod reference](https://gameguide.pristineworld.online/en/guide/quests/first-wand-rod-9).

Sin Astra, compilación ni cambios de mapa. Recuento de las 393 fuentes: 225 estáticas, 45 parciales, 85 sin quest 8.60/fuera de alcance, 35 pendientes de triage, 2 migraciones integrales pendientes y 1 sin XML. La línea de trabajo clasifica scripts fuente, no quests únicas; el alcance continúa abierto.


### 2026-12-05: clasificación histórica Rock Steady, Xelvar, Zarifan y Shirith

| NPC | Cotejo | Estado |
|---|---|---|
| Rock Steady | Su handler usa la línea de progresión Liquid Black/Deeplings, introducida en 9.40; no tiene spawn en el mapa QA auditado. | Fuera de 8.60; sin migrar. |
| Xelvar | Entrega acceso a teleporters gnómicos/cristales para Bigfoot's Burden, introducida en 9.60; sin spawn QA. | Fuera de 8.60; sin migrar. |
| Zarifan | Handler es la cadena de palabras de The Gravedigger of Drefia (U10_10); sin spawn QA. | Fuera de 8.60; sin migrar. |
| Shirith | Dialoga para vender por 50 gp una llave con ActionID 3033; no hay mission storage, objetivo, requisito de quest ni premio. | Servicio, no misión. |

Referencias: [Liquid Black, 9.40](https://tibia.gg/en/wiki/liquid-black), [Bigfoot's Burden, 9.60](https://tibia.gg/en/wiki/bigfoots-burden), [The Gravedigger of Drefia, 10.10](https://tibia.gg/en/wiki/the-gravedigger-of-drefia). No se eliminó ningún archivo ni spawn; los tres NPC posteriores no existen en el mapa QA de esta auditoría. No Astra, compilación ni cambios de mapa.

Recuento de las 393 fuentes: 225 estáticas, 45 parciales, 89 sin quest 8.60/fuera de alcance, 31 pendientes de triage, 2 migraciones integrales pendientes y 1 sin XML.


### 2026-12-05: lote de historias NPC R–S (revisión estática)

| NPC / rama | Revisión o cambio | Estado |
|---|---|---|
| Promo Bug | Source entrega promoción premium sin los requisitos clásicos de nivel 20 y 20,000 gp; no hay spawn del mapa QA ni contraparte Mateuz. | No es una quest; servicio custom excluido. |
| Rock in a Hard Place / Rock With A Soft Spot | Blessings/healing y reposición de Adventurer Stone; no hay objetivo/recompensa de misión ni spawn QA. | Servicio, no misión; no contar en la cola de quests. |
| Ruprecht | Present Bag → Christmas Token es histórico. La tienda incluye un conjunto de recompensas por tokens que necesita corte individual por fecha; se mantienen abiertos consumos y pool 8.60. | Parcial; cotejar ítem por ítem. |
| Shoddy Beggar — Sea of Light (8.54) | Secuencia `spare`/1 gp, `device`, `scientist`/1 gp y diálogo de historia confirmada en guía 8.60. Mateuz ahora no adelanta los storages ni consume el diálogo si el inventario no acepta Plans for a Strange Device. | Parcial estática; recorrido y entrega a Spectulus pendientes de Astra. |
| Sholley | Dark Trails 10.50; no spawn del mapa QA. Se comprobó que no hubiera referencias de datos fuera de su handler y se quitó el archivo aislado de Mateuz. | Excluida por fecha; sin tocar el mapa. |
| Skjaar — Noble Armor Quest | Quiz `redips` → `7` → `black`, pago de 1,000 gp y Copper Key (Mateuz item 2970) con ActionID 3142; requisito y premio de la quest histórica cotejados. | Parcial estática; llave, puerta y ruta del crypt requieren Astra. |
| Spectulus — Sea of Light (8.54) | El handler Mateuz tiene etapas de planes, timer de 30 min, Rare Crystal, Collector y Carrying Device. Se delimita la rama posterior Spirit Hunters presente en la referencia y fuera del alcance 8.60. | Parcial estática; dependencias del mapa y cadena completa requieren Astra. |

Referencias: [Sea of Light 8.60](https://tibia-wiki.com/8.60/en/quests/Sea_of_Light_Quest), [Noble Armor Quest 8.60](https://tibia-wiki.com/8.60/en/quests/Noble_Armor_Quest), [Christmas 8.0](https://tibia-wiki.com/8.0/en/Events/Christmas), [Dark Trails 10.50](https://tibia.gg/en/wiki/dark-trails), [promotion requirements](https://www.tibia.com/support/?entryid=85&subtopic=gethelp).

No se inició Astra ni se compiló el servidor. No se cambió el mapa. La única eliminación fue el handler Sholley aislado, comprobado sin referencias restantes en `data/`. El lote no certifica ninguna de estas quests como probada/completa.

Recuento de las 393 fuentes: 225 estáticas, 49 parciales, 92 sin quest 8.60/fuera de alcance, 24 pendientes de triage, 2 migraciones integrales pendientes y 1 sin XML.


### 2026-12-05: lote Ferumbras, Rathleton y misiones mixtas (revisión estática)

| NPC / rama | Resultado | Estado |
|---|---|---|
| `...` / Tevon | La fuente abre Tarbaz Door con storages de Ferumbras Ascension. Esa cadena llega en Update 10.90; sin spawn en el mapa QA. Se quitó el handler Mateuz aislado `services/....lua`. | Fuera de 8.60. |
| Strange Pipe (4 fragmentos) | Hero of Rathleton es Update 10.70; cero spawns QA y no quedaron referencias externas a los cuatro handlers. Se retiraron los cuatro archivos Mateuz aislados; mapa sin cambios. | Fuera de 8.60. |
| Suzy | Banco clásico, sin objetivo/recompensa ni storage de misión. Servicio conservado. | No aplica a migración de quests. |
| Tesha | Banco y joyería, sin objetivo/recompensa ni storage de misión. Servicio conservado. | No aplica a migración de quests. |
| Trisha — Warrior Outfit addon 1 | Requisitos en orden: 100 Hardened Bones (5925), 100 Turtle Shells (5899), Fighting Spirit (5884), Dragon Claw (5919). Trisha delega el addon a Cornelia; el handler Mateuz conserva esa separación. | Parcial estática; timer, recompensa y repetición en Cornelia pendientes de Astra. |
| Ulala — Unnatural Selection, misiones 3–5 | Progresión y requisitos de diálogo cotejados. Source ID `11113` corresponde a Orc Tooth; Mateuz usa el ID de su catálogo `10196`. Consume además 5 Minotaur Leathers (5878) y 5 Lizard Leathers (5876). Solo quedó cotejado el segmento de Ulala. | Parcial estática; cadena total, altar, cristal y retorno pendientes de Astra. |

Referencias: [Warrior Outfits Quest 8.60](https://tibia-wiki.com/8.60/en/quests/Warrior_Outfits_Quest), [Unnatural Selection Quest 8.60](https://tibia-wiki.com/8.60/en/quests/Unnatural_Selection_Quest), [Hero of Rathleton 10.70](https://tibia.gg/en/wiki/hero-of-rathleton), [Ferumbras Ascension 10.90](https://tibia.gg/en/wiki/ferumbras-ascension-quest), [Tesha](https://tibia.gg/en/wiki/tesha), [Suzy](https://www.tibiawiki.com.br/wiki/Suzy).

No se ejecutó Astra, no se compiló el servidor y no se modificó el mapa. Cinco handlers Mateuz aislados fuera del corte se eliminaron; los spawns de Suzy/Tesha/Trisha/Ulala permanecen. De las 393 filas candidatas: 225 revisiones estáticas, 51 parciales, 99 sin misión 8.60/fuera de alcance, 15 pendientes de triage, 2 integrales pendientes y 1 artefacto pendiente de verificar.


### 2026-12-05: lote de navegación, Beregar, Yalahar y cadenas mixtas (revisión estática)

| NPC / rama | Resultado | Estado |
|---|---|---|
| Jack Fate (dos registros) | Se conservaron rutas clásicas, acceso a Goroma por The Shattered Isles, transporte por Thais con posibilidad de naufragio y pasaje a Yalahar sujeto a Searoutes. El handler de Goroma pide 30 Wood y registra el acceso. | Parcial; tarifas, estados y retorno en Astra. |
| Uzgod | Mezcla Explorer Society, Djinn, viajes y entregas; se mantiene el NPC Mateuz. Falta conciliar todos los requisitos y consumos de cada rama. | Parcial. |
| Wyda | Conviven entrega de cookie (What a Foolish Quest) e intercambio clásico de Blood Herb por Witchesbroom. El target protege capacidad y consumo del herb. | Parcial; flags de obtención/recompensa y duplicado en Astra. |
| Wyrdin | Way to Yalahar y negociación Mission 05 de The New Frontier. | Parcial; ramas de palabra, retries y objetos de disculpa por conciliar. |
| Xorlosh | Hidden City of Beregar: 3 Gear Wheels para el ascensor y diálogo de Royal Rescue. | Parcial; map movement/elevador y salida en Astra. |
| Yalahari | Handoffs de In Service of Yalahar 8.40 con múltiples etapas posteriores del questline. | Parcial; falta cotejo completo de stages, recompensas y questlog. |
| Yaman | NPC mixto de intercambios Djinn, Fighting Spirit y cookie branch. | Parcial; todas las ramas y consumos pendientes. |
| Zalamon | Children of the Revolution (8.54) es in-scope; separar ramas por timeline y recorrer gates/retorno. | Parcial. |
| Zoltan | Paradox Tower, addons de Mage/Summoner y rama de hat; falta identificar cualquier rama posterior al corte y verificar recompensas. | Parcial. |
| Zumtah | Wrath of the Emperor: liberación del prisionero y salida transformada en beetle. | Parcial; transformación, crate y paso de salida requieren Astra. |
| Zurak (dos registros) | New Frontier 8.54, dos handlers/spawns para el acceso a arena y lado de arena. | Parcial; gate, coste, pares y retorno pendientes de Astra. |

Referencias: [The Shattered Isles 8.60](https://tibia-wiki.com/8.60/en/quests/The_Shattered_Isles_Quest), [Hidden City of Beregar 8.60](https://tibia-wiki.com/8.60/en/quests/Hidden_City_of_Beregar_Quest), [In Service of Yalahar 8.60](https://tibia-wiki.com/8.60/en/quests/In_Service_of_Yalahar_Quest), [Children of the Revolution 8.60](https://tibia-wiki.com/8.60/en/quests/Children_of_the_Revolution_Quest), [Wrath of the Emperor 8.60](https://tibia-wiki.com/8.60/en/quests/Wrath_of_the_Emperor_Quest), [The New Frontier 8.60](https://tibia-wiki.com/8.60/en/quests/The_New_Frontier_Quest).

Pythius the Rotten remains pending map/source reconciliation despite being an 8.60 Hidden City quest because the audited map has no matching NPC spawn. The `undercover.lua` group remains pending because one source fragment fans out to nine NPC names and no matching QA spawns were recorded; it must be cross-checked against the map's Yalahar/quest references before exclusion. No Astra, server build or map edits were performed. From the 393 source rows: 225 static reviews, 64 partial, 99 no classic quest/out of 8.60, 2 pending triage, 2 integral migrations pending, and 1 unregistered source script. Static does not mean runtime tested.


### 2026-12-05: Pythius y cierre de Spike Undercover (revisión estática)

| NPC / rama | Resultado | Estado |
|---|---|---|
| Pythius the Rotten — Beregar | Nivel 100+, Golden Mug para acceso temporal de 180 s. El source ID 2033 (Golden Mug) se traduce correctamente al catálogo Mateuz ID 2903; target consume 1. Handler y storages cotejados. | Parcial estática; el mapa QA no contiene el spawn y no hubo prueba de diálogo/portal. |
| Gnomargery + nueve NPCs infiltrados | La cadena son los Spike undercover reports, sistema posterior al límite 8.60. No hay NPC spawns correspondientes en el mapa QA. Se retiraron únicamente los handlers Mateuz aislados del grupo y el dador Gnomargery; mapa intacto. | Fuera de 8.60. |

Referencia: [Hidden City of Beregar 8.60](https://tibia-wiki.com/8.60/en/quests/The_Hidden_City_of_Beregar_Quest), [Spike Tasks](https://tibia.gg/en/wiki/spike-tasks). No se ejecutó Astra ni se compiló el servidor.

De 393 filas fuente: 225 revisiones estáticas, 65 parciales, 100 sin misión 8.60/fuera de alcance, 0 pendientes de triage, 2 migraciones integrales pendientes y 1 script fuente no registrado. Las dos migraciones integrales aún sin código completo son Svargrond Arena (Halvar) e Isle of Evil (Rapanaio). Eclesius/Irmana también necesitan la cadena Scatterbrained Sorcerer 8.60, pero están clasificadas parciales porque el source Alkuriuis solo trae un stub incompleto. La fila no registrada es ChrakNPC.lua; confirmar si el mapa lo usa antes de excluirlo. La validación Astra sigue pendiente para todos los estados estáticos/parciales.

**Corrección de estado (2026-12-11):** el párrafo anterior es un snapshot del 2026-12-05 y ya no representa el avance de Halvar. Desde entonces la cadena de Barbarian Arena se adaptó estáticamente en `data/scripts/actions/quests/svargrond_arena.lua`, su NPC y ficha `halvar-arena-review.md`; queda pendiente la validación visual y de recorrido en Astra, no la portación integral del código. Rapanaio continúa parcial por los huecos de mecánica/mapa descritos en `isle-of-evil-review.md`; Eclesius también es parcial, con las tareas diarias y Missions 3-6 aún incompletas. Para el estado por candidato, usar `initial-audit/npc-migration-status.csv`; los totales de este snapshot no son cifras actuales ni deben reutilizarse como tales.


### Halvar: NPC fee callback repaired; Barbarian Arena still open (2026-12-05)

- Static change in Mateuz: localized the classic arena storages (1100, 13100, 50140-50142), defined the three fee/name choices locally, and changed the charge to carried money (`removeMoney`) to match the source NPC behavior. This removes the undefined `ARENA` reference and dependence on a storage namespace that is not declared in this Mateuz checkout.
- Map evidence was read from the current QA OTBM/cache only: entrance AID 25100, exits AID 25300 and trophy UIDs 23201-23203 are present; AID 25200 is expected to be created dynamically after each kill. No map file was modified.
- **Not complete:** all 10 pit transitions, per-player kill progression, timeout/death recovery, arena reset, trophy spawning/reward gating, and Astra runtime remain open. The item transformations from Alkuriuis cannot be copied by numeric ID until reconciled to Mateuz's item catalog.
- Validation level: static diff only; Astra not run, no server build.

### Halvar follow-up: Barbarian Test prerequisite (8.60 static correction)

The 8.60 Barbarian Arena guide lists completion of the Barbarian Test as a prerequisite. Halvar now checks Mateuz's `Storage.Quest.U8_0.BarbarianTest.Questline >= 8` before opening the challenge and again before charging the fee; players can still ask about rules without the test. This blocks both initial negotiation and payment for characters who have not completed the three test missions. The Alkuriuis Halvar script did not enforce this requirement, so the guard follows the historical guide rather than copying that omission.

**State:** prerequisite gate adapted statically; no Astra run or build. The arena itself remains incomplete as listed above. Reference: [Barbarian Arena Quest 8.60](https://tibia-wiki.com/8.60/en/quests/Barbarian_Arena_Quest); Mateuz test closure: `data/npc/crystalserver/quests/sven.lua` writes Questline 8.


### Eclesius / Irmana: Hat for the Sane (8.50) — first mission adapted (2026-12-05)

- Added Eclesius acceptance storage, mission-state dialogue, dark-hat turn-in and the historical reward of 1,000 gp plus 2,000 experience. Added Irmana's stage-gated craft using one Minotaur Leather and two Bat Wings; materials are removed only after the hat is delivered successfully. Mateuz catalog maps the Hat for Eclesius (Dark) to item ID 9127; the 8.60 source used item 10046.
- Restored the guide's one-time 100 experience for accepting the assistant role. The acceptance is now a separate state before Mission 1; the 1,000 gp and 2,000 experience remain tied to returning the Dark Hat.
- Removed Irmana's unrelated Threatened Dreams wolf-whelp-fur purchase branch (post-8.60) from this classic pack handler. Preserved her other shop, outfit and exchange interactions.
- The guide describes five daily tasks and six missions in total. Only Mission 1 is represented by this code change; daily tasks, Missions 2-6, map action/cooldown behavior and Astra are still open. The assistant greeting does not claim those unimplemented tasks are available. This is **partial static adaptation**, not a completed quest.
- Static evidence: [8.60 quest guide](https://tibia-wiki.com/8.60/en/quests/The_Scatterbrained_Sorcerer_Quest) and Mateuz `items.xml`. No Astra session or server build was run.


### King Tibianus: Isle of Evil final handoff (8.50) — statically adapted (2026-12-05)

- Added the final NPC exchange from the 8.60 guide: turn in one Fan Club Membership Card (Mateuz item 9391), receive a Fan Doll of King Tibianus (9389), 6,666 experience and the existing `King Fan` achievement. A dedicated reward storage makes the exchange one-time. The card is only consumed after the doll fits in inventory; full inventory leaves it retryable.
- Kept this branch separate from the existing New Frontier Mission 05 dialogue. No Rapanaio chain or map actions were modified by this change.
- This closes only the King reward handoff statically. Isle of Evil missions 1-7, the Scutty encounter, fishing/hammer mechanics, map route/transport and Astra validation remain open.
- Reference: [The Isle of Evil Quest, 8.60 guide](https://tibia-wiki.com/8.60/en/quests/The_Isle_of_Evil_Quest); item names/IDs were checked against Mateuz `items.xml`.


### Rapanaio: Isle of Evil Missions 1-3 NPC handoffs (8.50) — static adaptation (2026-12-05)

- Added the 35+ quest start, one-time Mechanical Fishing Rod issue, Mechanical Fish hand-in, exactly ten rum-filled vials, and one fruit-juice vial hand-in. Staged storage advances only when each required item is successfully delivered. Failed rod delivery leaves the quest retryable.
- Used Mateuz item definitions: Mechanical Fishing Rod 9306, Mechanical Fish 9307, Nail 953, vial 2874. Filled vial types use `FLUID_RUM` and `FLUID_FRUITJUICE` from Mateuz `src/const.h`; the old Alkuriuis item/storage numbers were not copied.
- **Still not complete:** optional book room and its map action, mechanical fishing/nail-bait behavior, Scutty and the steam-machine/hammer sequence, Nautical Map and Mortimer, boat entry/travel, Isle route/boss rewards and Astra. These remain open pending map selector/reward review.
- Reference: [The Isle of Evil Quest, 8.60 guide](https://tibia-wiki.com/8.60/en/quests/The_Isle_of_Evil_Quest). Static review only; no Astra session or server build was run.


### Rapanaio / Scutty: Isle of Evil machine and map handoffs (8.50) — static adaptation (2026-12-05)

- Extended Rapanaio's staged NPC dialogue: after the fruit-juice handoff, the player must retrieve Scutty's Machine Crate and explicitly deliver it before the map mission is offered; the Nautical Map is then consumed only at the matching mission stage. Mateuz item IDs 9390 and 9308 were confirmed by name in `data/items/items.xml`.
- Replaced Scutty's empty service dialogue with a stage-gated experiment offer, retry-safe Worm Punisher delivery (Mateuz item 9234), instructions for six Carrion Worms, and a one-time Machine Crate handoff (Mateuz item 9390) after the task completion state is present. The separate `isleOfEvilWorms` storage prevents the worm counter from overwriting Rapanaio's mission stage.
- The historical 8.60 guide specifies heating the hammer for ten seconds, hitting six Carrion Worms, and paying 500 gp/restarting after striking a tame drilling worm. The Alkuriuis `hammer.lua` only converts the hammer on crucible use and kills any target named `Rotworm`; it does not implement those historical rules. No equivalent Mateuz use-action is present, so the six-hit completion state cannot yet be reached through normal play. That action and the 500-gp failure/retry path remain open; no synthetic storage shortcut was added.
- The `Mortimer` chest/map action, optional book-room access, boat progression, Isle route/rewards and Astra validation also remain pending. These edits do not complete Isle of Evil.

Reference: [The Isle of Evil Quest, 8.60 guide](https://tibia-wiki.com/8.60/en/quests/The_Isle_of_Evil_Quest). Mateuz catalog references: `items.xml` IDs 9234 (Worm Punisher), 9390 (Machine Crate), and 9308 (Nautical Map). Static review only; Astra and server build were not run.


### Tereban: A Father's Burden NPC review (8.60) — capacity and version-scope correction (2026-12-05)

- Compared the shared Tereban helper with the 8.60 guide and Alkuriuis NPC source. The eight hand-ins are one each of Strong Sinew, Exquisite Wood, Spectral Cloth, Exquisite Silk, Magic Crystal, Mystic Root, Old Iron and Flexible Dragon Scale. Mateuz target IDs are 11548, 11547, 11546, 11545, 11552, 11551, 11549 and 11550, respectively; each successful delivery advances its own storage and grants 2,500 experience. The final report requires all eight, then gives Old Cape (11701) and 8,000 experience once.
- Removed Tereban's unrelated `ThreatenedDreams` Mission 01 branch, which belongs to update 11.40 and was outside the requested 8.60 migration scope.
- Fixed the final reward order: the Old Cape must now be created and accepted by inventory before quest completion storage and final experience are written. A full inventory leaves the player able to report again after making room.
- The wiki guide lists New Frontier Mission 01 and White Raven Monastery progress as prerequisites for locating/obtaining the components. The NPC source itself does not gate acceptance on those storages, so no extra NPC gate was invented. Component chest/corpse actions, prerequisite routes and full Astra run remain separately unverified. The guide mentions gold in the dialogue, while the reference script's explicit reward code only gives Old Cape and 8,000 experience; no extra gold amount was added without source evidence.

Reference: [A Father's Burden Quest, 8.60 guide](https://tibia-wiki.com/8.60/en/quests/A_Fathers_Burden_Quest). Static source/catalog review only; Astra and server build were not run.


### Mortimer: Explorer Society retry-safe mission tools (8.60) — static correction (2026-12-05)

- Corrected six tool handoffs in Mateuz `mortimer.lua`: ice pick (4872), butterfly preparation kit (4863), botanist's container (4867), tracing paper (4842), ectoplasm container (4852), and spectral stone (4840). Each grant now checks item creation and `player:addItemEx`; the corresponding quest/questline storages and topic reset happen only after a successful delivery. If capacity/room prevents delivery, the topic remains active for retry and the mission stage does not advance.
- Kept the existing 8.60 dialogue, stage values, and item IDs. This is a delivery-state reliability fix; it does not claim the complete Explorer Society chain or its map actions are implemented.
- The Mateuz NPC helper and existing quest chest handlers use the same `Game.createItem` / `addItemEx` / `RETURNVALUE_NOERROR` pattern. The `Mortimer` row in `initial-audit/npc-migration-status.csv` now records this partial static update.

**Validation:** source review and diff only. No server build or Astra run; dialogue reachability, every mission prerequisite/consumption/reward, map linkage and end-to-end return remain to verify. No quest is marked complete by this change.


### Cranky Lizard Crone: The Spirit Will Get You NPC segment (8.60) — static adaptation, map/Astra pending (2026-12-05)

- Alkuriuis's Cranky handler has only the Wayfarer addon exchanges; the 8.60 guide establishes the omitted NPC mission: accept the Wrath of the Emperor storyline, ask Cranky for a mission, collect three Faded Last Wills, report them, and receive 50 experience per player level plus access to the Wayfarer addon path.
- Added a Mateuz NPC flow gated by Wrath of the Emperor Questline >= 1. It starts once, requests exactly three Faded Last Wills, consumes Mateuz item 11544 (source Alkuriuis item 12500; both catalog names are Faded Last Will), and advances completion/reward storages only after all three are available and removed. Completion grants `player:getLevel() * 50` experience once. Existing Old Cape/Sedge Hat addon exchanges remain separate.
- This is **not complete gameplay validation**: the current evidence did not establish the three container coordinates/reward contents or their action/UID bindings on the active QA map. No chest, map tile or synthetic acquisition shortcut was added. The updated NPC row remains partial until map linkage, questlog/persistence behavior and Astra traversal/turn-in are verified.

**QA map evidence (read-only):** scanned `C:\ASTRA Global 860\forgottenserver-downgrade-1.8-8.60-main\data\world\OTMap-ClientID.otbm` once for box/chest and Faded Last Will item nodes in x=33100..33210, y=31000..31100, z=4..10. Result: zero matches. File SHA256: `FF8A454A8228800C69440ECA08805149844ACC306CE7AA219D5AA13BC36DAD89` (98,183,271 bytes; modified 2026-11-29 UTC). Cross-checked the same instance sidecar `OTMap-ClientID.otbm.item-ids.tsv` (SHA256 `8864E72B0E100AA0E9AAB98D5526E39E06DFC7A66223A15E64EF72DF4C793150`): container IDs 2469, 2471–2473, 2480–2482 map to themselves, so ClientID translation does not explain the absent box/chest results. Its spawn XML places Cranky at (33192,31044,6). This is strong evidence that the current map region lacks quest-container sprites, though a visual route review in Nexa is still needed before changing tiles or concluding the entire area is missing.

The same coordinate/floor scan over the Alkuriuis source `data/world/OTMap.otbm` also returned zero box/chest/Faded Last Will nodes. Source map SHA256: `17D0096DBEECF4AC8CD687653BB8675E45C2F4E1C59C9230C661DD6CBFD8E3F0` (98,141,689 bytes; modified 2020-11-07 UTC). This means the missing container route cannot be recovered by copying a chest from that Alkuriuis map file; the old server-ID map and the current ClientID map both lack a located source for the three rewards in this search area. It does not prove that the canonical Tibia map omitted them, so exact locations still need an authoritative map source or Nexa visual review.

Reference: [The Spirit Will Get You Quest, 8.60](https://tibia-wiki.com/8.60/en/quests/The_Spirit_Will_Get_You_Quest) (mission, Northern Zao/Wrath prerequisite, three wills); [historical spoiler/reward](https://tibia.fandom.com/wiki/The_Spirit_Will_Get_You_Quest/Spoiler) (50 experience per level and addon-path access). Static review only; no server build or Astra run.


### Vescu: Assassin base outfit NPC segment (7.8, present in 8.60) — static review (2026-12-05)

- Reconciled the full Vescu NPC branch in Alkuriuis against Mateuz and the 8.60 Assassin Outfit guide. The target dialogue correctly requires drunkenness, then uses `sober` → `potion` → two `yes` responses before starting the first ingredient stage. This matches the historical walkthrough even though the Alkuriuis source compresses the first prompt to `potion`.
- Verified all seven ordered turn-ins and quantities: 30 Bonelord Eyes, 10 Red Dragon Scales, 30 Lizard Scales, 20 Fish Fins, 20 Vampire Dust, 10 Demon Dust, and one Flask of Warrior's Sweat. Item names/IDs agree with Mateuz `items.xml`; stages advance only after the required items are removed. The final `secret` exchange grants the base Assassin outfit to both sexes once, at storage stage 8 → 9.
- No Vescu code change was needed. The CSV now marks this NPC segment as statically reviewed, not Astra-verified or as the complete Assassin Outfits Quest. Erayo's cloth/yarn addon and Behemoth Claw/Nose Ring addon, ingredient acquisition, map access and runtime remain separately open.

Reference: [Assassin Outfits Quest, 8.60](https://tibia-wiki.com/8.60/en/quests/Assassin_Outfits_Quest). Static source/catalog review only; no server build or Astra run.


### Telas: New Frontier Mission 05 negotiation responses (8.54) — static correction (2026-12-05)

- The 8.60 guide lists **reason**, **flatter** and **plea** as successful strategies for Telas. Mateuz's previous keyword gate could make a documented answer silently advance an irrelevant keyword or fall into the anger/gift branch; the per-player random key added no official requirement.
- Mateuz now accepts each of the three answers only during the active conversation at the active Mission 05 stage, gives the matching historical response, and advances Telas's supporter stage once. Removed Ongulf's unnecessary TelasKeyword roll. Existing stored values are ignored; no player storage or saved character data was modified.
- This closes the static NPC conversation handoff only. Verify all six supporters, wrong-keyword/gift recovery, repeat dialogue, mission counter/questlog and report to Ongulf in Astra.

Reference: [The New Frontier Quest 8.60, Mission 05](https://tibia-wiki.com/8.60/en/quests/The_New_Frontier_Quest). Static source/guide review only; no server build, map edit or Astra execution.


### Leeland: Mission 05 success response matches chosen argument (8.54) — static correction (2026-12-05)

- In Mateuz, the success path could accept `impress` or `plea` for the current challenge value, but always answered with the plea-specific line (“Your pathetic whimpering…”). The 8.60 walkthrough gives distinct successful responses for these arguments.
- Kept the existing keyword challenge and storage transitions; now `impress` produces Leeland's trader/profit response, while `plea` produces the intended whimpering response. No item, stage or reward rules changed.
- This corrects only the reported response on an already-successful branch. The full six-NPC negotiation matrix, rejection/gift recovery, mission report and Astra remain unverified.

Reference: [The New Frontier Quest 8.60, Mission 05 — Leeland dialogue](https://tibia-wiki.com/8.60/en/quests/The_New_Frontier_Quest). Static code/guide review only; no server build or Astra execution.


### Mortimer: duplicate Mission 05 supporter removed from noncanonical NPC (8.54) — static correction (2026-12-05)

- The Alkuriuis source duplicates the same Farmine-support conversation in both `Mortimer.lua` and `Angus.lua`, using the Explorer Society support flag. The 8.60 quest guide names **Angus** at the Port Hope Explorer Society as the supporter; it does not list Mortimer as a seventh supporter. Mateuz had copied Angus's `Mission05.Angus` branches into Mortimer, allowing the same quest flag and dialogue at both NPCs.
- Removed only the Farmine/Angus conversation, `topic 35` bribe retry, and wrong-word state mutation from Mortimer. The actual Angus implementation remains intact in `shops/mixed/angus.lua`; Mortimer's separate Explorer Society join/missions, trades and rewards remain untouched.
- This is a scope correction for the named 8.60 NPC flow, based on the six-supporter requirement in the historical guide. Verify the canonical Angus route, Mission 05 count and Mortimer's remaining Explorer Society branches in Astra before marking either chain complete.

Reference: [The New Frontier Quest 8.60, Mission 05 supporter list](https://tibia-wiki.com/8.60/en/quests/The_New_Frontier_Quest). Static source/guide review only; no build or Astra run.

### Angus: respuesta de reintento en Mission 05

Al revisar el diálogo contra la guía histórica 8.60 se encontró una incoherencia en la oportunidad posterior a entregar `Map to the Unknown` (Mateuz item 10011): con el storage de respuesta `AngusKeyword == 2`, la palabra `impress` en topic 2 mostraba el rechazo de “barren isle”, pero acto seguido avanzaba `Mission05.Angus` a 3, el estado que cuenta el apoyo como conseguido. Se sustituyó ese texto por la respuesta positiva de `impress` que la guía documenta para Angus. El objeto y storage de recuperación no cambiaron; el rechazo de una palabra incorrecta sigue llevando al estado 2, que permite volver a ofrecer el mapa.

**Estado:** diálogo y transición estáticamente coherentes para ese reintento. No se afirma completa Mission 05 ni Explorer Society: faltan probar en Astra los intentos iniciales y reintentos, el consumo del mapa, la persistencia, conteo con Ongulf y las demás ramas de Angus.

Referencia: [The New Frontier Quest 8.60, Mission 05 — Angus](https://tibia-wiki.com/8.60/en/quests/The_New_Frontier_Quest) (sección que especifica `impress` como respuesta exitosa y el flujo de `Map to the Unknown`).

**Corrección estática adicional (2026-12-05; reemplaza la interpretación anterior).** Una nueva comprobación de la guía 8.60 confirma que Angus acepta `bluff` o `impress`; `threaten` no es correcto para él. Se retiró esa tercera respuesta del éxito. También se separaron los topics del diálogo de Farmine (36/37) de los topics 1/2 usados por Joining the Explorers, para que una respuesta `yes` no contamine la misión de pickaxe. Toda respuesta incorrecta durante la negociación activa guarda estado 2 y cierra el topic; el reintento vuelve a abrirse con Map to the Unknown (item 10011). La lectura/escritura de la storage no declarada `Mission05.AngusKeyword` ya no participa en el flujo.

**Estado actualizado:** el inicio, las dos respuestas correctas, el rechazo y el reintento quedan coherentes estáticamente con la guía 8.60. Astra aún debe confirmar los topics, el storage Mission05 y el contador al reportar a Ongulf; la cadena completa de The New Frontier y Explorer Society no está concluida.

Referencia: [The New Frontier Quest 8.60, Mission 05 — Angus](https://tibia-wiki.com/8.60/en/quests/The_New_Frontier_Quest), sección de respuestas y recuperación para Angus.

### Jean Pierre: validación de ingredientes al repetir recetas

El handler Mateuz contiene 14 índices de receta y, al concluir el curso, deja `CurrentDish` en 15 como estado de curso completado. Sin embargo, el NPC también permite volver a elegir cualquier plato. En esos diálogos la función de entrega consultaba `ingredients[CurrentDish]`, por lo que el plato seleccionado no se correspondía con el índice 15 y no se evaluaba/consumía su lista correcta. Ahora la función recibe el índice derivado del topic de confirmación (topics 5, 7, ... 31 corresponden a recetas 1–14), valida que la tabla exista, comprueba todos los ingredientes antes de consumirlos y retira únicamente la lista del plato confirmado. Además, los selectores ahora dejan elegir otros platos solo con `QuestStart == 2`; durante la primera vuelta solo se activa la receta del topic de progreso actual. Quité también la escritura anticipada de `CurrentDish = 14` al preguntar por Sweet Mangonaise Elixir, que permitía alterar el storage del curso antes de cocinarlo. No cambia las recompensas ni el curso secuencial normal.

El corte histórico se cotejó con la guía: Hot Cuisine partió con diez platos y recibió cuatro más en Update 8.6, para un total de catorce dentro del objetivo 8.60. El `CurrentDish = 15` de Mateuz es el sentinel posterior al curso, no una receta adicional. La función original de Alkuriuis también indexa por `CurrentDish` y sus frases de receta aceptan keywords desde que inicia la misión; se corrigió esa herencia para respetar la progresión y la libre selección posterior documentadas para el curso.

**Estado:** corrección estática del flujo de ingredientes para los 14 diálogos de confirmación. La paridad ingrediente por ingrediente, resultados/recompensas, límites de agosto/año, retry por inventario/capacidad, acceso a cookbooks y prueba de repetición en Astra siguen abiertos; no se cierra Hot Cuisine con este arreglo.

Referencias: [Hot Cuisine Quest 8.60](https://tibia-wiki.com/8.60/en/quests/Hot_Cuisine_Quest) y [Hot Cuisine Quest — resumen de 14 recetas históricas](https://www.tibiawiki.com.br/wiki/Hot_Cuisine_Quest).

### Jean Pierre: cooldown histórico al repetir platos

La guía 8.60 especifica dos límites distintos: durante el curso de 14 platos, los platos completados se repiten una vez al año; después de completar el curso, se puede escoger cualquier plato, y cada receta individual tiene cooldown de 10 minutos. `canCookToday` aplicaba el límite anual también cuando `QuestStart == 2`, por lo que nunca se podía repetir en el plazo histórico. Ahora se conserva la regla anual durante la progresión inicial y, tras completar el curso, la fecha guardada por receta se valida contra 600 segundos. El mensaje de rechazo distingue el cooldown de diez minutos del bloqueo anual.

**Estado:** corrección estática del cooldown por estado; `git diff --check` sin errores. No se ejecutaron tests ni Astra. La lista de ingredientes completa, IDs y cantidades de los 14 platos, entrega sin pérdida por capacidad, efectos de cookbook, persistencia y recorrido normal siguen pendientes; Hot Cuisine permanece parcial.

Referencia: [Hot Cuisine Quest 8.60](https://tibia-wiki.com/8.60/en/quests/Hot_Cuisine_Quest), sección de Becoming Apprentice: dishes available once yearly after completion and each dish once every ten minutes.

### Tehlim y Rehon: transición de Royal Rescue requiere reconciliarse con el mapa

El script fuente Alkuriuis ofrece en Tehlim la misión de rescate y, al aceptar, fija `RoyalRescue = 4`; Rehon después requiere el estado 4 y el objeto fuente 12662, y lo avanza a 5. La traducción de mapa/catálogo del proyecto asocia ese ID fuente con el Mateuz `prison cell key` 9172. En Mateuz, en cambio, Tehlim solo habla con estado 5 y lo cambia a 6; Rehon consume 9172 en estado 6 y avanza a 7, y Emperor Rehal asigna el inicio en 1.

La búsqueda de referencias al storage nombrado encontró en el pack solo Emperor Rehal, Tehlim, Rehon y las pistas de Xorlosh; ningún otro handler de NPC o Lua lo escribe entre 1 y 5. No se concluyó que faltara una puerta o trigger: el mapa binario no estaba disponible en este checkout. La discrepancia del gate se resolvió después mediante cotejo estático de la secuencia fuente y la guía 8.60; ver la sección «Corrección estática: gate de Tehlim» más abajo.

**Estado en esta primera revisión:** discrepancia detectada entre fuente y target; la ruta física del OTBM de QA quedó pendiente y el gate fue corregido más tarde en esta misma bitácora. La cadena sigue abierta hasta probar el recorrido, la llave y su handoff, el regreso y la recompensa en Astra.

Referencia: [The Hidden City of Beregar 8.60](https://tibia-wiki.com/8.60/en/quests/The_Hidden_City_of_Beregar_Quest). Fuente local: scripts `Emperor Rehal.lua`, `Tehlim.lua` y `Rehon.lua` del archivo Alkuriuis 8.60; target Mateuz en los equivalentes `data/npc/crystalserver/quests/`.

### Corrección estática: gate de Tehlim en Royal Rescue

La secuencia histórica confirma que Tehlim se encuentra después del laberinto de vagones y allí se ofrece el rescate. El handler Alkuriuis permite iniciar el diálogo sin exigir una etapa exacta; el Mateuz iniciaba la cadena en 1 pero esperaba 5, y ningún handler local escribía ese valor. Cambié el gate a `RoyalRescue >= 1 and < 6`, de modo que una misión ya asignada pueda continuar al alcanzar físicamente a Tehlim. Al aceptar, Tehlim conserva su transición a 6; Rehon exige 6, consume la Prison Cell Key Mateuz 9172 (mapeo de fuente 12662) y avanza a 7; Emperor Rehal ofrece la recompensa en 7 y cierra en 8.

La revisión estática se apoyó en [The Hidden City of Beregar 8.60, pasos 7–11](https://tibia-wiki.com/8.60/en/quests/The_Hidden_City_of_Beregar_Quest) y los scripts Alkuriuis/target. La caché OTBM registrada para el ClientID map tiene SHA-256 `ff8a454a8228800c69440eca08805149844acc306ce7aa219d5aa13bc36dad89`; el archivo binario no está presente en este checkout y el `world.otbm` del escritorio tiene otro hash, así que la ruta, cofres/triggers y transición física siguen sin verificarse. No se afirma completa la cadena: Astra debe probar el recorrido, la llave, consumo, reward/capacity, regreso y persistencia.

En el cierre con Emperor Rehal encontré que Mateuz añadía Dwarven Legs y avanzaba de 7 a 8 sin revisar el resultado de `addItem`. Ahora, si no cabe item 3398, el NPC informa al jugador, conserva RoyalRescue=7 y permite volver a reclamar; solo escribe 8 después de entregar la recompensa. La fuente también concede una sola pieza al confirmar, así que la nueva guarda no cambia el caso exitoso ni habilita recompensas repetidas.

### Ubaid: saludo después de unirse a los Efreet

El callback de saludo de Mateuz exigía `DJANNI'HAH` en cada conversación, incluso después de aceptar la facción Efreet. En Alkuriuis, un miembro que ya tiene el storage de acceso Efreet puede volver a hablar normalmente; la palabra de saludo se exige para la primera visita. Ajusté la condición para aceptar también un saludo normal cuando `Faction.EfreetDoor == 1`. El bloqueo del bando Marid y el gate `Faction.Greeting` siguen aplicándose, al igual que los diálogos y storages de treaty/facción.

**Estado:** corrección estática del gate de saludo, contrastada entre los dos handlers. Falta validar en Astra la primera visita con/sin palabra, aceptación Efreet, saludo normal posterior y que un personaje Marid no pueda incorporarse a Efreet. La cadena To Appease the Mighty, el tratado en ambas fortalezas, premio y persistencia siguen sin revisión completa.

Referencias: [The Djinn War - Efreet Faction, guía 8.60](https://tibia-wiki.com/8.60/en/quests/The_Djinn_War_Efreet_Faction) y [To Appease the Mighty, guía 8.60](https://tibia-wiki.com/8.60/en/quests/To_Appease_the_Mighty_Quest). La primera indica `DJANNI'HAH` al entrar por primera vez; los handlers localizados acreditan el permiso de saludo normal tras unirse. Revisión estática; no se ejecutó Astra.

### Umar: saludo después de unirse a los Marid

La misma discrepancia estaba en Umar: Mateuz exigía `DJANNI'HAH` en cada saludo, mientras Alkuriuis permite un saludo normal cuando `Faction.Marid == 1`. Alineé el gate con el storage Mateuz `Faction.MaridDoor == 1`; se conserva el bloqueo de personajes que eligieron Efreet, así como el gate de palabra para el primer acceso.

**Estado:** corrección estática de saludo simétrica a Ubaid. Pendiente probar en Astra primera visita, entrada a la conversación de To Appease, aceptación Marid, saludo normal posterior y exclusión de Efreet. Los pasos/recompensa del tratado y la persistencia de la elección todavía no tienen validación runtime.

Referencia: [The Djinn War - Marid Faction, guía 8.60](https://tibia-wiki.com/8.60/en/quests/The_Djinn_War_Marid_Faction). Contraste de script Alkuriuis y Mateuz; no se ejecutó Astra.

### Kazzan: cobro del tratado en ambas rutas 8.60

**Nota reemplazada por la revisión más reciente:** la secuencia original asumía Umar antes de Ubaid, no aceptaba `peace` y dejaba la ruta corta en estado 3. La migración actual registra ambas visitas por separado, acepta ambos órdenes, implementa el atajo de Umar, cobra solo al decir `mission` y fija estado terminal 4 tras añadir 20 Platinum Coins (item Mateuz 3035). Revisión estática; falta Astra. Ver `to-appease-the-mighty-review.md` para las etapas y la compatibilidad de estados legados.

### Kazzan: susto final de What a Foolish Quest

En la etapa final (Questline 35), el NPC responde al saludo solo si el jugador lleva el outfit de momia (lookType 65) y no ha completado antes el susto (`ScaredKazzan ~= 1`). Grita `WAAAAAHHH!!!`, guarda `ScaredKazzan = 1` y cierra la conversación. Se cotejó con el handler Alkuriuis, el handler Mateuz y el paso 11 de la guía 8.60: usar Mummy Disguise y saludar a Kazzan dentro de diez segundos. El premio Jester Hat/addon lo entrega Bozo al reportar; Kazzan no debe recompensar.

**Estado:** revisión estática del disparador NPC, sin discrepancia funcional localizada. Falta Astra para comprobar ventana temporal, saludo, grito único, storage y posterior reporte a Bozo. Referencia: [What a Foolish Quest 8.60, Misión 11](https://tibia-wiki.com/8.60/en/quests/What_a_Foolish_Quest).


### Captain Haba: respuesta de entregas incompletas

Se cotejó la cadena de cuatro entregas con la referencia 8.60 (Update 8.20) y el source Alkuriuis. Mateuz conserva el orden y el consumo de cinco unidades por etapa; se añadieron los cuatro mensajes que faltaban cuando el jugador no trae la cantidad requerida. Esas ramas no consumen objetos ni alteran `FishForASerpent`. Los IDs Mateuz se comprobaron por nombre en `items.xml`: Fish 3578, Northern Pike 3580, Green Perch 7159 y Rainbow Trout 7158. El quiz de instrucciones marinas ya tenía su corrección estática registrada.

**Ampliación de auditoría del mapa QA:** OTBM SHA-256 `FF8A454A8228800C69440ECA08805149844ACC306CE7AA219D5AA13BC36DAD89` contiene crane 3496 `(31942,31041,6)`, ship's telescope 938 `(31942,31045,2)` y ambos tiles candidatos de llegada. El spawn XML del mapa solo declara a Captain Haba en Svargrond `(32353,31124,6)`; no declara una segunda instancia open-sea. Tampoco hay AID/UID de quest en el área del barco. Este es un hueco de configuración por resolver, no prueba de una pared ni de error de navegabilidad. Las acciones del crane/telescope, descubrimiento, QuestLine=2, caves y retorno siguen sin migrarse ni validarse en Astra. Detalle: [`Captain Haba`](captain-haba-review.md).


### To Appease the Mighty: orden libre y atajo de paz en Umar

La guía 8.60 permite hablar primero con Umar o Ubaid y volver a la otra fortaleza; además documenta el atajo corto al ofrecer `peace` a Umar. Mateuz estaba cableado únicamente para Umar→Ubaid y no admitía la respuesta `peace`. Ahora cada NPC guarda una marca de visita propia, el segundo NPC de la ruta larga puede ser cualquiera de los dos y Umar separa las respuestas `appeasement` (ruta larga) y `peace` (acepta y habilita el regreso corto). Kazzan otorga las 20 Platinum Coins solo para el atajo de Umar o tras ambas fortalezas, comprueba capacidad y fija estado final 4 tras añadir el premio, para bloquear reclamaciones posteriores. Se conserva compatibilidad de las etapas antiguas sin marcas nuevas; la etapa 3 legada es ambigua entre un atajo ya cobrado y una ruta larga pendiente.

**Estado:** adaptación estática; falta Astra para ambos órdenes, atajo, capacidad, storages, persistencia, bloqueo por facción y no repetición. Detalle: `to-appease-the-mighty-review.md`.

Referencias: [To Appease the Mighty 8.60](https://tibia-wiki.com/8.60/en/quests/To_Appease_the_Mighty_Quest), [transcripción histórica de `peace`/`appeasement`](https://tibia.fandom.com/wiki/To_Appease_the_Mighty_Quest).


### Eclesius: Mission 2 research checkpoint — Walking on Clouds

La guía 8.60 establece el orden: aceptar misión, entregar Sandals, usarlas en el caldero grande del laboratorio, en el cadáver fresco de un Skunk y después en una fragancia; se citan blueberry, bread y white flower. Recompensa final: 500 gp y 2,000 XP. Se cotejaron en el catálogo Mateuz Sandals 3551, Eclesius’ sandals 9131, caldero 2004–2011, cadáver Skunk 6035, blueberry 3588 y arbustos 3699–3700, bread 3600 y white flower 3656.

**Investigación estática; código y Astra pendientes.** No se registró el objeto/trigger exacto del caldero del laboratorio en el OTBM activo; no se amplió la acción a cualquier caldero. Las tareas diarias y Misiones 3–6 siguen pendientes. Ver `eclesius-hat-mission-review.md`. Referencia: [Scatterbrained Sorcerer 8.60, Mission 2](https://tibia-wiki.com/8.60/en/quests/The_Scatterbrained_Sorcerer_Quest).


### Eclesius: Mission 2 Walking on Clouds — adaptación estática

La guía 8.60 y el mapa configurado en Mateuz (`OTMap-ClientID`) cotejados. La pasada de lectura del OTBM halló el caldero grande de laboratorio en `(32288–32289, 32294–32295, 8)` (formas 2008–2011) y el arbusto de blueberry en `(32299,32286,7)`. Se implementó la cadena en `eclesius.lua` y `eclesius_sandals.lua`: stages 3→9, Sandals 3551, par marcado 9131, agua/caldero, cadáver de Skunk, fragancias (blueberry, bread, cookie, red rose, white flower) y premio único de 500 gp + 2,000 XP. La entrega no consume las sandalias normales si no pudo generar el par marcado. El script limita el caldero a esos cuatro tiles; el mapa no se modificó.

**Estado:** código y mapa cotejados estáticamente; Astra pendiente. Falta verificar cada paso, respuestas inválidas, capacidad, persistencia y repetición. Siguen pendientes las cinco tareas diarias y Missions 3–6. Referencia: [Scatterbrained Sorcerer 8.60, Mission 2](https://tibia-wiki.com/8.60/en/quests/The_Scatterbrained_Sorcerer_Quest).


### Bunny Bonecrusher / Thanita: Tower Defence chain and current-map regression check

La guía 8.60 confirma el paquete, la cama de paja incendiada con Fire Bug, el crédito al jugador con más daño al Goblin Leader, contraseña por personaje y las cuatro pilas de 50 flechas. El código Mateuz de Bunny/Thanita, la asignación aleatoria persistente de contraseña, el evento de muerte ligado al spawn y la entrega atómica de flechas están presentes.

**Discrepancia de mapa:** la prueba Astra PASS documentada usó OTBM `b60ae639ec11a4339d12a1fbada6febf118b7b00a3ee9f4932b0e48334b1c91a`; el config actual usa `OTMap-ClientID` con hash SHA-256 `e28aca8065b44d8910c9fb20790d2ef5b54590c1ab2cd1985a576967a3dbfc4a`. El parser confirma las dos puertas y el spawn del boss, pero no encuentra tiles con objeto en las dos posiciones que usa el evento para la cama `(32606,31756–31757,9)`; tampoco encuentra allí suelo 429 o las mitades 764/765. El evento requiere suelo 429 para crearlas. No se modificó mapa ni se trasladó el trigger por falta de geometría confirmada. La ejecución Astra anterior no valida el mapa actual: inspeccionar/corregirlo y repetir antes de cerrar.

Referencias: [Tower Defence Quest, guía 8.60](https://tibia-wiki.com/8.60/en/quests/Tower_Defence_Quest), `tools/quest-research/tower-defence-astra.md`.


### Angus: estado de éxito de The New Frontier Mission 05

La guía 8.60 identifica `bluff`, `impress` y `threaten` como respuestas positivas en Angus; el handler Mateuz las acepta solo durante la negociación activa y pone `Mission05.Angus=3`, estado que Ongulf requiere para completar el grupo de seis apoyos. Se detectó que después del éxito la respuesta repetida a `farmine` todavía ofrecía la prueba/mapa de recuperación, aunque esa ruta solo corresponde a state 2. Angus ahora responde con confirmación de apoyo cuando está en state 3 y cierra el tópico al acreditar éxito, sin entregar premios repetidos ni consumir el mapa.

**Estado:** corrección estática del handoff Farmine; no se ejecutó Astra. Esto no cierra las otras ramas de Explorer Society de Angus, que se mantienen en la cola. Referencia: [The New Frontier 8.60, Mission 05](https://tibia-wiki.com/8.60/en/quests/The_New_Frontier_Quest), incluye las tres respuestas válidas de Angus y el handoff a Ongulf.

### Oriental Outfit: revalidación estática de Habdel e Ishina

La guía 8.60 presenta el Coral Comb como requisito para el primer addon: Habdel atiende la variante masculina y entrega el Scimitar como addon; Ishina atiende la variante femenina y entrega el Jewelled Belt como addon. No es una recompensa de inventario. El flujo Mateuz usa item 5945 (nombre `coral comb` en `items.xml`), consume uno al confirmar, marca `FirstOrientalAddon` en 2 y concede el addon correspondiente; aceptar la tarea habilita `OrientalDoor`. La función de core `Player:addOutfitAddon` invoca `player->addOutfit(...)` y devuelve true para el jugador válido, por lo que no se encontró base para marcar como posible fallo el orden actual de storage y addon.

**Estado:** diálogo, requisito, consumo y reward NPC reconciliados estáticamente entre Alkuriuis, Mateuz y guía 8.60; sin cambio de código en este lote. Astra sigue pendiente para probar ambos sexos, puerta sellada antes/después de aceptar, entrega sin comb, consumo exacto, addon persistente tras relog y bloqueo de repetición. La ubicación de la puerta aún requiere inspeccionar el OTBM coincidente: la cache TSV/JSON anterior no basta para identificarla.

Referencia: [Oriental Outfits Quest 8.60, pasos 1–5](https://tibia-wiki.com/8.60/en/quests/Oriental_Outfits_Quest). Evidencia de core: `src/luaplayer.cpp`, `luaPlayerAddOutfitAddon`.

### Humgolf: Mission 05 response and apology retry

The 8.60 guide lists both `flatter` and `threaten` as successful responses to Humgolf, and explicitly says either works even when used as the alternative. Mateuz had assigned a random `HumgolfKeyword` in Ongulf and accepted only the matching response, making the other guide-confirmed success route fail. The callback now accepts both only during the active Farmine negotiation, gives the corresponding historical reply, sets Humgolf's support flag to 3 and closes the topic. The other four negotiation words fail the active attempt and set the recoverable state 2; after saying `farmine` and accepting the apology, one Baby Rotworm (item 10026) is still consumed and the player can retry. Removed the now-unused random assignment from Ongulf.

**Estado:** reparación NPC estática, comparada con guía 8.60 y catálogo de objeto. Falta Astra: probar ambas respuestas como primer y segundo argumento, una respuesta incorrecta, intento de disculpa sin/con Baby Rotworm, consumo exacto, flags y reporte de los seis apoyos con Ongulf. No ejecutar la quest completa ni declarar cerrada Mission 05 sin probar los seis NPC y su handoff.

Referencia: [The New Frontier Quest 8.60, Mission 05 — Humgolf](https://tibia-wiki.com/8.60/en/quests/The_New_Frontier_Quest). Fuente Alkuriuis: `data/npc/scripts/Humgolf.lua`; target Mateuz: `data/npc/crystalserver/quests/humgolf.lua` y `data/npc/crystalserver/shops/buy/ongulf.lua`.

### Wyrdin: Way to Yalahar and Mission 05 handoffs

Read the Mateuz mixed-service NPC beside Alkuriuis `Wyrdin.lua`, the 8.60 New Frontier transcript, target item catalog, and Mateuz recovery handler. The Yalahar research handoff requires target item 9171, consumes it after the player confirms, advances `TheWayToYalahar` 2→3 and awards 500 gp. Mission 05 starts only at New Frontier questline 14; Ongulf initializes Wyrdin's supporter flag and a per-character keyword choice. Wyrdin maps choices 1–4 to plea, bluff, flatter or reason; an accepted argument sets the support flag to 3. Incorrect arguments set state 2; returning with `farmine`, then confirming with Almanac of Magic 10025, consumes the gift and restores a retry at state 1. The 8.60 guide includes support responses for plea, reason, bluff and flatter, and identifies Almanach of Magic as the retry gift. The target's random selection is consistent with the guide's note that effects are partly random; no behavior change was justified from this review.

**Estado:** revisión estática de ambas ramas NPC y sus transitions/items. Astra pendiente para comprobar que los research notes sean item 9171 en esta instancia, consumo y pago de 500 gp, estado 2→3; después, argumentos válidos e inválidos, consumo de Almanac, retry, flag 3 y handoff con Ongulf. Otros NPCs y acciones de ambas quests siguen por revisar.

Referencia: [The New Frontier Quest 8.60, Missions 05 y Yalahar dialogue](https://tibia-wiki.com/8.60/en/quests/The_New_Frontier_Quest). Fuente local: `data/npc/scripts/Wyrdin.lua`; target: `data/npc/crystalserver/shops/buy/wyrdin.lua`.

### Timothy: entregar parchment sin perder la misión por capacidad

Se cotejaron Timothy Alkuriuis, Timothy Mateuz, Wyrdin, ambos catálogos y la guía 8.60. El handler fuente añade item 10090; su catálogo lo llama `parchment`. Timothy Mateuz entrega item 9171, también `parchment`, y Wyrdin Mateuz consume ese mismo item al completar el reporte. Antes, el handler establecía `TheWayToYalahar = 2` aunque `player:addItem(9171, 1)` pudiera fallar por inventario lleno, dejando al jugador sin notas y sin poder volver a pedirlas. Ahora crea el parchment y usa `addItemEx`; si la entrega falla, elimina el objeto temporal, conserva la etapa 1 y permite reintentar después de liberar espacio. Solo tras añadirlo correctamente avanza a etapa 2 y cierra el diálogo.

**Estado:** corrección estática y correspondencia de item confirmadas; falta Astra para probar inventario lleno, reintento, entrega persistente, consumo en Wyrdin, pago de 500 gp y handoff a Palimuth. No se declara completa la cadena Way to Yalahar.

Referencia histórica: [The New Frontier Quest 8.60](https://tibia-wiki.com/8.60/en/quests/The_New_Frontier_Quest). Código verificado: source `data/npc/scripts/Timothy.lua` y `data/npc/scripts/Wyrdin.lua`; Mateuz `data/npc/crystalserver/quests/timothy.lua` y `data/npc/crystalserver/shops/buy/wyrdin.lua`; catálogos `data/items/items.xml` de ambos packs.

### King Tibianus: negociación de Farmine (Mission 05)

La transcripción 8.60 muestra tres respuestas que dan apoyo: `flatter`, `impress` y `reason`; `plea`, `threaten` y `bluff` aparecen como fallos que requieren disculpa. Mateuz aceptaba únicamente `flatter` y, por una rama final demasiado amplia, cualquier mensaje durante la misión podía mandar al estado de fracaso. Ahora los tres argumentos correctos concluyen con el estado 3 y reinician el topic; los otros tres solo provocan estado 2 dentro del topic de negociación activo. La recuperación exige confirmar y consume Flask of Crown Polisher 10009 antes de reintentar. Si el jugador confirma sin tener la flask, King Tibianus ahora lo informa y conserva la etapa fallida. La rama independiente de Fan Club Membership Card no se modificó.

**Estado:** adaptación estática de las respuestas y del gate de fallo; Astra pendiente para probar los seis argumentos, frases ajenas al diálogo, recompensa de disculpa, storage y reporte a Ongulf. Mission 05 no se declara concluida: faltan pruebas de todos los NPCs y del contador de seis apoyos.

Referencia: [The New Frontier Quest 8.60, Mission 05 — King Tibianus](https://tibia-wiki.com/8.60/en/quests/The_New_Frontier_Quest). Item de recuperación confirmado en `data/items/items.xml`: 10009 `flask of crown polisher`.

### King Tibianus: retirar respuesta de autor del datapack

El handler Mateuz incluía la respuesta `baah` —“Baah is awesome dude that rewrote my outfit script”—, una referencia al autor del pack y no un diálogo del NPC. La transcripción de King Tibianus recoge su diálogo clásico y no incluye esa rama; además, la página del NPC fija su presencia desde Beta 5.0 y el snapshot del NPC indica su actualización hasta 8.60. Eliminé únicamente esa keyword custom; no toqué `outfit` ni la cadena de negociación/recompensa.

**Estado:** limpieza estática del diálogo; Astra pendiente. La migración de King Tibianus permanece parcial hasta probar la negociación Mission 05, recuperación con Flask of Crown Polisher, recompensa de Isle of Evil y persistencia en juego.

Referencias: [King Tibianus 8.60](https://tibia-wiki.com/8.60/es/Npcs/King_Tibianus), [transcripción de King Tibianus](https://tibia.gg/en/wiki/king-tibianus-transcripts), [The New Frontier Quest 8.60](https://tibia-wiki.com/8.60/en/quests/The_New_Frontier_Quest).

### Leeland: cerrar y recuperar de forma coherente Mission 05

El handler tenía tres defectos de estado: las condiciones `or` sin agrupar permitían que `impress` o `reason` saltaran sus gates; tras un acierto o fallo el topic quedaba en 1; y un fallo inicial usando `reason`/`flatter` no movía `LeelandKeyword` al segundo conjunto, por lo que el Soul Contract podía devolverte al mismo reto sin acceso a la alternativa documentada. Además, el saludo de `farmine` trataba el estado completado como una invitación para volver a intentar.

Reorganicé el flujo por etapa: solo se aceptan argumentos de negociación dentro de Questline 14, `Mission05.Leeland == 1` y topic 1. El primer conjunto conserva keyword 1/2: keyword 1 admite `impress`/`plea`; si falla cualquier argumento válido se marca estado 2 y se sortea keyword 3/4 para el intento recuperado. El segundo conjunto admite `reason` para 3 y `flatter` para 4; si falla, mantiene esa alternativa para el siguiente intento. El fallo pide disculpa/regalo y cierra topic; el éxito conserva respuestas históricas específicas, marca estado 3 y cierra topic. Tras completar, `farmine` solo confirma que Leeland ya mandó apoyo. El `yes` de topic 2 sigue consumiendo un Soul Contract Mateuz 10028 y solo reinicia un intento fallido.

**Estado:** lógica de conversación y storages revisada estáticamente; Astra pendiente para ambos grupos aleatorios, fallos/recuperación con Soul Contract, éxito persistente, no repetición y reporte a Ongulf. No se marca la cadena completa.

Referencia: [The New Frontier Quest 8.60, Mission 05 — Leeland](https://tibia-wiki.com/8.60/en/quests/The_New_Frontier_Quest). No se cambió el objeto ni el mapa.

### Telas: estados de negociación terminales y rechazo acotado

El flujo ya aceptaba `reason`, `flatter` y `plea` como respuestas positivas de Mission 05 y ofrecía reintento con Universal Tool (item Mateuz 10027). Aun así, cualquier mensaje no manejado durante la negociación podía causar un fallo; los rechazos dejaban el topic activo, y `farmine` después del éxito ofrecía una nueva negociación aunque el flag estuviera en estado 3. Ahora las tres respuestas positivas mantienen su línea y cierran el topic; las opciones negativas documentadas (`bluff`, `threaten`, `impress`) causan rechazo solo en la conversación activa, guardan estado 2 y cierran el topic. `farmine` distingue los estados 1, 2 y 3, y un apoyo ya completado se confirma sin volver a ofrecer otra oportunidad. El retry existente exige Universal Tool, lo consume y reactiva el intento solo después de confirmarlo.

**Estado:** revisión estática NPC/catálogo completada para la negociación y su retry. Astra sigue pendiente para probar tres respuestas válidas, tres fallidas, frase ajena al diálogo, Universal Tool ausente/presente, consumo, repetición tras estado 3 y reporte de seis apoyos a Ongulf.

Referencia: [The New Frontier Quest 8.60, Mission 05 — Telas](https://tibia-wiki.com/8.60/en/quests/The_New_Frontier_Quest). No se cambió mapa, spawn ni otros servicios de Telas.

### Angus: negociación Mission 05 aislada de Explorer Society

La guía 8.60 asigna a Angus las respuestas `bluff` o `impress` y el objeto de recuperación Map to the Unknown. El handler compartía topics 1/2 con el alta y entrega de la misión Pickaxe de Explorer Society; una respuesta `yes` después de preguntar por Farmine podía entrar accidentalmente en esa cadena. Además, `threaten` estaba siendo tratado como éxito. La conversación de Farmine ahora usa topics libres 36/37, acepta solo `bluff` e `impress`, y limita el fallo al topic activo. Una respuesta incorrecta guarda estado 2 y cierra el topic; `yes` en el prompt de recuperación consume el Map to the Unknown (item Mateuz 10011) y restaura un intento. `no` cierra la conversación sin alterar progreso. El éxito conserva el estado terminal 3 para el reporte a Ongulf.

**Estado:** adaptación estática de Mission 05; no certifica el resto de Explorer Society. Astra pendiente para respuestas válidas/incorrectas, aislamiento del topic de Pickaxe, recuperación con/sin mapa, persistencia y reporte a Ongulf.

Referencia: [The New Frontier Quest 8.60, Mission 05 — Angus](https://tibia-wiki.com/8.60/en/quests/The_New_Frontier_Quest). No se modificaron mapa, spawns ni acciones.

### Buddel: decisión de destino coherente en los cinco handlers

La guía snapshot 8.60 describe que Buddel puede desembarcar al jugador en otra isla y pide primero el Dwarven Ring; responder “no” conserva el anillo y continúa con el pasaje de 50 gp, mientras que entregarlo garantiza el destino pedido y consume el anillo. Mateuz ya tenía la tarifa, destinos y gates de Barbarian Test/Helheim, pero ambos handlers “sí” recibían la misma función aleatoria. Al evaluarse de nuevo para el segundo handler, había una pequeña probabilidad de que ambas ramas fueran rechazadas y no hubiera viaje.

Actualicé los cinco handlers (`buddel.lua`, `buddel_helheim.lua`, `buddel_okolnir.lua`, `buddel_raider_camp.lua`, `buddel_tyrsung.lua`) para sortear una vez por jugador e intento, usar la condición inversa en el segundo handler y limpiar la decisión al procesar la respuesta. Se conservan la lógica y distribución ya presentes, el pasaje de 50 gp y el descuento Postman. La decisión del Dwarven Ring sigue siendo una ruta directa con consumo del anillo. Revisé también el shim Mateuz de `KeywordNode`: primero comprueba la condición, luego ejecuta el action y finalmente el callback de viaje, lo que permite limpiar la decisión antes de teleportar.

**Estado:** corrección y revisión estática; no se ejecutó Astra. No se afirma que Buddel esté completo: falta confirmar diálogo/gates de cada salida, destinos efectivos, consumo/retención del ring, tarifa/descuento y retornos en la instancia actual. El Alkuriuis candidato solo contiene cuatro destinos directos y no modela el comportamiento histórico de embriaguez; no se copió esa simplificación.

Referencias: [The Ice Islands 8.60](https://tibia-wiki.com/8.60/en/quests/The_Ice_Islands), [guía actual de The Ice Islands](https://tibia.gg/en/wiki/the-ice-islands) (apoyo para diálogo y mecánica; la página no prueba por sí sola el corte histórico), y [Buddel](https://tibia.fandom.com/wiki/Buddel) (mecánica general de los destinos y anillo).

### Queen of the Banshees: requisito de nivel para el beso

La guía 8.60 exige nivel 60 para completar el séptimo sello. El handler Mateuz comprobaba los seis sellos y PZ lock, pero podía teletransportar y escribir `LastSeal`, `LastSealDoor` y `BansheeDoor` a personajes de menor nivel. La confirmación del beso ahora detiene a jugadores bajo nivel 60 con el rechazo de experiencia y cierra el topic; no toca storages ni teleporta. A nivel 60 o superior sigue el control previo de PZ y la recompensa de acceso.

**Estado:** comparación estática completa de las tres ramas NPC contra Alkuriuis y guía 8.60: sellos/beso, Spectral Dress y Wizard addon. El requisito de nivel fue corregido. No es evidencia de recorrido funcional; faltan acciones/puertas del mapa y ejecución Astra, además de relog y persistencia.

En la misma revisión se cotejaron las otras dos ramas del NPC: Spectral Dress conserva el gate Explorer Society 48 y su permiso de puerta; Wizard addon mantiene etapas 5→6→7, solicita y consume 50 Holy Orchids (5922), otorga los dos addons de género y la misma achievement que la fuente. No encontré ramas posteriores a 8.60 en este handler.

Referencia: [The Queen of the Banshees Quest 8.60](https://tibia-wiki.com/8.60/en/quests/The_Queen_of_the_Banshees_Quest), que especifica nivel mínimo 60 para la secuencia del beso y teletransporte.

### Irmana: entrada de diálogo `hat` para Hat for the Sane

La guía 8.60 muestra que, después de que Eclesius entrega la misión, el jugador pregunta `hat`; Irmana explica que puede hacer tres modelos y pide elegir `dark hat`. Mateuz ya tenía el gate de etapa, la pregunta de materiales y una entrega segura del Hat for Eclesius (item 9127): primero intenta insertar la recompensa, y solo entonces consume 1 Minotaur Leather (5878), 2 Bat Wings (5894) y avanza la storage. Faltaba la palabra de entrada `hat`, por lo que el diálogo documentado quedaba sin respuesta salvo que el jugador adivinara `dark hat`. Añadí la selección y el recordatorio de que la misión de Eclesius necesita el modelo oscuro. También se mantiene fuera el trato de Threatened Dreams, posterior a 8.60.

**Estado:** adaptación estática de la rama NPC Hat for the Sane; Astra pendiente para entrada, selección, materiales, capacidad, persistencia/repetición y entrega final a Eclesius. Los servicios de Nobleman Outfit no se certifican aquí.

Referencia: [The Scatterbrained Sorcerer Quest 8.60](https://tibia-wiki.com/8.60/en/quests/The_Scatterbrained_Sorcerer_Quest), misión 1 y diálogo de Irmana. El item 9127 se cotejó en el catálogo Mateuz como Hat for Eclesius.

### Eclesius: inventario completo de tareas y misiones NPC 8.60

La página 8.60 define cinco tareas diarias y seis misiones. El RAR de Alkuriuis solo incluye `Eclesius.lua`, un stub del Hat for the Sane; no trae lógica para el resto de la cadena. Mateuz tiene las ramas NPC/acción estáticas de M1 y M2. Se añadió `eclesius-hat-mission-review.md` como desglose auditable del alcance que falta: daily sweep/polish/fish/exterminate/prevent, M3 Love Potion/Dwelves (Frodo y NPCs de varias ciudades, tres palancas), M4 Books of Many Colours, M5 A Drink to Remember (Frodo→trail→Xodet) y M6 The Unhappy Frog (Eloise/Bunny Bonecrusher, frog, counterspell y Alatar Lake). Se registraron las recompensas listadas en la guía 8.60 y se dejó explícito que las dependencias de mapa y la existencia/configuración de cada NPC todavía requieren reconciliación.

**Estado:** documentación y clasificación estática; no se añadió código para M3–M6 ni tareas porque el source de Alkuriuis no contiene su implementación y no se verificaron aún los NPCs/objetos/lever del mapa ni los scripts Mateuz contraparte. M1/M2 y la revisión de Irmana siguen como adaptación estática, Astra pendiente. Referencia: [The Scatterbrained Sorcerer Quest, 8.60](https://tibia-wiki.com/8.60/en/quests/The_Scatterbrained_Sorcerer_Quest).

### Jean Pierre: recompensa segura y mapeo de Carrot Cake

El helper de receta ahora valida ingredientes y agrega el plato final mediante `Game.createItem` + `player:addItemEx` antes de consumir materiales. Si el jugador no tiene capacidad/espacio, elimina el item temporal y devuelve fallo: no consume ingredientes ni actualiza cooldown, progreso o QuestLog. Los 14 platos usan IDs del catálogo Mateuz y se quitó el segundo `addItem` que duplicaba la entrega. La revisión por nombre encontró una discrepancia en Carrot Cake: Alkuriuis usa source ID 10000, pero en Mateuz 10000 es Solstice Tree; Carrot Cake es 9087. El handoff se corrigió a 9087.

**Estado:** adaptación estática del flujo de 14 recompensas; Astra no ejecutado. Cookbook I/II todavía requiere verificar las acciones de lectura y el acceso del mapa, así que Hot Cuisine sigue sin certificación completa.

Referencia histórica: [Hot Cuisine Quest 8.60](https://tibia-wiki.com/8.60/en/quests/Hot_Cuisine_Quest), que describe los 14 platos, repetición anual del curso y reutilización de cada receta cada 10 minutos.

### Jean Pierre: subtype de fluidos del catálogo Mateuz

Al comparar las 14 listas de ingredientes con el script fuente Alkuriuis, el diálogo y el catálogo Mateuz, encontré seis subtypes incorrectos en las recetas repetibles. `Player:getItemCount` y `Player:removeItem` comparan el subtype guardado del fluido, así que estos valores controlan tanto la validación como el consumo. Corregí las recetas 2, 4, 5, 7, 10 y 11: wine `15`, coconut milk `14`, milk `6` y mead `43`. Se conservan los valores correctos de beer `3` y water `1`. Los números son los `FluidTypes_t` del motor Mateuz; el índice visual del cliente no se usa como subtype del servidor.

Esto evita que el NPC rechace viales válidos o acepte el fluido equivocado en esas seis recetas. **Estado:** corrección estática de subtypes; falta confirmar en Astra cada vial lleno/vacío, consumo exacto, falta de capacidad/reintento y persistencia. La paridad de recompensas por receta y el acceso a ambos cookbooks siguen pendientes; Hot Cuisine no queda cerrada.

Evidencia de API: `src/luaplayer.cpp` pasa el argumento de subtype a `Player::getItemTypeCount`; `src/item.h`/`src/item.cpp` comparan el subtype del objeto con `getFluidType()`. Catálogo de fluidos: `src/const.h`, `FluidTypes_t` y `clientToServerFluidMap`. Referencia: [Hot Cuisine Quest 8.60](https://tibia-wiki.com/8.60/en/quests/Hot_Cuisine_Quest).

### Jerom y Chief Grarkharok: Troll Sabotage 8.60

Cotejé las ramas NPC Mateuz con el recorrido marcado Update 8.60. Jerom ofrece la misión con `mission` → `yes` y escribe etapa 1. Chief Grarkharok requiere esa etapa; la negociación `kill` → `lady` → confirmación → nombre entrega Jerom's Family Necklace (7754) si cabe y avanza a etapa 2. De regreso, `mission` entrega Elvenhair Rope (646), consume el collar y cierra en etapa 3. Si ya no se conserva el collar, paga 200 gp; el callback solo avanza a etapa 3 cuando una de esas recompensas se pudo entregar. Los IDs 7754 y 646 se verificaron por nombre en el catálogo Mateuz. La rama Threatened Dreams de Grarkharok ya fue retirada: corresponde a contenido 11.40 y no pertenece a este corte.

La guía 8.60 especifica Helmet of the Deep o Depth Galea para el paso submarino y Boots of Haste para el salto. El MoveEvent Mateuz valida misión activa, equipo y sentido de entrada, conserva la posición si no se cumple el requisito y permite las variantes de casco cuyos IDs del catálogo nombran Helmet of the Deep/Depth Galea. Esto es cotejo estático; Astra aún debe verificar aparición, secuencia NPC, reward con/sin collar, inventario lleno, persistencia, natación y salto con/sin equipo. No se modificó el mapa ni se presenta la ruta como runtime probada.

Referencia: [Troll Sabotage Quest, snapshot 8.60](https://tibia-wiki.com/8.60/de/quests/Troll_Sabotage_Quest), que registra la conversación, retorno por `mission`, recompensa alternativa de 200 gp y requisitos del recorrido.

### Budrik: contadores de To Outfox a Fox

La revisión del handler mostró que Budrik reiniciaba `MinotaurCount` y esperaba 5,000 muertes, pero no había ningún escritor para ese contador; tampoco había una transición de muerte del Horned Fox a `FoxCount`/`BudrikMinos=2`. Añadí `data/scripts/creaturescripts/others/killing_in_the_name_of_budrik.lua`, un MonsterEvent acotado a jugadores con el flag clásico de unión y la etapa de Budrik correspondiente. Cuenta Minotaur, Archer, Guard y Mage en el total y en sus subcontadores; limita el total a 5,000. Una muerte de The Horned Fox solo registra una vez FoxCount=1 y BudrikMinos=2. La rama final del NPC ya reporta esa etapa y la cierra en 3. Los participantes se obtienen de killer, most-damage y el damage map, incluyendo dueño de summon.

**Estado:** la pieza faltante del contador ahora está implementada estáticamente; no ejecuté Astra. El mapa todavía requiere comprobar que el acceso/raid de Horned Fox y el marcador que Budrik promete estén correctamente configurados. Tampoco se certifica la funcionalidad global de Killing in the Name Of: este evento cubre solo la misión Minotaur de Budrik y no toca las otras tablas/tareas ni Paw & Fur posterior a 8.60.

### Budrik: handoff del Mining Helmet sin pérdida por capacidad

El reporte de To Outfox a Fox comprobaba que el personaje tuviera el Mining Helmet (Mateuz 139), lo consumía y luego intentaba añadir el repuesto (875) sin revisar el resultado. Cambié el orden para crear y entregar primero el repuesto con `Game.createItem`/`player:addItemEx`; si no cabe, elimina el objeto temporal, conserva el casco requerido, no avanza `Questline` y permite reintentar. Tras una entrega exitosa consume el casco requerido, avanza 1→2 y responde el diálogo. Ambos IDs corresponden a Mining Helmet en el catálogo `data/items/items.xml`.

**Estado:** corrección estática del intercambio; no se ejecutó Astra. Falta comprobar el handoff con y sin Mining Helmet, capacidad/espacio insuficiente, persistencia del estado y el mapa del escondite/marcador del Horned Fox. No se presenta la misión como funcionalmente concluida.

### A Dead Bureaucrat: cerrar el bypass y limitar las vocaciones al corte 8.60

Al reabrir los cuatro handlers para cotejar la secuencia encontré que aún conservaban una rama residual `bribe` que cobraba 10,000 gp y escribía directamente `ThronePumin=9`. El tracker anterior afirmaba que ya se había eliminado, pero el código contradecía esa nota. Quité la ruta de soborno de Bureaucrats 1–4 y su salto directo al estado final; se conserva la escritura legítima 8→9 después del último formulario. El acceso vuelve a depender de la cadena compartida: 356 → 287 → 411 → 145 → 356 → permiso. También retiré la respuesta de Monk del formulario 4. Monk es posterior al corte (Update 15.00, 2025), y los dos handlers que interpolan la respuesta ahora rechazan de forma controlada cualquier vocación sin entrada clásica en su tabla, sin generar texto `nil` ni avanzar storage.

La lectura estática contra el walkthrough 8.60 confirma la secuencia de diálogo: Bureaucrat 1 da el encargo; el 4 bloquea Form 356 hasta tener Form 145; el 3 condiciona Form 145 a Form 411; el 1 habilita Form 287 tras contestar `no` a si ya se tiene; el 2 lo concede; y 411/145/356 cierran el trámite antes del acceso. El `bribe` no forma parte del walkthrough. No se modificó el mapa y no se probó el diálogo ni la puerta en Astra; estado sigue pendiente de runtime.

Referencias: [The Pits of Inferno Quest 8.60, misión de Pumin](https://tibia-wiki.com/8.60/en/quests/The_Pits_of_Inferno_Quest); [CipSoft, lanzamiento del Monk](https://www.cipsoft.com/en/press/press-releases/380-tibia-release-monk), 8 de abril de 2025.

### Hugo: Beggar Outfit base mission and Postman handoff

Revisé la rama completa de Hugo para Beggar Outfit contra el snapshot 8.60. Premium + `outfit` inicia el diálogo; con dos `yes` se fija etapa 1. Las entregas ordenadas aceptan 20 Brown Pieces of Cloth (5913), 50 Minotaur Leathers (5878), 10 Bat Wings (5894) y 30 Heaven Blossoms (5921); cada `yes` consume el lote requerido y avanza una etapa, y una cantidad insuficiente no la avanza. El último hand-in fija la hora de entrega a 24 horas reales. Al vencer, `outfit` + `yes` entrega las dos formas base (looktypes 153/157) y fija estado 6. IDs/nombres se cotejaron en `items.xml` y los looktypes en `outfits.xml`.

Encontré un límite de reloj: el handler solo habilitaba reclamar cuando `timer < os.time()`. Si el jugador consultaba justo en el segundo exacto de vencimiento, ninguna rama respondía. Cambié la condición a `timer <= os.time()`, que permite reclamar en cuanto se cumplen las 24 horas descritas por la guía. No cambié cantidades ni cooldown histórico.

La rama de Hugo para Postman Mission 06 conserva sus handoffs 1→2 y 11→12, cotejados en la revisión previa. **Estado:** ambas ramas de Hugo cotejadas estáticamente; no es certificación Astra. El flujo de Simon the Beggar (addon 1/2) es parte del arco completo y sigue siendo una revisión enlazada separada, al igual que el ciclo/relogin de la espera y la aparición real del NPC en Astra.

Referencia histórica: [Beggar Outfits Quest, snapshot 8.60](https://tibia-wiki.com/8.60/en/quests/Beggar_Outfits_Quest), que especifica los cuatro materiales, sus cantidades, el orden, el regreso tras 24 horas reales y la entrega de la forma base.

### Simon the Beggar: entrada femenina y addons del Beggar Outfit

La secuencia 8.60 da entradas distintas para comenzar el primer addon: el hombre dice `outfit`, la mujer `beard`; ambos deben tener Beggar Outfit base. Mateuz solo respondía a `beard` para hombres, así que la conversación femenina documentada quedaba sin iniciar. Restauré `beard` para mujer en estado 6 y limité el alias `outfit` de esa primera pregunta al flujo masculino. La respuesta `yes` existente sigue bifurcando correctamente: hombre obtiene la promesa de Instabeard; mujer la oferta Gypsy Dress.

Cotejé el resto de las entregas: el hombre entrega 100 Ape Fur (5883) y 20,000 gp, vuelve a iniciar el timer real de cinco días al hablar de `beard`, y reclama addon 1 por `addon` al vencer; la mujer reclama Gypsy Dress addon 1 sin demora tras la misma entrega. Ambos pasan a estado 10. Luego Simon inicia la misión del staff; el item Mateuz 6107 se consume y otorga addon 2. El catálogo confirma Ape Fur 5883, Staff 6107 y Beggar looktypes 153/157. La ruta mantiene el gate Premium y el estado impide repetir pagos/recompensas.

**Estado:** adaptación estática de diálogo y handoffs NPC contrastados con la guía; Astra pendiente para género, conversación, dinero de inventario/banco, consumo, timer tras relog, aparición/recogida del staff de Edron y no duplicación de addons.

Referencia histórica: [Beggar Outfits Quest, snapshot 8.60](https://tibia-wiki.com/8.60/en/quests/Beggar_Outfits_Quest), pasos 2–3 de las misiones Beard/Dress y Staff.

**Corrección estática de secuencia:** al volver a cotejar el script ejecutable con los pasos completos, el diálogo oficial es `ape fur` y el jugador debe estar en etapa 7 (tras aceptar el trato), no en etapa 6. Corregí ambos guards, tanto al abrir el handoff como al confirmar el pago. El estado no se avanza sin 100 unidades y 20,000 gp. Esto corrige un bloqueo introducido durante la revisión; no es una prueba runtime.

### Tehlim: handoff NPC de Royal Rescue

Cotejé el segmento NPC de Tehlim con los escritores/lectores del mismo arco en Emperor Rehal, Rehon y Xorlosh. Emperor inicia Royal Rescue en 1 después de concluir Justice for All; Tehlim acepta la orden solo entre 1 y 5 y al confirmar fija 6; Rehon consume la llave 9172 únicamente en etapa 6 y avanza a 7; Emperor entrega Dwarven Legs (3398) al confirmar en 7 y cierra en 8, reintentable si falta capacidad. Xorlosh mantiene sus diálogos del libro/equipo mientras etapa 1 está activa. La progresión NPC y su orden de storages son coherentes estáticamente. No cambié scripts: faltan validar generación/obtención de la llave, la prisión, salida, relog y recompensa en Astra; tampoco queda certificada la ruta física del mapa.

**Estado:** handoffs NPC de Royal Rescue cotejados estáticamente; ruta y ejecución Astra pendientes.

### Zalamon: Children of the Revolution + Wrath of the Emperor

Revisé las ramas NPC contra las guías históricas 8.60 y los handoffs de `TheNewFrontier`, `Ztiss` y `Chrak`. **Ambas quests caben en el corte:** Children of the Revolution es Update 8.54; Wrath of the Emperor es Update 8.60. La guía de Children exige terminar New Frontier Mission 08; Mateuz registra ese cierre en `TheNewFrontier.Questline == 24` desde Ztiss. Zalamon antes iniciaba el arco con Children questline vacío sin revisar el requisito, así que ahora lo comprueba al abrir y confirma de nuevo antes de fijar la etapa 1.

También hice recuperables las entregas que podían fijar storage aunque el item no cupiera: Tome of Knowledge (10217), Serpent Crest (10199), Marked Crate (11328) y Flask of Plant Poison (11364). Las entradas/recompensas se insertan primero con `addItemEx`; si falla, se conserva la etapa de misión para reintentar. Las tres Nails (953) y Wood (5901) solo se consumen cuando la caja se pudo entregar. Si faltan materiales, Zalamon ahora explica exactamente cuáles necesita. No modifiqué mapa ni acciones.

La rama NPC sigue cruzando acciones de mapa para Tactical Map/document, rice poison, tres edificios, símbolos/lever, portal, Lion's Den, Keeper y piezas del sceptre. El script NPC revisado estáticamente no confirma esas mecánicas físicas ni la ubicación de spawns/objetos. **Estado:** adaptación/revisión estática de Zalamon; mapa y ejecución end-to-end en Astra pendientes.

Referencias: [Children of the Revolution, 8.60](https://tibia-wiki.com/8.60/en/quests/Children_of_the_Revolution_Quest) y [Wrath of the Emperor, 8.60](https://tibia-wiki.com/8.60/en/quests/Wrath_of_the_Emperor_Quest). La guía registra el prerequisito Mission 08 para Children, y el flujo de la caja y el matraz de veneno para las etapas iniciales de Wrath.

### Skjaar: Noble Armor Quest key handoff

La guía histórica 8.60 confirma el pago de 1,000 gp, el orden `redips` → `7` → `black` y el `yes` final para Copper Key 3142. En Mateuz el item de servidor es Copper Key 2970; Skjaar le asigna ActionID 3142, que es el identificador que debe coincidir con la puerta. Cambié la entrega a `addItemEx`: si no cabe, el diálogo queda en el último paso y se puede reintentar sin repetir examen ni pago; cuando entrega la llave correctamente, cierra el tema para evitar que el mismo `yes` otorgue más llaves gratis. No añadí storage de recompensa única: repetir el examen y pagar de nuevo permanece posible, coherente con que la ficha no establece bloqueo de repetición.

**Estado:** diálogo, requisito económico, respuestas e item/action ID revisados estáticamente; puerta de la cripta, gate de nivel 35, cofres y recorrido Astra pendientes.

Referencia: [Noble Armor Quest, snapshot 8.60](https://tibia-wiki.com/8.60/en/quests/Noble_Armor_Quest), diálogo de Skjaar e ID de la Copper Key.

### Captain Seagull: rutas de Ab'Dendriel

Reconcilié el archivo fuente de Alkuriuis con Mateuz y los requisitos históricos de viaje. Quedaron las rutas de 8.60 a Thais (130 gp), Carlin (80), Edron (70), Venore (90) y Yalahar (160, sujeto al progreso de Sea Routes Around Yalahar). No añadí Gray Island ni Travora, que son posteriores al corte. El original de Alkuriuis registra `port hope` como viaje y también agrega un rechazo para el mismo keyword; Mateuz conserva el rechazo explícito. La lista de destinos de Captain Seagull tampoco muestra Port Hope. Por ese conflicto no restauro esa ruta sin evidencia histórica más directa.

Restauré `premium = true` en la confirmación del viaje. La nota oficial de CipSoft de octubre de 2024 explica que el viaje en barco entre ciudades free se habilitó entonces para Free Accounts; por tanto, en la época 8.60 los pasajes eran Premium. Corregí el typo `WWhere` en la respuesta a `passage`. **Estado:** revisión estática cerrada; falta Astra para verificar los cinco landings, costo y descuento Postman, bloqueo Premium y acceso de Yalahar.

Referencias: [código fuente Alkuriuis](https://github.com/Javiieer/RealMap-Global-860-darktibia/blob/main/data/npc/scripts/Captain%20Seagull.lua), [Captain Seagull](https://tibia.fandom.com/wiki/Captain_Seagull) y [anuncio oficial Free Account Expansion](https://www.tibia.com/news/?id=8076&subtopic=newsarchive).


### Uzgod: Explorer Society, Obsidian Knife y Crimson Sword

Revisé los tres intercambios de misión de Uzgod en el código Mateuz y contrasté el flujo de la Dwarven Pickaxe con la guía de The Explorer Society para 8.60. La cadena de la broche queda en este orden: aceptar el encargo de la sociedad, hablar de `pickaxe`, aceptar las dos confirmaciones, entregar `Family Brooch` y reclamar `Dwarven Pickaxe`. Si el personaje no tiene espacio al reclamar, el estado no avanza y puede volver a intentarlo. La broche no se entrega cuando falta el objeto.

En el cambio de `Piece of Draconian Steel` + `Obsidian Lance` por `Obsidian Knife`, la recompensa ahora se entrega antes de consumir materiales y registrar la misión; si no cabe, los objetos y el estado se conservan. Para la Mission 05 de The Travelling Trader, el Crimson Sword exige tres `Iron Ore` y 250 gp; ahora la falta de espacio no consume materiales ni dinero y el estado no se completa antes de obtener el arma.

Ajusté el catálogo de Uzgod a la lista de la ficha histórica 8.60: retiré ofertas de quivers, exercise weapons y armas Monk, corregí la venta de Halberd de 310 a 400 gp y añadí las compras de Orcish Axe, Small Axe y Studded Club que faltaban. Los IDs de los objetos de las misiones se cotejaron con `data/items/items.xml`. **Estado:** revisión estática de las ramas de misión y catálogo cerrada; no hubo ejecución en Astra. Falta validar los diálogos exactos, entrega normal y con capacidad llena, cobros, consumos, storages, repetición y tienda en Astra; también comprobar el mapa por separado.

Referencias: [The Explorer Society Quest, snapshot 8.60](https://tibia-wiki.com/8.60/en/quests/The_Explorer_Society_Quest), [Uzgod, ficha 8.60](https://tibia-wiki.com/8.60/en/Npcs/Uzgod), [Crimson Sword (Uzgod)](https://tibia.fandom.com/wiki/Crimson_Sword_%28Uzgod%29).

### Ruprecht: Navidad 8.60, intercambio de bolsa y catálogo de tokens

La ficha histórica de Ruprecht para 8.60 registra la compra de un Christmas Token por una Christmas Present Bag y ocho premios: Gingerbreadman (1 token), Gingerbread Recipe (10), Jewel Case (25), Santa Hat (50), Santa Backpack (75), Santa Doll (100), Snowman Doll (150) y Santa Teddy (500). Dejé solo esas ocho ofertas en Mateuz y conservé el cambio de bolsa. Quité del diálogo Christmas Cookie Tray, Snow Flake Tapestry, Snow Globe y las figuras navideñas agregadas después; así el comando `offers` ya no invita a hacer intercambios fuera del corte 8.60.

Corregí dos IDs del catálogo: `gingerbread recipe` entregaba el item Mateuz 174 (parchment), ahora usa 6522; `jewel case` usaba 7527, ahora usa el Jewel Case clásico 6104. Contrasté las identidades con `data/items/items.xml`. La compra ahora valida y consume el costo exacto; si falta espacio para el premio, intenta devolver los tokens y deja un mensaje de reintento. El handoff de la bolsa también revierte su consumo si no puede guardar el token. `no` cancela el intercambio y limpia el tema. No añadí storages: el trueque sigue siendo repetible, como corresponde a una tienda de evento.

**Estado:** catálogo y handoffs adaptados estáticamente a 8.60. Sin prueba Astra; falta validar intercambio de bolsa, cada precio, falta de tokens, mochila/capacidad llena, cancelación, repetición y disponibilidad del NPC en el periodo del evento. El inventario de mapa registra un spawn (31953, 31718, 7), pero el handler no controla por sí mismo el calendario de Navidad.

Referencias: [Ruprecht, ficha histórica 8.60](https://tibia-wiki.com/8.60/es/Npcs/Ruprecht) (tabla de nueve intercambios); [Winter Updates](https://tibia.fandom.com/wiki/Winter_Updates) y [Update 10.31](https://tibia.fandom.com/wiki/Updates/10.31) (adiciones posteriores al catálogo). Para los IDs Mateuz, `data/items/items.xml` confirma Gingerbread Recipe 6522, Jewel Case 6104, Santa Token 6526 y Christmas Present Bag 6496.

### Captain Sinbeard: revisión de Travora (seguimiento)

La referencia 8.60 confirma que Travora ya existía (introducida en 8.53), y una tabla de rutas actual asocia Ankrahmun → Travora con Captain Sinbeard por 1.000 gp. Eso no basta para portar el viaje al corte 8.60: el script Alkuriuis y el handler Mateuz no implementan la ruta, y el `OTMap-spawn.xml` Mateuz registra Captain Tiberius en `(0, 0, 6)`, sin una llegada utilizable que permita inferir el destino. No inventé coordenadas ni agregué un teleport. Siguiente evidencia necesaria: identificar en el OTBM ClientID la casilla de desembarco de Travora y confirmar tarifa/discount del periodo 8.60; después validar salida y regreso en Astra.

**Estado:** investigación estática ampliada; ruta aún no adaptada ni probada. La tarifa de 1.000 gp es una referencia de rutas actual, no una confirmación histórica independiente para el corte 8.60.

Referencias: [Travora, ficha 8.60](https://tibia-wiki.com/8.60/es/Locations/Travora) (existencia y alta en 8.53); [tabla de rutas de transporte](https://tibia.gg/en/wiki/transport-routes) (tarifa actual de 1.000 gp y asignación a Sinbeard); [Captain Sinbeard, ficha actual](https://tibia.gg/en/wiki/captain-sinbeard).

### Captain Sinbeard follow-up: rutas clásicas y carga de Scarab Cheese (revisión estática)

Volví a comparar los dos handlers completos. Las seis rutas clásicas de Alkuriuis y Mateuz conservan nombres, precios (Edron 160, Venore 150, Port Hope 80, Liberty Bay 90, Darashia 100, Yalahar 230), posiciones de llegada, descuento Postman y la misma condición de Searoutes para Yalahar. El bloqueo de viaje con Scarab Cheese de Mateuz coincide con el requisito de la Wednesday mission de The Travelling Trader: la guía 8.60 indica que no se puede usar barco al cargar el queso y hay que caminar desde Ankrahmun a Port Hope. Alkuriuis omitía esa protección.

El segmento Travora sigue abierto: aparece en la lista de conversación Mateuz, pero no se registra un handler de transporte en ninguno de los dos paquetes. Su existencia desde 8.53 y la tarifa actual no demuestran por sí solas que la ruta de 1.000 gp estuviera disponible en el Tibia 8.60 histórico. No añadí coordenadas ni un destino inventado. Ver matriz y alcance en [`Captain Sinbeard — rutas clásicas`](captain-sinbeard-review.md).

**Estado:** seis rutas clásicas conciliadas estáticamente; Travora no resuelta; sin ejecución Astra. Falta validar en runtime las tarifas reales, Postman, bloqueo con queso, el gate Yalahar y los tiles de llegada.


### Zoltan: The Paradox Tower y addon del sombrero de Ferumbras

Cerré la revisión estática de Zoltan. Conservé las referencias de lore de The Paradox Tower y el catálogo de hechizos clásico. En el intercambio de `Ferumbras' Hat`, la guía 8.60 establece el segundo addon del Mage masculino; el espejo femenino del Summoner se otorga junto con él. El diálogo ahora responde claramente si el personaje no es masculino, ya posee el addon, no tiene el sombrero o rechaza la oferta; consume una sola pieza del sombrero y cierra el tema de diálogo al resolver cada caso.

Contrasté también la cadena de Myra que enlaza el otro premio de Mage/Summoner: las nueve entregas y cantidades (70 Bat Wings, 20 Red Pieces of Cloth, 40 Ape Fur, 35 Holy Orchids, 10 Spools of Yarn, 60 Lizard Scales, 40 Red Dragon Scales, 15 Magic Sulphur y 30 Vampire Dust) corresponden al catálogo 8.60; el ID 5881 de Mateuz es `lizard scale`. No se encontró una rama de quest posterior a 8.60 en Zoltan. **Estado:** revisión estática cerrada; sin ejecución en Astra. Pendiente comprobar ambos sexos, hat ausente/duplicado, aceptación/rechazo, addon persistente, nueve hand-ins de Myra, storages y hechizos.

Referencias: [Mage outfit, snapshot 8.60](https://tibia-wiki.com/8.60/es/Outfits/Mage), [Mage Outfits Quest, snapshot 8.0](https://tibia-wiki.com/8.0/en/quests/Mage_Outfits_Quest).

### Trisha y Cornelia: Warrior Outfit, addon 1 (8.60)

Contrasté los handlers Mateuz y Alkuriuis y la guía 8.60. Trisha procesa en orden Hardened Bones ×100 (Mateuz 5925), Turtle Shell ×100 (5899), Spirit Container/Fighting Spirit ×1 (5884) y Dragon Claw ×1 (5919). La storage progresa únicamente tras la entrega del requisito activo; un intento sin los objetos conserva estado y objetos. Al cerrar en etapa 5, Cornelia inicia la producción del addon. El source guarda un tiempo real de una hora para personajes femeninos y dos para masculinos; Mateuz conserva esa bifurcación. Ajusté el comparador para que la recompensa quede disponible al alcanzar el segundo exacto del plazo, no un segundo después. Cornelia otorga addon 1 de los dos looktypes y avanza a etapa 7, evitando re-pago.

**Estado:** adaptación estática revisada, Astra pendiente. Falta probar los cuatro turn-ins en orden y fuera de orden, materiales insuficientes, relog durante el plazo, ambos plazos y sexos, persistencia del addon y rechazo de repetición. No afirmo validación de runtime.

Referencias: [Warrior Outfits Quest 8.60](https://tibia-wiki.com/8.60/en/quests/Warrior_Outfits_Quest), [Warrior Outfits Quest 8.0, plazos por sexo](https://tibia-wiki.com/8.0/en/quests/Warrior_Outfits_Quest).

### Uzon: Postman Mission 1 y rutas de tapete

Conservé la transición de The Postman Missions: al confirmar el viaje Femor Hills → Edron, Uzon avanza `Mission01` de 2 a 3, tal como hace el script de Alkuriuis. El orden de ruta y tarifa de 60 gp coincide con la guía snapshot 8.60. Retiré únicamente el destino Issavi del handler Mateuz y de la lista de destinos: esa ciudad no corresponde al alcance histórico 8.60. Se mantienen Eclipse (Inquisition), Farmine/Zao (New Frontier), Edron, Darashia/Darama, Svargrond y Kazordoon; las rutas y el costo 70 gp a Kazordoon requieren recorrido Astra.

**Estado:** revisión estática parcial, Astra pendiente. La comparación del gate Farmine deja un detalle para resolver antes de cierre: Alkuriuis usa `Mission10 != 1`, Mateuz `Mission10[1] != 2`; falta cotejar el significado del storage y su momento de acceso contra el flujo completo New Frontier 8.60. No se certifican NPCs destinos ni travel payment/discount aquí.

Referencias: [Postman Missions 8.60](https://tibia-wiki.com/8.60/en/quests/The_Postman_Missions_Quest), [New Frontier 8.60](https://tibia-wiki.com/8.60/en/quests/The_New_Frontier_Quest), [Uzon source Alkuriuis](https://github.com/Javiieer/RealMap-Global-860-darktibia/blob/main/data/npc/scripts/Uzon.lua).

#### Uzon follow-up: equivalencia del acceso a Farmine

Cerré la diferencia del gate Farmine con evidencia del propio flujo completo de New Frontier: Alkuriuis `Ongulf.lua` termina New Horizons con `Mission10 = 1`, y Alkuriuis Uzon permite la ruta solo cuando esa condición se cumple. Mateuz `Ongulf.lua` registra el mismo cierre con `Mission10[1] = 2`, y Uzon permite Farmine solo con ese valor. Son estados distintos de implementación para la misma finalización; no cambié el gate. La ruta queda alineada estáticamente. Astra sigue pendiente para comprobar conversación, tarifa/descuento, pago, landing y etapa Postman.

Referencia histórica: [The New Frontier Quest 8.60](https://tibia-wiki.com/8.60/en/quests/The_New_Frontier_Quest).

### The Bone Master y The Dream Master: facción, rangos y documentos (8.60)

Revisé ambos handlers Mateuz contra Alkuriuis y las fichas 8.60 de Brotherhood/Nightmare Outfits. La facción es excluyente. Los ascensos exigen y consumen 500, 1.000 adicionales y 1.500 adicionales de Demonic Essence; al llegar a Death Dealer/Dreamer se entrega respectivamente el Necromancer Shield de Mateuz (6432) o el Nightmare Shield (6390). Cambié ese hand-in para reservar primero el escudo y consumir las esencias solo si la recompensa cabe, dejando el intento reintentable por capacidad.

Retiré los documentos 768–770 de los hand-ins NPC: la guía 8.60 indica que se obtienen al completar las misiones hasta la 7 y que outfit/addons se desbloquean usando el documento correspondiente después del rango exigido. También moví la escritura de acceso Knightwatch desde la adhesión inicial al rango final. Quité `Nightmare Walker` y `Skull and Bones`: ambos se añadieron en 8.62, fuera del corte 8.60. Se conservan los logros clásicos de adhesión y rango final.

**Estado:** adaptación estática de las ramas NPC revisada; sin prueba Astra. La creación/uso de documentos, sus tiles del mapa y la persistencia de outfits siguen pendientes como mecánicas separadas; no encontré en `data/` un handler Mateuz para documentos 768–770 durante esta revisión. No marco la cadena completa como funcional hasta localizar o portar esa parte y probar los hand-ins en Astra.

Referencias: [Brotherhood Outfits Quest 8.60](https://tibia-wiki.com/8.60/en/quests/Brotherhood_Outfits_Quest), [Nightmare Outfits Quest 8.60](https://tibia-wiki.com/8.60/en/quests/Nightmare_Outfits_Quest), [Dreamer's Challenge Quest 8.0](https://tibia-wiki.com/8.0/en/quests/Dreamers_Challenge_Quest), [Skull and Bones history](https://tibia-wiki.com/8.60/en/Achievements/Skull_and_Bones), [Nightmare Walker history](https://tibia.gg/en/wiki/nightmare-walker).

### Kevin: The Postman Missions 01-10 (revisión estática NPC)

Cerré la comparación estática de Kevin contra la versión fuente Alkuriuis y la guía histórica 8.60. El flujo de diálogo conserva sus diez misiones y la promoción por rangos. Revisé las recompensas de Bill (3216), Post Officer's Hat (3576), Post Horn (2957) y la carta para Markwin (3220); los IDs coinciden con los nombres Mateuz en `data/items/items.xml`. Ajusté esos cuatro hand-ins para crear el objeto con `canDropOnMap=false` y solo actualizar storage tras una entrega exitosa. Así no se avanza ni se deja la recompensa tirada al suelo si falta espacio, y se puede reintentar desde el tema activo. Revisé también el conteo conjunto de los dos IDs de huesos Mateuz y el consumo de 20.

La revisión cubre el handler de Kevin, no certifica los 10 tramos en juego. Quedan Astra para capacidad insuficiente, reintento, rangos, storages y repetición; y verificar mapa/acciones: rutas de barco/tapete/steam boat, buzón de Folda, regalo de Dermot, Noodles y muestras, seis medidas, cuerpo de Waldo, Letterbag/mailbox de Vega, Markwin y buzones reales. Los NPC externos y acciones/objetos de mapa pueden bloquear la cadena aunque Kevin esté correcto.

Referencias: [The Postman Missions Quest, snapshot 8.60](https://tibia-wiki.com/8.60/en/quests/The_Postman_Missions_Quest) (diez misiones, secuencia de rangos, requisitos, destinos y recompensas); [Kevin de Alkuriuis](https://github.com/Javiieer/RealMap-Global-860-darktibia/blob/main/data/npc/scripts/Kevin.lua). **Estado: revisión estática de Kevin; Astra y mapa sin verificar.**

### The Orc King: Gemmed Lamp y cookie de What a Foolish Quest

Revisé las ramas compartidas con The Djinn War y What a Foolish Quest contra Alkuriuis y los catálogos de items de ambos datapacks. La Gemmed Lamp fuente 2344 corresponde por nombre a Mateuz 3231; la Exploding Cookie fuente 8111 corresponde a Mateuz 130. Encontré que el target fijaba `DoorToLamp` y `RecievedLamp` antes de entregar la lámpara. Ahora la entrega se intenta primero con `addItem(3231, 1, false)`; si no cabe, mantiene el tema para reintentar con `Malor` y no abre el acceso ni consume la recompensa. Al entregar correctamente, conserva los storages de la facción seleccionada. La rama cookie sigue limitada a What a Foolish Quest Questline 31, consume la cookie al aceptar, registra una sola entrega y mantiene el logro al completar la décima.

**Estado:** corrección y revisión estática del NPC; no probé en Astra. Pendiente validar las dos facciones, item lleno/reintento, acceso y recompensa única, además del diálogo de cookie, consumo y logro. Esto no valida los cofres, puertas ni el recorrido físico del Djinn War.

Referencias: [Djinn War Efreet 8.60](https://tibia-wiki.com/8.60/en/quests/The_Djinn_War_Efreet_Faction), [Djinn War Marid 8.60](https://tibia-wiki.com/8.60/en/quests/The_Djinn_War_Marid_Faction), [What a Foolish Quest 8.60](https://tibia-wiki.com/8.60/en/quests/What_a_Foolish_Quest); scripts Alkuriuis y `items.xml` Mateuz/fuente.


### Cranky Lizard Crone follow-up: corrigió el estado de los addons (revisión estática, 2026-12-11)

Al reabrir el handler encontré que ambos callbacks de Wayfarer consultaban `Storage.WayfarerOutfit`, símbolo que no existe en el datapack Mateuz. Eso podía causar un error de comparación con `nil`; por tanto, el registro anterior que los describía como handoffs independientes no era suficiente para considerarlos correctos. Reemplacé esas lecturas por el estado persistente `Player:hasOutfit(lookType, addon)`, gateando ambos addons hasta completar The Spirit Will Get You. Verifiqué en el binding C++ Mateuz que `hasOutfit` recibe el looktype y addon y que `addOutfitAddon` está disponible. El callback consume Old Cape 11701 para addon 1 o Sedge Hat 11700 para addon 2 solo cuando el jugador aún no tiene ese addon; los nombres de ambos IDs y Faded Last Will 11544 coinciden con `data/items/items.xml`.

La guía snapshot 8.60 confirma que se requieren las tres Faded Last Wills tras aceptar Wrath of the Emperor, y que completar The Spirit Will Get You habilita los dos handoffs: Old Cape para addon 1 y Sedge Hat para addon 2. Referencias: [The Spirit Will Get You 8.60](https://tibia-wiki.com/8.60/en/quests/The_Spirit_Will_Get_You_Quest), [Wayfarer Outfits 8.60](https://tibia-wiki.com/8.60/en/quests/Wayfarer_Outfits_Quest).

**Estado:** corrección estática del handler, sin ejecución Astra. La misión sigue parcial: el escaneo de ambas instancias de mapa no localizó los contenedores ni las Faded Last Wills en la región revisada; faltan confirmar las tres posiciones/recompensas, revisar visualmente el área y probar el diálogo, los gates, consumos, almacenamiento, recompensa, addon, repetición y ruta con personaje normal. No se editaron mapa ni servidor en ejecución.


### Storkus follow-up: Vampire Hunter final achievement (8.60, static review, 2026-12-11)

Comparé `storkus.lua` con la guía de Vampire Hunter 8.60 y el registro de candidato. Las entregas incrementales son 1, 4, 5, 10, 30 y 50 Vampire Lord Tokens (100 acumulados); las experiencias previstas son 1k, 5k, 10k, 20k, 50k y 100k. El último rango crea y entrega la Vampire Doll antes de consumir los 50 tokens y antes de escribir el rango/acceso, permitiendo reintentar si no cabe. Encontré que faltaba el logro `Razing!` al completar el rango final; añadí `player:addAchievement("Razing!")` después de la entrega, XP y persistencia de rango/acceso. Verifiqué que el logro está declarado en `data/lib/core/achievements.lua`.

El snapshot 8.60 confirma que la cadena requiere terminar las misiones 1–3 de Inquisition, entregar los tokens requeridos todos juntos por rango, y que los 100 tokens completan el rango Razing con Vampire Doll, acceso a Blood Skull y achievement. Referencias: [Vampire Hunter Quest 8.60](https://tibia-wiki.com/8.60/en/quests/Vampire_Hunter_Quest), [The Inquisition Quest 8.60](https://tibia-wiki.com/8.60/en/quests/The_Inquisition_Quest), [Razing! 8.60](https://tibia-wiki.com/8.60/en/Achievements/Razing).

### Storkus: cruce del acceso Blood Skull con el OTBM activo

Revisé en modo lectura el mapa configurado en `config.lua`: `data/world/OTMap-ClientID.otbm`, SHA-256 `FF8A454A8228800C69440ECA08805149844ACC306CE7AA219D5AA13BC36DAD89`. El indexador produjo 2,382 objetos con AID/UID. El storage dinámico `Storage.Quest.U8_2.VampireHunterQuest.Door` se resuelve a `1441887283`; no existe ningún objeto con ese AID en el OTBM. El storage, por tanto, no conecta por sí solo el rango final de Storkus con una puerta del mapa actual.

La guía histórica coloca el acceso Blood Skull en la parte baja del Castillo Vengoth cerca de `(32952,31462,9)`. En el OTBM hay una puerta candidata cercana `(32953,31460,9)`, Client ID 8263 y AID 1150. `data/lib/core/doors.lua` la clasifica como Level Door y `actionids.lua` define `levelDoor=1000`, por lo que 1150 exige nivel 150; no es evidencia de que el rango de Vampire Hunter abra esa puerta. No alteré el mapa ni inventé una transición. Sigue pendiente confirmar en NexaMap el umbral exacto de la sala de Blood Skull y asignar, con respaldo del mapa, un AID numérico compatible con el OTBM y comprobado por el script de puerta.

**Estado:** evidencia de mapa identificada; gate Blood Skull no enlazado/confirmado. Las recompensas del NPC no se declaran plenamente funcionales hasta revisar el acceso, el item Blood Skull y el retorno en Astra. Fuente de mecánica: [Vampire Hunter Quest 8.60](https://tibia-wiki.com/8.60/en/quests/Vampire_Hunter_Quest); ubicación citada por [TibiaWiki Brasil](https://www.tibiawiki.com.br/wiki/Vampire_Hunter_Quest).

**Estado:** corrección estática, Astra pendiente. No se cambió el mapa. Debe verificarse que Henricus habilite la conversación después de Mission 3, el conteo 20 Vampire Dust, la entrega del Ring of the Count, cada umbral de tokens, la reintento con inventario lleno, el logro solo al final, el storage/puerta real, questlog y repetición.


### Haroun y Yaman: intercambios clásicos de Djinn y tienda 8.60

Cotejé ambos handlers Mateuz con los candidatos Alkuriuis y el snapshot 8.60. Los cuatro intercambios clásicos de ambos NPCs coinciden en cantidades y objetos: Boots of Haste → Enchanted Chicken Wing; 4 Warrior Helmets → Flask of Warrior's Sweat; 2 Royal Helmets → Spirit Container/Fighting Spirit; 3 Fire Swords → Magic Sulphur. Los IDs Mateuz usados por los scripts tienen esos nombres en `items.xml`. Detecté que ambos scripts consumían el aporte antes de llamar `addItem` con el valor por defecto, que permite que una recompensa no quepa y termine en el suelo. Los callbacks ahora exigen el conteo, consumen la entrada, entregan con `canDropOnMap=false` y reembolsan la entrada si la entrega falla; el jugador puede liberar espacio y reintentar.

Retiré de la tienda de Yaman Glacial Rod (16118) y Muck Rod (16117), y de Haroun Wand of Defiance (16096) y Wand of Everblazing (16115): las cuatro se incorporaron en 9.60, fuera del corte 8.60. No modifiqué el intercambio de cookie de Yaman ni las puertas de facción. Referencias: [Yaman 8.60](https://tibia-wiki.com/8.60/en/Npcs/Yaman) (permiso de comercio Efreet), [Exchange Quests 8.60](https://tibia-wiki.com/8.60/en/quests/Exchange_Quests), [Glacial Rod](https://tibia-wiki.com/15.20/en/Items/Glacial_Rod), [Muck Rod](https://tibia-wiki.com/15.20/en/Items/Muck_Rod), [Wand of Defiance](https://tibia-wiki.com/15.20/en/Items/Wand_of_Defiance), [Wand of Everblazing](https://tibia-wiki.com/15.20/en/Items/Wand_of_Everblazing).

**Estado:** revisión y adaptación estáticas; Astra pendiente. Probar las cuatro conversiones con faltantes, dos o más lotes, capacidad llena, reembolso/reintento, validación de acceso a tienda por facción, diálogo de cookie y que no aparezcan las ofertas posteriores a 8.60. El archivo de Yaman de Alkuriuis tiene IDs heredados distintos y un callback shop separado; no se trasladaron directamente.


### Curos follow-up: crédito de Renegade Orc y pasos aún faltantes (8.60)

La guía 8.60 de An Uneasy Alliance exige completar seis misiones de The New Frontier, hablar con Curos para aceptar el test, sobrevivir al Mooh'Tah Master y después completar la rama del Renegade Orc y la del Scrying Ball. El handler Curos ya inicia Questline=1 y pone QuestDoor=0; sin embargo, ninguna ruta en el datapack escribía QuestDoor=1 al morir el Renegade Orc. Añadí un `mType.onDeath` que acredita al jugador de mayor daño solamente si su Questline de An Uneasy Alliance está en 1; Curos puede entonces avanzar a etapa 2 al reportar. El monstruo ya existe en `data/monsters/bosses/renegade_orc.lua`; no se tocaron sus estadísticas ni drops.

La búsqueda del árbol de scripts no halló un escritor para AnUneasyAlliance.Questline=4 ni mecánicas para las cuatro tareas opcionales/de repetición de Curos (Milk Delivery, To Feed a Beast, Honour The Dead, Foul Spirits). La inspección de la instancia activa del mapa ClientID identificó, sin editar el OTBM, un Scrying Ball ID 10186 en (33155,31297,3), sin AID/UID; el TSV de la misma instancia conserva 10186→10186 y el OTBM tiene SHA256 FF8A454A8228800C69440ECA08805149844ACC306CE7AA219D5AA13BC36DAD89. Añadí una acción por ID que solo avanza Questline 3→4 y deja listo el reporte con Curos. El comportamiento de la acción concuerda con la guía 8.60 y un port de referencia TFS 1.2, que marca la misión al usar el objeto; no se encontró evidencia fiable de un ID de transformación/reemplazo, así que no inventé uno ni alteré el mapa. No hubo prueba Astra.

**Estado:** acción de Scrying Ball y crédito de muerte del Renegade Orc implementados estáticamente; la cadena sigue parcial. Pendiente probar en Astra la selección del objeto, el avance y reporte único/recompensa de Curos, muerte en grupo, además de las cuatro tareas de Curos. Consolidé requisitos, recompensas y QA en [Curos: tareas repetibles 8.60](curos-daily-tasks-spec.md). El mapa ClientID activo aporta candidatos para la tumba y el punto frente al árbol, pero sin revisión visual/runtime todavía; la ficha es investigación, no implementación. Referencias: [An Uneasy Alliance Quest 8.60](https://tibia-wiki.com/8.60/en/quests/An_Uneasy_Alliance), [port de acción TFS 1.2](https://otland.net/threads/quest-an-uneasy-alliance.258213/).

### Curos follow-up: alcance y riesgo de To Feed a Beast (revisión estática, 2026-12-11)

Revisé el handler Alkuriuis completo: solo define Days of Doom y las dos misiones de An Uneasy Alliance; no aporta implementación de las cuatro tareas repetibles. La guía snapshot 8.60 documenta que To Feed a Beast requiere Obsidian Knife sobre Killer Caiman mientras la tarea está activa y puede necesitar matar varios; no fija una probabilidad. El handler global de skinning Mateuz transforma los cadáveres a través de una tabla en `data/scripts/actions/tools/skinning.lua`. Killer Caiman y Dreadmaw comparten corpse ID 10221, así que añadir una entrada por ID sin discriminar especie permitiría el steak con Dreadmaw. No agregué chance especulativa ni acción duplicada.

El snapshot 8.60 de TibiaGG describe que Foul Spirits puede fallar invocando dos Haunted Treelings o dos Carniphilas; el personaje debe matarlos y esperar a que el árbol vuelva a su forma inicial antes de intentar de nuevo. Los requisitos y estados pendientes están detallados en [`Curos: tareas repetibles 8.60`](curos-daily-tasks-spec.md). **Estado:** investigación estática; las cuatro tareas siguen sin código y Astra pendiente. No hay prueba runtime de la marca de corpse, de la tasa, del selector del árbol ni de la tumba.

Referencias: [An Uneasy Alliance Quest 8.60](https://tibia-wiki.com/8.60/en/quests/An_Uneasy_Alliance), [An Uneasy Alliance en TibiaGG](https://tibia.gg/en/wiki/an-uneasy-alliance). Fuente revisada: `C:\ASTRA Global 860\references\alkurius860-source\forgottenserver86\data\npc\scripts\Curos.lua`; destino Mateuz `data/npc/crystalserver/quests/curos.lua`, `data/scripts/actions/tools/skinning.lua`, `data/monsters/reptiles/killer_caiman.lua` y `data/monsters/reptiles/dreadmaw.lua`.


### Sam y Kroox: Sam's Old Backpack Quest (Update 7.5, revisión estática)

Cerré la adaptación estática de la cadena NPC → puerta → cofre. La guía snapshot 8.60 exige nivel 35, entregar a Sam el Old and Used Backpack, aceptar la segunda confirmación antes de que Sam lo consuma, hablar con Kroox usando “Sam sent me”, abrir la puerta de quest y reclamar una sola vez el Dwarven Armor. El logro Backpack Tourist también figura como añadido en 8.60, por lo que se conserva.

En el handler Mateuz de Sam añadí la segunda pregunta que faltaba en la conversación y separé sus tópicos de los usados por What a Foolish Quest; el backpack solo se consume después del segundo “yes”. Kroox cambia la etapa NPC de 1 a 2 y escribe el permiso del AID 42535, que es el selector que el handler genérico de puertas consulta como storage del jugador. La puerta se mantiene en el mapa sin cambios.

El cofre UID 9226 está en (32455,31968,14), con AID 2001 e item ID 2472. La puerta está en (32455,31967,14), AID 42535 e item ID 1644. El archivo ClientID que corresponde al TSV auditado tuvo SHA256 `ff8a454a8228800c69440eca08805149844acc306ce7aa219d5aa13bc36dad89`; el TSV conserva 1644→1644 y 2472→2472. UID 9226 queda fuera de los rangos que registra el handler común (5000–9000 y 10000–12000), así que el handler localizado no colisiona con él. Este requiere etapa 2, entrega Dwarven Armor (Mateuz ID 3397) con `addItemEx`, y solo avanza a etapa 3 tras recibir `RETURNVALUE_NOERROR`. Así el jugador puede reintentar si no tiene capacidad y no puede cobrar dos veces.

Los IDs de ítem cotejados por nombre entre catálogos son: backpack 3960→3244 y Dwarven Armor 2503→3397. No se modificó mapa ni configuración de spawns.

**Estado:** adaptación estática de Sam, Kroox, puerta y cofre; no se ejecutó Astra. Sam sigue abierto como candidato global porque el mismo NPC contiene otras ramas de misión y comercio aún por revisar; Kroox también conserva la revisión independiente de Postman. Validar con personaje normal los dos “yes”, backpack faltante y presente, handoff único, puerta antes/después de Kroox, reward bloqueado antes del permiso, reintento con capacidad insuficiente y premio único/questlog tras el cobro.

Referencias: [Sam's Old Backpack Quest 8.60](https://tibia-wiki.com/8.60/en/quests/Sams_Old_Backpack_Quest), [Backpack Tourist 8.60](https://tibia-wiki.com/8.60/en/Achievements/Backpack_Tourist); fuentes Alkuriuis `Sam.lua`, `Kroox.lua`, `door.lua`, `reward.lua`, `system2.lua`, `actions.xml` y `storages.lua`; contraparte Mateuz `data/npc/crystalserver/shops/mixed/sam.lua`, `kroox.lua`, `data/scripts/actions/others/doors.lua` y `data/scripts/actions/systems/quest_reward_common.lua`.

### Sam follow-up: What a Foolish Quest, Mission 09 (revisión estática)

La guía 8.60 confirma que Bozo envía al jugador a pedir 2,000 Steel Shields, recibe de Sam un contrato y entrega tinta invisible para firmarlo; Sam consume el Signed Contract y Bozo solo avanza cuando `Contract == 2`. El source `contract.lua` consume Magical Inkwell 7490, transforma Contract 7492 en Signed Contract 7491 y escribe `Contract=0`.

En Mateuz faltaba el action handler para esa combinación, por lo que el jugador no podía generar el papel firmado. Añadí `data/scripts/actions/quests/what_a_foolish_contract.lua`: usa item 127 sobre 129, requiere la etapa 1, consume la tinta, transforma a 128 y marca etapa 0. También corregí el keyword `contract` de Sam para que pregunte por la firma en etapa 0; tras entregar el item 128, establece etapa 2 y permite a Bozo cerrar el paso. El contrato inicial ahora se entrega con `canDropOnMap=false` y solo guarda etapa 1 si cabe en inventario. Los IDs 7490/7492/7491 de Alkuriuis se mapearon por nombre de item a 127/129/128 de Mateuz.

**Estado:** acción y conversación de Sam adaptadas estáticamente al paso histórico 8.60; sin prueba Astra. Validar con personaje normal la etapa 28→29 de Bozo, entrega del inkwell, inicio y respuesta negativa de Sam, falta de espacio al recibir contrato, firma solo en etapa 1, consumo único de tinta y papel firmado, handoff de Sam a etapa 2 y reporte de Bozo 29→30; comprobar que volver a usar una etapa anterior no duplica ni salta el flujo.

Referencia: [What a Foolish Quest 8.60](https://tibia-wiki.com/8.60/en/quests/What_a_Foolish_Quest); Alkuriuis `Bozo.lua`, `Sam.lua`, `actions/scripts/quest/Tibia/what a foolish/contract.lua` y `actions.xml`; Mateuz `data/npc/crystalserver/quests/bozo.lua`, `data/npc/crystalserver/shops/mixed/sam.lua` y `data/scripts/actions/quests/what_a_foolish_contract.lua`.

### Sam follow-up: Knight helmet addon (Update 7.8, revisión estática)

Comparé el handoff final de Gregor con la rama de Sam y la guía snapshot 8.60. Gregor solo deriva al herrero al alcanzar AddonHelmet=5; Sam acepta el encargo una vez, cambia la misión a 6 y persiste la hora de entrega con un plazo de 7,200 segundos. Al completarse el plazo, la rama entrega el addon 2 de los looktypes Knight masculino/femenino 131 y 139 y cierra la misión en estado 7. El flujo y la recompensa ya coincidían con la fuente; corregí el límite de tiempo para aceptar el reclamo cuando `now == deadline`, evitando un segundo extra de espera.

No añadí el logro `In Shining Armor`: su ficha lo fecha en Update 8.62, fuera del corte 8.60, aunque algunas páginas actuales de la quest muestran recompensas acumuladas de versiones posteriores. La guía 8.60 sí confirma a Sam, la derivación de Gregor, la espera de dos horas y la entrega del addon.

**Estado:** rama del addon revisada estáticamente, con corrección de borde de tiempo; sin prueba Astra. Verificar con personaje normal que no acepte antes de Gregor/estadio 5, que la espera persista tras relog, que quede bloqueada antes de 7,200 segundos y acepte al llegar al deadline, otorgue addon 2 a ambos sexos y no ofrezca contenido posterior a 8.60.

Referencias: [Knight Outfits Quest 8.60](https://tibia-wiki.com/8.60/en/quests/Knight_Outfits_Quest), [In Shining Armor, Update 8.62](https://tibia.gg/en/wiki/in-shining-armor); fuentes `npc/scripts/Sam.lua`, `npc/scripts/Gregor.lua` y `storages.lua`; destino `data/npc/crystalserver/shops/mixed/sam.lua` y `data/npc/crystalserver/quests/gregor.lua`.

### Eclesius / Amarie: inicio de Mission 3 (revisión estática, 2026-12-11)

La referencia 8.60 confirma el orden de conversación de Amarie y Grodrik, siete entregas de cerveza para Grodrik, y los dos objetos personales que se devuelven a Eclesius. Alkuriuis solo conserva diálogo ambiental en ambos NPCs; no se copió un flujo inexistente. Mateuz permite aceptar Mission 3 desde la etapa 9 de Scatterbrained Sorcerer y avanza a etapa 10. Amarie usa storage `45216`, entrega item Mateuz `9143`; Grodrik usa `45217`, consume siete mugs `2880` con subtype `FLUID_BEER` en sus pasos requeridos y entrega item `9142`. El handoff a Eclesius requiere ambos subestados completos y ambos objetos; el consumo establece la etapa 11 y aún no concede la recompensa final.

**Estado: parcial estático, Astra pendiente.** Esto no cierra Mission 3: cuestionario, respuestas comunes, pociones, encuentro de tres palancas, recompensa y repetición completa siguen pendientes. La aparición de NPCs en el XML de spawn no demuestra esos mecanismos. Referencia: [The Scatterbrained Sorcerer Quest 8.60, Mission 3](https://tibia-wiki.com/8.60/en/quests/The_Scatterbrained_Sorcerer_Quest).

### Eclesius: reconciliación de copias OTBM y cajón del pergamino (2026-12-11)

El directorio contiene tres `OTMap-ClientID.otbm` con distinto contenido. `config.lua.dist` elige `OTMap-ClientID`; la copia de `C:\ASTRA Global 860\forgottenserver-downgrade-1.8-8.60-main\data\world` mide 98,183,271 bytes y su SHA-256 `ff8a454a8228800c69440eca08805149844acc306ce7aa219d5aa13bc36dad89` coincide con el del cache de auditoría. La copia de respaldo anterior mide 98,077,262 bytes y tiene hash `E28ACA8065B44D8910C9FB20790D2EF5B54590C1AB2CD1985A576967A3DBFC4A`; la copia clásica mide 98,166,950 bytes y tiene hash `771B763C9DA67EF26B9D819457A02EF858542EF7436CE15EC06636206A3C17C3`.

En un parseo de solo lectura del OTBM configurado, el cajón candidato de la biblioteca upstairs está en `(32284,32291,6)`, item `2433`, sin AID ni UID. El nodo serializado contiene solo el ID del cajón, no un objeto parchment embebido. El segundo cajón encontrado `(32286,32289,8)` está en otro piso. No se modificó ningún mapa. El selector correcto y el funcionamiento del cajón deben confirmarse visualmente en NexaMap antes de añadir el pergamino o enlazar una acción; no se debe aplicar un handler por ID a todos los cajones.

### Grizzly Adams / Lorek: Player helpers faltantes para Paw & Fur

La biblioteca Alkurius `data/lib/quests/killing_in_the_name_of.lua` define `Player.getPawAndFurPoints` y `Player.getPawAndFurRank`. El NPC Grizzly Adams y Lorek llaman ambos a estos métodos, pero el repositorio Mateuz no tenía esas definiciones en Lua ni en los bindings C++; la ejecución de sus ramas de consulta/ruta podía fallar aunque la lógica de storages existiera.

Añadí `data/lib/core/paw_and_fur.lua`, cargado después de storages en `data/lib/core/core.lua`. Puntos se derivan del storage `Storage.Quest.U8_5.KillingInTheNameOf.Points`, mínimo 0; rango usa los umbrales clásicos 10/20/40/70/100 y la marca de inscripción `PlayerStorageKeys.killingInTheNameOfJoin`, con la misma escala 0–6 que la librería Alkurius. Así no se añade una extensión C++ ni se copia el almacenamiento custom numérico `POINTSSTORAGE=2500`.

Al ampliar la revisión encontré dos dependencias esenciales que siguen ausentes del repo Mateuz: `Grizzly Adams` indexa `tasks.GrizzlyAdams` y llama `Player:getStartedTasks()` / `Player:canStartTask()`, pero no hay tabla ni métodos que las definan; y el `onKill` genérico de la fuente Alkurius no tiene contraparte en `data/scripts/creaturescripts`. `player_login_logout.lua` no registra un evento de task kill. Las únicas escrituras localizadas cubren contadores aislados de Budrik y otras misiones; no incrementan la lista Paw & Fur de Grizzly. Por tanto, no basta con corregir el NPC ni los helpers de puntos/rango: las tareas no pueden listarse ni contar muertes de forma completa con el código Mateuz actual.

La página alojada bajo la ruta `/8.60` no es una transcripción histórica congelada: su texto incluye reglas explícitas de Update 9.2 (tres tareas concurrentes y puntos extra desde nivel 130), y menciona tareas como Werewolves/Vengoth. CipSoft confirma que el revamp de septiembre de 2011 cambió rangos, duplicó con creces las tareas y añadió, entre otras, Ghastly Dragons, Wailing Widows, Apes y Hellspawns. Por tanto, su rótulo “52 Active Missions” y la tabla Alkurius de 50 definiciones no se usarán como catálogo de 8.60. La discusión de julio de 2009 sobre el sistema original indica una sola task simultánea de Grizzly; se debe reconstruir el catálogo pre-9.2 y sus reglas con referencias contemporáneas antes de portar. Los encargos de otros NPCs (Daniel Steelsoul, Gabel/Malor, Raymond Striker, Budrik y Lugri) requieren revisión separada de sus diálogos y handoffs.

**Estado:** dos helpers de consulta de puntos/rango revisados estáticamente; sistema Paw & Fur **no funcionalmente migrado** y Astra no ejecutado. Faltan portar la tabla de tareas 8.60, constantes y criterios de acceso/repetición, `getStartedTasks`/`canStartTask`, evento genérico de muertes y validar recompensas/boss/cooldowns. También conciliar handoffs con NPCs como Budrik, Raymond Striker, Gabel/Malor, Lugri y Daniel Steelsoul.

Referencias: [guía servida en la ruta 8.60](https://tibia-wiki.com/8.60/en/quests/Killing_in_the_Name_of_Quest) (útil para misiones, pero su texto incluye cambios posteriores); [archivo de discusión de julio de 2009](https://tibia.fandom.com/wiki/Talk:Killing_in_the_Name_of..._Quest/Spoiler/Archive_1) para mecánicas contemporáneas pre-revamp; [anuncio oficial del revamp 9.2](https://www.tibia.com/news/?id=1826&subtopic=newsarchive) y [notas oficiales del Autumn Patch 2011](https://www.tibia.com/news/?id=1841&subtopic=newsarchive) para identificar contenido posterior al corte. Contraparte Alkurius: `data/lib/quests/killing_in_the_name_of.lua` y `data/creaturescripts/scripts/quests/killing in the name of/kills.lua`; Mateuz: `data/lib/core/paw_and_fur.lua`, `data/lib/core/core.lua`, `data/npc/crystalserver/shops/mixed/grizzly_adams.lua`, `data/npc/crystalserver/services/lorek.lua`.

### Grizzly Adams: ofertas del catálogo posteriores a 8.60

La revisión de versiones confirmó ocho objetos del catálogo Mateuz que no existían en 8.60: tres productos Stampor (Update 8.70), Werebadger/Wereboar/Werebear Trophy (10.80), Werefox Trophy (11.50) y Werehyaena Trophy (12.40). Retiré esas ocho ofertas de la tienda de Grizzly. El cambio es solo una limpieza histórica del catálogo y no corrige el sistema Paw & Fur: las tareas, el registro, el conteo de muertes, las recompensas y Astra siguen pendientes. Evidencia detallada en [`grizzly-adams-8-60-trade-review.md`](grizzly-adams-8-60-trade-review.md).

### Halvar / Barbarian Arena: verificación histórica del flujo pendiente (8.60)

Extraje en modo lectura del RAR el `Halvar.lua`, la biblioteca `svargrond_arena.lua`, los dos movimientos, el evento de victoria y sus registros XML. El snapshot 8.60 confirma Barbarian Test, dificultades previas, diez salas de diez minutos, una persona por sala, tarifas de 1,000/5,000/10,000 gp, salida de rendición y premios de cada nivel. Adapté a scripts revscript Mateuz las transiciones de entrada/salida/avance, timeout, orden de monstruos, ocupación, desbloqueo de cuartos, questlog/logros y trofeos. Muerte y logout limpian el permiso de sala e invalidan el timeout pendiente. También registré los 15 cofres reales (cinco premios por dificultad) para cobrar una sola recompensa desde los ítems anidados del OTBM con capacidad y entrega comprobadas antes de guardar el claim. IDs verificados para el mapa configurado: pilar 1841, teleport 1949, cofres UIDs 4028–4042, trofeos 23201–23203; AIDs 25100/25200/25300 y puertas 26101/27101/28101. El source tiene un typo en la limpieza de objetos que no se copió; el timer decorativo 10288 de Alkuriuis tampoco, pues ese ID representa otro objeto en Mateuz.

Detalle y plan de validación: [`Halvar / Barbarian Arena`](halvar-arena-review.md). Adaptación estática; `git diff --check` pasó. No compilé ni ejecuté Astra. Pendientes: navegación visual, validar diez salas en cada nivel, timeout/exit, cinco recompensas por tier, trophy, storage, capacidad, reintentos y comportamiento ante muerte/reinicio.

### Rapanaio / Scutty: comparación de mapa de QA y requisitos de Isle of Evil (8.60)

Revisé la guía snapshot 8.60: la quest fue añadida en 8.50, tiene ocho misiones registradas, y el paso de Scutty exige calentar el Worm Punisher diez segundos, ahuyentar seis Carrion Worms y pagar 500 gp/reiniciar al golpear un worm de perforación. La salida final requiere ocho respuestas afirmativas en el submarino; tras los seis jefes, se obtiene la Fan Club Membership Card para Rapanaio y King Tibianus.

El OTBM de QA configurado tiene SHA-256 `FF8A454A8228800C69440ECA08805149844ACC306CE7AA219D5AA13BC36DAD89`. Un recorrido de lectura del OTBM encontró crucibles Mateuz 9244 en `(32569,31931,12)`, 9243 en `(32580,31925,12)` y 9242 en `(32581,31941,12)`. El spawn XML sitúa a Scutty en `(32575,31912,12)`, pero no incluye Carrion Worm/Drillworm dentro de 100 tiles ponderados de su posición. Esto marca un hueco que requiere revisar los límites de su kennel y sus spawns; no basta para afirmar que haya una pared, que falte una sala o que el mapa esté roto. Tampoco prueba navegabilidad ni binding de `Rapanaioisleofevil`/`Rapanaioboat`.

La contraparte Mateuz sigue parcial: carece de acciones del crucible y el martillo, contador/castigo, mapa de Mortimer y su cofre, confirmaciones de viaje, ruta/retorno y recompensas por cadáver de jefe. Detalle y evidencias: [`Isle of Evil / Rapanaio and Scutty`](isle-of-evil-review.md). Inspección estática del código, OTBM y XML únicamente; no se modificó el mapa, no se compiló ni se ejecutó Astra.

### Rashid: alinear el día de misión con el server save

El handler usaba `os.date("%A")`, que cambia el día a medianoche local. El recorrido 8.60 de The Travelling Trader requiere empezar el lunes después del server save y continuar después del save diario; por eso el mismo personaje podía ver la ciudad/día equivocado antes del guardado. La configuración de server save de este repo fija aviso a las 09:55 y espera cinco minutos, de modo que el corte configurado es 10:00 local. Añadí `getRashidGameWeekday()`: usa la fecha local al mediodía para resolver DST y considera que antes de las 10:00 aún corre el día previo. Las siete ramas diarias consultan esa misma función. Si se modifica el horario del server save, `RASHID_DAY_START_HOUR` debe ajustarse a la hora efectiva del guardado.

**Estado:** corrección estática de la frontera semanal; no ejecuté Astra. La misión entera sigue parcial: faltan confirmar con personaje normal cada handoff, el pedido de queso, paquete pesado, Fine Vase, Crimson Sword, Goldfish Bowl y reconocimiento final, además de la zona horaria/configuración del servidor publicado.

Referencias: [The Travelling Trader Quest 8.60](https://tibia-wiki.com/8.60/en/quests/The_Travelling_Trader_Quest), que indica iniciar el lunes y continuar después de cada server save; configuración actual del repo en `data/scripts/globalevents/serversave.lua` (`09:55`) y duración de aviso en `config.lua.dist` (5 minutos).

### Lazaran: transacciones de Unnatural Selection

La guía snapshot 8.60 define Unnatural Selection como Update 8.54 y documenta seis misiones. Confirmé los equivalentes por nombre de item: Skull of a Caveman fuente `11076` → Mateuz `10159`; Tribal Crest fuente `11115` → Mateuz `10198`; Pot fuente `2562` → Mateuz `3465`.

Corregí dos handoffs en `data/npc/crystalserver/shops/buy/lazaran.lua`. Al devolver el skull para iniciar All Around the World, ahora intenta entregarlo sin permitir que caiga al suelo y conserva la etapa 2 si no cabe. Para el canje final, exige tres pots, intenta dar el crest antes de consumirlos, y solo actualiza Questline/Mission06 tras el consumo; si el consumo falla, elimina el crest recién creado y deja los pots.

La misma guía snapshot lista también tareas repetibles de color, hongos y caza, pero no demuestra cuándo se añadieron ni si son parte del corte 8.60; no incorporé esas ramas ni las clasifiqué como custom. El handler Mateuz actual no las implementa. **Estado:** correcciones estáticas de dos handoffs; Astra pendiente para inventario lleno, entrega, consumos, storages y regreso. La clasificación histórica de las tareas repetibles sigue abierta.

Referencia: [Unnatural Selection Quest, snapshot 8.60](https://tibia-wiki.com/8.60/en/quests/Unnatural_Selection_Quest).

### Eroth: To Blind the Enemy — handoffs con capacidad (8.1)

La guía snapshot 8.60 marca To Blind the Enemy como Update 8.1 y concede un Mirror al aceptar; al completar el objetivo de la esfera, la recompensa del NPC es Elven Amulet y 10 Platinum Coins. El candidato Eroth de Alkuriuis solo tiene enseñanza de hechizos; la misión ya existe en Mateuz, así que esta corrección se registra como reparación de Mateuz guiada por la wiki, no como código migrado desde Alkuriuis.

El inicio ahora entrega Mirror `3463` antes de guardar Questline 1 y conserva el diálogo de confirmación si no cabe. Al terminar, el script intenta entregar Elven Amulet `3082` y 10 Platinum Coins `3035` antes de guardar Questline 3; si falla la segunda entrega, quita el amuleto temporal y deja la misión reclamable. Los nombres de los tres IDs se verificaron en el catálogo Mateuz.

**Estado:** adaptación estática; no probado en Astra. Quedan capacidad, ruta del espejo, storages de la esfera y respuesta tras completar por comprobar. Detalle: [`to-blind-the-enemy-review.md`](to-blind-the-enemy-review.md). Referencia: [snapshot 8.60 de To Blind the Enemy](https://tibia-wiki.com/8.60/en/quests/To_Blind_the_Enemy_Quest).

### Daniel Steelsoul: contar las cuatro cacerías de Edron (8.60)

La revisión del handler mostró que Daniel ofrecía los cuatro encargos y pagaba las recompensas, pero ninguna rutina incrementaba `MonsterKillCount.TrollCount`, `GoblinCount`, `RotwormCount` o `CyclopsCount`; los jugadores podían cazar indefinidamente sin poder reportar progreso. La guía 8.60 enumera las cantidades y los monstruos alternativos válidos: Troll Champion; Goblin Scavenger y Goblin Assassin; Carrion Worm; Cyclops Drone y Cyclops Smith. El archivo Alkuriuis confirma el corte 8.60, y las tablas de monstruos Mateuz usan esos nombres exactos.

Extendí `data/scripts/creaturescripts/others/killing_in_the_name_of_budrik.lua`, el evento de muerte ya registrado para tareas clásicas, con los contadores de Daniel. Solo acredita al jugador de mayor daño (incluido dueño de summon mediante resolución del master), cuando el marcador Paw & Fur está activo y la storage de esa tarea vale 0. El contador total queda limitado a la cuota del encargo; se mantienen contadores alternos por variante para el Quest Log. No se amplió el comportamiento a otras tareas de Grizzly ni a las misiones de Budrik/Raymond.

**Estado:** reparación estática de los contadores para las cuatro ramas; no prueba Astra. Quedan por verificar en servidor las variantes, summon/daño compartido, topes, diálogo de reportar, recompensa y relog. No se cambia mapa ni configuración.

Fuentes: [Killing in the Name of... 8.60](https://tibia-wiki.com/8.60/en/quests/Killing_in_the_Name_of_Quest), que describe las cuatro misiones de Edron y quién puede contar; [archivo de discusión contemporáneo de julio de 2009](https://tibia.fandom.com/wiki/Talk:Killing_in_the_Name_of..._Quest/Spoiler/Archive_1), que confirma que cuenta el participante con más daño y que la regla se mantiene al compartir experiencia. Contrapartes: `data/npc/crystalserver/quests/daniel_steelsoul.lua` y `data/scripts/creaturescripts/others/killing_in_the_name_of_budrik.lua`.

### Grizzly Adams: reglas pre-9.2 (evidencia contemporánea)

El archivo de discusión de julio de 2009 aporta reglas que permiten separar la versión 8.60 del sistema que aparece en el texto actual servido bajo la URL `/8.60`:

- Solo se podía mantener **una task de Grizzly a la vez**. Cambiar de encargo era posible, pero el contador anterior se reiniciaba. El handler Mateuz actual anuncia “three unfinished tasks”; esa regla de tres está documentada como cambio de Update 9.2, así que no debe quedar en el comportamiento clásico.
- Para crédito de kills cuenta quien hizo **más daño**. El archivo distingue esto de compartir experiencia y del dueño de summon; antes de reutilizar el evento moderno compartido de kill hay que mantener la regla histórica.
- La discusión contemporánea informa **5 tasks para Huntsman** y **10 para Ranger**. No tomar como 8.60 los umbrales 20/30/50 o el rango 130+ que aparecen en el script Mateuz actual sin una referencia anterior a 9.2.
- La discusión atribuye al encargo Minotaur una condición de inicio alrededor de nivel 1–39/40 y carácter no repetible, pero sus propios mensajes dejan el límite exacto incierto. Las tasks bajas muestran criterios de nivel contradictorios entre questlog y jugadores; no fijar umbrales exactos basándose solo en esa conversación.

La transcripción 8.60 sirve para comprobar diálogos y las cantidades individuales, pero su encabezado declara “52 Active Missions” e incluye explícitamente mecánicas posteriores, además de Werewolves/Vengoth. La nota de la página dice que desde Update 9.2 se pueden tener hasta tres tasks concurrentes; la búsqueda de la noticia oficial de 9.2 también describe el revamp y el aumento de tareas. Por tanto, una ruta `/8.60` no basta como snapshot histórico completo.

**Estado:** investigación archivística; no se modificó el handler. La matriz completa de tasks, las cuotas/recompensas de las tareas individuales y los criterios de nivel 8.60 todavía deben reconstruirse de fuentes históricas anteriores al revamp. El código Mateuz sigue sin registry `tasks.GrizzlyAdams`, sin `Player:getStartedTasks()`/`canStartTask()` y sin el evento genérico de kills; activar ahora el NPC dejaría dependencias y reglas incompatibles. No es funcional ni está probado en Astra.

Fuentes: [discusión contemporánea de julio de 2009](https://tibia.fandom.com/wiki/Talk:Killing_in_the_Name_of..._Quest/Spoiler/Archive_1), especialmente “Grizzly Adams tasks” y “Monster count”; [guía snapshot servida bajo 8.60](https://tibia-wiki.com/8.60/en/quests/Killing_in_the_Name_of_Quest), que advierte que el límite de tres tasks empieza en 9.2; [anuncio del revamp 9.2 de CipSoft](https://www.tibia.com/news/?id=1826&subtopic=newsarchive).

### Sandra: lotería del cinturón y programa de frascos (Update 7.8)

La guía de Summoner Outfits con corte 8.60 describe que Sandra permite inscribirse o salir del programa diciendo `bonus`; para participar en la lotería se entregan 100 frascos vacíos del mismo tipo por boleto. El boleto común `5957` se convierte al ganar en boleto ganador `5958`; Sandra canjea este último por el addon del cinturón para Mage femenino y Summoner masculino. La rama actual no ofrecía la opción de salir y retiraba los frascos antes de comprobar si el personaje podía recibir el boleto.

Corregí `data/npc/crystalserver/shops/mixed/sandra.lua`: `bonus` ofrece alta o baja según el estado, el canje exige 100 unidades de uno de los IDs `283`, `284` o `285`, crea primero el boleto sin permitir que caiga al suelo y solo entonces consume los frascos; si el consumo falla, revierte el boleto. Se permite cobrar un boleto ganador aunque el personaje haya salido del programa. **Corrección de auditoría:** `Jinx` sí pertenece al corte 8.60, así que la acción `5957` conserva su progreso por boletos perdedores; la retirada temporal de esa línea fue revertida. La probabilidad existente se mantuvo, pues la evidencia consultada no establece su valor histórico exacto.

**Estado:** reparación estática parcial de la rama de lotería. No ejecuté Astra. Faltan validar alta/baja, cantidades mixtas, inventario lleno, conversión aleatoria del boleto, premio, persistencia tras relog y los demás intercambios/misiones de Sandra. La migración total de Sandra sigue abierta.

Referencia histórica de mecánica y diálogo: [Summoner Outfits Quest, snapshot 8.60](https://tibia-wiki.com/8.60/en/quests/Summoner_Outfits_Quest), en especial los pasos de Sandra y las respuestas `bonus`.

La lista de los 93 logros añadidos en 8.60 incluye `Jinx`, y la ficha especifica 500 boletos perdedores: [Achievements 8.60](https://tibia-wiki.com/8.60/pt/Achievements), [Jinx](https://tibia-wiki.com/15.00/en/Achievements/Jinx).

### Uncle: AVIN, entrega segura de objetos de misión (8.1)

La guía 8.60 incluye la rama AVIN de siete misiones y sus NPC de apoyo. Confirmé en `items.xml` los objetos que entrega Uncle: Secret Letter `402`, Barrel of Beer `404`, Weapons Crate `405` y Mysterious Package `899`; el Technomancer Beard de retorno es `396`. También confirmé que `Secret Agent` y `Top AVIN Agent` están en el catálogo de logros del proyecto y son recompensas históricas del corte 8.60.

Reparé las entregas iniciales de las misiones 1, 3 y 6 para que Uncle cree cada objeto con `canDropOnMap=false` y solo avance los storages si la entrega cabe. En la misión 7, crea primero el paquete con la misma restricción y consume el beard después; si no hay capacidad conserva la prueba y la misión se puede reclamar de nuevo. Si el consumo inesperadamente falla, revierte el paquete. Revisé también las respuestas de Gamel y Freezhild; no modifiqué sus handlers.

Encontré además que ningún script actual escribía `AVINMission04 = 2`, por lo que la misión Pawn Captures Knight quedaba bloqueada aunque se derrotara al Black Knight. Añadí esa escritura al evento de muerte ya registrado: acredita solo al jugador que hizo más daño, incluyendo la resolución del dueño si el atacante fue su summon, y solo si su AVIN Mission 04 está activa. La guía 8.60 especifica que en party el crédito del Black Knight corresponde al que hizo más daño.

**Estado:** reparación estática de las cuatro entregas de Uncle y del crédito de kill de AVIN Mission 04. No ejecuté Astra. Falta recorrer la cadena completa, verificar diálogo/requisitos y consumo cruzado en Gamel, Karl y Freezhild, probar inventario lleno, persistencia tras relog y apertura del paquete. La rama AVIN no está marcada completa.

Referencia: [Secret Service Quest 8.60](https://tibia-wiki.com/8.60/en/quests/Secret_Service_Quest), que identifica la rama AVIN, sus siete misiones, los NPC de entrega, los requisitos previos de la ruta y el paquete final. Los logros se verificaron contra [Achievements 8.60](https://tibia-wiki.com/8.60/pt/Achievements), que incluye `Secret Agent`, `Top AVIN Agent` y `Jinx`.

### AVIN Mission 01: muerte de los dos bandidos de Gamel

La guía 8.60 describe el orden de la misión como: Gamel invoca dos Bandits, el jugador los derrota, vuelve a hablar con Gamel y entrega la Secret Letter. El handler anterior avanzaba a `AVINMission01 = 3` y consumía la carta sin comprobar las muertes, por lo que se podía omitir el combate.

Añadí dos storages dedicadas: los dos Bandits creados por Gamel reciben el GUID del jugador que inició la emboscada, y el evento global de muerte incrementa su contador únicamente para ese jugador mientras AVIN Mission 01 está en etapa 2. Gamel acepta el tema `letter` solo al llegar a 2/2; matar Bandits ajenos no cuenta. El contador se limita a dos y se reinicia al iniciar la emboscada.

**Estado:** adaptación estática; no ejecuté Astra. Pendiente verificar que ambos monstruos aparezcan y se marquen, crédito de muertes normales y por summon, bloqueo de entrega a 0/2 y 1/2, aceptación a 2/2, consumo único de la carta y comportamiento tras reinicio si la emboscada queda incompleta. AVIN sigue parcial.

Fuente histórica: [Secret Service Quest, captura 8.60, AVIN Mission 1](https://tibia-wiki.com/8.60/en/quests/Secret_Service_Quest), que indica matar los dos Bandits antes de hablar de nuevo con Gamel y entregar la carta.

**Seguimiento estático:** añadí recuperación de la emboscada incompleta. Cuando un jugador con Mission 01 activa vuelve a saludar a Gamel, el NPC suma las muertes persistidas y los Bandits aún vivos del mismo propietario dentro del área del NPC, e invoca solo los que falten hasta el total de dos. Así una sesión interrumpida puede retomarse sin contar monstruos ajenos ni repetir los que siguen vivos. El caso de reinicio y la distancia de búsqueda aún requieren Astra.

### AVIN Mission 02: File AH-X17L89

El OTBM `OTMap-ClientID.otbm` de la instancia `C:\ASTRA Global 860\forgottenserver-downgrade-1.8-8.60-main` conserva el hash `FF8A454A8228800C69440ECA08805149844ACC306CE7AA219D5AA13BC36DAD89`, igual al caché utilizado para el TSV. Ese caché contiene el cajón ID `2433`, UID `12575`, AID `2000` en `(32311,32177,5)`, en la zona del castillo de Thais. En Mateuz, `items.xml` identifica el item `403` como `File AH-X17L89`, y Uncle lo consume para avanzar AVIN Mission 02.

Añadí un handler por UID específico, sin editar el OTBM: solo durante `AVINMission02 = 1` concede un File, evita duplicarlo si ya está en el inventario y mantiene el progreso si no cabe. No se enlaza por ID de cajón global para evitar afectar otros drawers. La guía 8.60 sitúa el documento en los drawers del castillo de Thais y confirma el reporte a Uncle.

**Estado:** implementación estática con candidato de mapa localizado; no ejecuté Nexa ni Astra para confirmar visualmente el cajón o probar entrega/capacidad/repetición. AVIN sigue parcial.

Fuente: [Secret Service Quest 8.60, AVIN Mission 2](https://tibia-wiki.com/8.60/en/quests/Secret_Service_Quest).

### AVIN Mission 05: Family Signet Ring

La guía snapshot 8.60 describe el recorrido por las catacumbas de Isle of the Kings y el anillo como objeto que se recoge en la caja del cuarto profundo. En la instancia QA, el OTBM `OTMap-ClientID.otbm` mantiene SHA256 `FF8A454A8228800C69440ECA08805149844ACC306CE7AA219D5AA13BC36DAD89`, igual al caché. El TSV de disparadores/caché ubica una caja ID `2473`, UID `39109`, AID `2000` en `(32180,31930,11)`; es el único nodo con ese UID. `items.xml` identifica el reward original como Family Signet Ring ID `406`, y Uncle lo consume para AVIN Mission 05.

Añadí un handler específico del UID `39109`: concede el anillo solo con `AVINMission05 = 1`, evita duplicados y no consume/avanza nada si no cabe. No edité el OTBM ni vinculé el handler globalmente a cajas.

**Estado:** adaptación estática con candidato de mapa localizado; falta confirmar visualmente en Nexa que esta caja corresponde al cofre descrito, además de probar puerta/ruta, obtención, entrega a Uncle, capacidad y repetición en Astra. AVIN sigue parcial.

Fuente histórica: [Secret Service Quest 8.60, AVIN Mission 5](https://tibia-wiki.com/8.60/en/quests/Secret_Service_Quest).


### Corrección de comercio de A Prisoner

La referencia con snapshot 8.60 lista que A Prisoner compra Blank Rune por 10 gp. La línea conversacional sobre 50,000 gp es humor: tras aceptar se debe mostrar la ventana de comercio, donde la runa se vende al precio real de 10 gp; no debe acreditarse 50,000 gp directamente ni quitar la runa sin una transacción. Restauré la opción de comercio en Mateuz TFS 1.8 con el item ClientID 3147 y precio de venta 10 gp, disponible tanto con `sell rune` → `yes` como con `trade`. El propio motor de comercio procesa la venta y el NPC informa el total recibido.

**Estado:** revisión estática del handler, item ID y precio; Astra aún no ejecutado. Falta validar apertura de la ventana, venta de una y varias runas, pago exacto, falta de runas, salida/cancelación, el intercambio de la llave 3666 y persistencia de sus storages.

Fuente histórica: [Blank Rune, snapshot Tibia 8.60](https://tibia-wiki.com/8.60/en/Items/Blank_Rune), que lista a A Prisoner como comprador por 10 gp; [A Prisoner en TibiaDB](https://tibiadb.wiki/npc/a-prisoner), que aclara la frase de 50,000 gp y el pago real de 10 gp.

### A Restless Soul: Formorgar Mines 2 → 3 (8.60)

Contrasté `data/npc/crystalserver/quests/a_restless_soul.lua` con el snapshot 8.60 de The Ice Islands y el handoff precedente en `hjaern.lua`. Hjaern habilita el espíritu al llegar a Questline 37 y pone Mission10 en 1; al decir `story`, A Restless Soul cuenta la historia de Tylaf, avanza Questline a 38, pone Mission10 en 2 y abre Mission11 en 1. Es una transición solo de diálogo: no consume objetos ni concede recompensa aquí. Hjaern usa Questline 38 para ofrecer la misión siguiente (Formorgar Mines 3: The Secret). No encontré una divergencia estática que requiera cambiar Lua.

**Estado:** flujo y storages cotejados estáticamente contra 8.60; no es validación Astra. Pendiente iniciar desde Questline 36/37, comprobar bloqueo antes de habilitar al fantasma, respuesta `story`, que no se repita el avance tras llegar a 38, quest log y continuación con Hjaern.

Fuente: [The Ice Islands Quest, snapshot 8.60](https://tibia-wiki.com/8.60/en/quests/The_Ice_Islands), que sitúa el contacto con A Restless Soul en Formorgar Mines 2 y reporta que su historia inicia Formorgar Mines 3.


### Hjaern: entregar el Frost Charm sin perder el acceso (8.60)

Al revisar el siguiente paso después de A Restless Soul, encontré que Hjaern avanzaba a Questline 39 y actualizaba Mission11/Mission12 antes de llamar `player:addItem(7289, 1)`. La API TFS crea el objeto con `canDropOnMap=true` por defecto; con inventario lleno podía dejar el charm en el suelo y bloquear los cuatro obeliscos como progreso personal. El snapshot 8.60 requiere que Hjaern entregue el Spirit/Frost Charm para marcar los cuatro obeliscos.

Corregí el orden: si el personaje no tiene Frost Charm (7289), intenta agregarlo con `canDropOnMap=false`; ante falta de capacidad, conserva Questline 38 y las etapas de questlog y pide liberar espacio para reintentar. Solo avanza storages una vez que el objeto está en inventario. Si ya lo lleva, reutiliza el objeto sin duplicarlo. No cambié triggers ni mapa.

**Estado:** adaptación estática del handoff; no probada en Astra. Pendiente verificar inventario lleno, reintento, uso del charm en los cuatro obeliscos, reporte, storages y recompensa de Norseman Outfit.

Fuente: [The Ice Islands Quest, snapshot 8.60](https://tibia-wiki.com/8.60/en/quests/The_Ice_Islands), que indica que Hjaern entrega el Frost Charm antes de la etapa de los cuatro obeliscos.


### A Sleeping Dragon: entrega segura del Spiritual Charm (8.60)

La revisión del handoff Wayfarer detectó que el NPC escribía Questline 29 y Mission10 1 antes de llamar `player:addItem(10343, 1)`. En esta API `addItem` permite por defecto dejar el objeto en el suelo; con inventario lleno el jugador podía avanzar a Mission 10 sin recibir el Spiritual Charm que necesita para progresar. El snapshot 8.60 confirma que `wayfarer` → `mission` → `yes` concede el Spiritual Charm tras resolver el sueño.

Ahora el NPC asegura el Spiritual Charm de Mateuz (ID 10343) con `canDropOnMap=false` antes de avanzar storages. Si falta capacidad, conserva Questline 28 y el topic para reintentar con `yes`; si el personaje ya lleva el charm, lo reutiliza y no crea duplicado. El ID fuente Alkuriuis 11260 se mantiene separado del item ID Mateuz.

**Estado:** corrección estática de transacción y mapeo revisado; no probada en Astra. Pendiente completar sueño, probar inventario lleno/reintento, recibir el charm, verificar storages/persistencia y probar paso por la puerta.

Fuente: [Wrath of the Emperor Quest, snapshot 8.60](https://tibia-wiki.com/8.60/en/quests/Wrath_of_the_Emperor_Quest), misión 9.


### Scutty: completar estáticamente el minijuego Worm Punisher (8.50)

La guía 8.60 confirma que el Worm Punisher se calienta con el crisol rojo durante diez segundos; hay que ahuyentar seis Carrion Worms y, si se golpea un drilling worm, pagar 500 gp y reiniciar el conteo. El OTBM ClientID de QA (SHA-256 `FF8A454A8228800C69440ECA08805149844ACC306CE7AA219D5AA13BC36DAD89`) contiene el crisol rojo Mateuz 9244 en `(32569,31931,12)` y seis agujeros temporales en `(32574,31929,12)`, `(32577,31931,12)`, `(32579,31933,12)`, `(32585,31931,12)`, `(32578,31936,12)` y `(32576,31935,12)`. `items.xml` define el ciclo de los agujeros 9194→9197→9195→9196→9194 y del martillo caliente 9201→9234 en diez segundos.

Añadí en `data/scripts/actions/quests/isle_of_evil_worm_task.lua` los dos usos dirigidos: calentar solo en el crisol rojo cuando Rapanaio está en la etapa 5 y Scutty ya inició la tarea; luego contar el martillo caliente exclusivamente en los seis agujeros registrados. Seis golpes válidos marcan el handoff de Scutty y dan el logro Worm Whacker. Golpear el drilling worm vuelve a enfriar el martillo, borra el conteo y marca un cobro pendiente de 500 gp; Scutty cobra antes de reiniciar y restaura el utensilio si se había perdido. Los contadores/penalidad usan storages nuevos 100167/100168, comprobados libres en el datapack.

**Estado:** implementación y referencias cotejadas estáticamente; sintaxis/API aún por validar. No se editó OTBM ni se ejecutó Astra. Sigue pendiente confirmar en el cliente la animación de estado rojo, los ciclos del agujero, la interacción en los seis tiles, el tiempo real de diez segundos, consumo/reintento de 500 gp, logro y entrega del Machine Crate. El resto de Isle of Evil (pesca, Mortimer, submarino, seis jefes y regreso) permanece parcial.

Referencias: [Isle of Evil Quest, snapshot 8.60](https://tibia-wiki.com/8.60/en/quests/The_Isle_of_Evil_Quest), [Worm Punisher caliente](https://tibia.gg/pt-br/wiki/heated-worm-punisher), [Updates 8.5: coordenada histórica de Scutty](https://www.tibiawiki.com.br/index.php?stableid=104858&title=Updates%2F8.5).

### Rapanaio: static NPC spawn binding and eight-confirmation departure (8.50)

The spawn XML contains the map names `Rapanaioboat` and `Rapanaioisleofevil`, while the existing scripts had registered the aliases `Rapanaio (Boat)` and `Rapanaio (Isle of Evil)`. Updated both scripts to register the exact map keys through `Game.createNpcType(...)` and retain the visible name `Rapanaio` through `npcType:name(...)`. The C++ implementation confirms that `Game.createNpcType` stores the lookup key separately and `NpcType:name` sets the visible type name.

At Rapanaio's boat, the existing stage 7 (nautical map accepted) now opens the underground-boat sequence. It requires eight consecutive `yes` messages; any other answer resets the sequence, and the final answer teleports to the previously configured destination `(32668,31457,6)` and advances the questline to stage 8 only after `teleportTo` succeeds. The snapshot 8.60 guide describes the same eight confirmations and then starts Mission 7 on the island. This adapts that NPC dialogue and arrival transition only; it does not establish that the landing tile is correct/reachable, that the variant NPCs load in Astra, or that the full submarine route works.

**Pending:** validate both map spawn bindings, the eight-answer and cancellation/retry paths, actual arrival, stage persistence, map access, Mortimer's Nautical Map chest and the return path in Astra. Isle of Evil remains partial: nail-bait fishing, boss progression/rewards and return gating are not implemented as a complete chain. A TFS process exists under the separate bot-tester runtime, but no Astra client process is running; this change was not exercised against that server. Static review only.

Reference: [The Isle of Evil Quest, snapshot 8.60](https://tibia-wiki.com/8.60/en/quests/The_Isle_of_Evil_Quest), Mission 6: The Secret and Mission 7: The Master of Evil. Code/API evidence: `src/luagame.cpp` (`Game.createNpcType`) and `src/luanpc.cpp` (`NpcType:name`).

### Mortimer spawn and bounded Northport chest scan — Isle of Evil follow-up

The Mortimer XML group center is `(32500,31627,6)` and its NPC entry declares offset `(1,0,7)`. The active map loader path (`Spawns::loadFromXml` in `src/spawn.cpp`) uses the center z for NPCs and adds only x/y offsets; no companion `OTMap-npc.xml` exists. Thus the effective position under this loader is `(32501,31627,6)`, despite the child XML z=7. Read-only scanning of the configured QA OTBM (SHA-256 `FF8A454A8228800C69440ECA08805149844ACC306CE7AA219D5AA13BC36DAD89`) found two item `2472` chest nodes at `(32489,31621,7)` and `(32490,31621,7)` in the bounded Northport search. Both have no AID/UID and no nested content in the map node. There were no item `2473` nodes in that search region. They are not confirmed as the Nautical Map quest container; absence in this bounded search is not evidence that the intended chest is absent.

### Nautical Map chest follow-up — static adaptation, Astra pending

The read-only OTBM scan located item `2473` (Box), UID `11933`, at `(32576,31572,10)`, with nested item `9308` (Nautical Map). The OTBM SHA-256 is `FF8A454A8228800C69440ECA08805149844ACC306CE7AA219D5AA13BC36DAD89`. The prior Northport scan was bounded to x=32460..32570 and therefore excluded this tile; its statement that no item 2473 was found applied only to that bounded region.

Mateuz now configures UID 11933 in `data/startup/tables/chest.lua` at the exact map ID/location and transfers the serialized child item 9308 out of the box. The common action verifies its ID/count and uses `player:addItemEx(..., false)`; on a capacity/placement error the child remains in the chest and storage 100169 is not written. A repeat claim is blocked only after successful delivery. The common reward action now avoids calling `player:addItem(nil)` when a reward has no container. Static code and data alignment only: live registration, capacity retry, repeat prevention, Rapanaio turn-in, and Astra behavior have not been tested. The quest remains partial.

**Result:** corrected the coordinate evidence and narrowed the map question. The exact cave route, quest chest, reward selector and map contents remain unverified. No map edits, server restart or Astra run were performed.

### Isle of Evil fishing follow-up — map target unresolved (static evidence)

The 8.60 guide confirms the Mechanical Fishing Rod + Nails in Yalahar's sewers, possible nail loss on unsuccessful attempts, and a mishap of 35 energy damage plus a brief Skeleton transformation. Mateuz `data/scripts/actions/tools/fishing.lua` handles only ordinary rod 3483, Worm bait and ordinary fish; there is no action registered for item 9306. Alkurius `forgottenserver86/data/actions/scripts/other/tools/fish2.lua` is custom and not copied: it gives the Mechanical Fish across general water IDs, consumes the Nail only after the normal catch check, and omits the documented eel effect.

Read-only scan of the configured QA OTBM SHA-256 `FF8A454A8228800C69440ECA08805149844ACC306CE7AA219D5AA13BC36DAD89` found zero fishing-water items accepted by the current Mateuz fishing action (4597–4614, 622, 629–634, 7236, 9582) within x=32720..33030, y=31100..31480, z=8..14. Matching shallow water in that bounds appeared only on surface z=7. Around the documented depot sewer route, the map has five non-water item nodes and no recognized fishable water. This describes only the configured map snapshot; it does not prove all Yalahar sewers are absent. No water was added and no arbitrary-water Mechanical Fish action was enabled. Locate the correct sewer water tiles in Nexa from verified 8.60 geometry, then implement and run Astra cases for failed/successful fishing, Nail loss, shock, and re-use.

References: [The Isle of Evil Quest 8.60](https://tibia-wiki.com/8.60/en/quests/The_Isle_of_Evil_Quest), [TibiaGG guide](https://tibia.gg/en/wiki/the-isle-of-evil).

### Eclesius / Amarie / Grodrik: Mission 3 questionnaire subset and potion handoffs (static)

After Eclesius advances the mission to stage 11, Amarie and Grodrik now accept all eight questionnaire prompts and persist an eight-bit per-player completion mask. Their NPC gates allow the questionnaire at the correct stage. The common answer is chosen once per character from three pairs attested in historical transcripts: blue eyes, chocolate, or yellow. The displayed responses follow those examples; Eclesius only proceeds after both NPC masks are complete and the matching phrase is reported. Historical sources mention additional shared answers, so this set is explicitly a partial answer pool and must not be treated as complete 8.60 random parity.

On a correct answer Eclesius offers two Love Potions (Mateuz item 9173). He records stage 13 only after both doses fit; a failed second insertion removes the first new dose and leaves the prior stage retryable. Amarie consumes one only after the milkbug-milk dialogue; Grodrik consumes one only in the beer dialogue. Their per-NPC stage markers stop repeated use on an already completed participant. Mission 3 still lacks the post-potion report, void entry/return, three-lever outcome, 750 gp / 2,500 XP reward and verified map selectors. The parchment selector remains absent from the current OTBM evidence. No Astra/build was run; all results are static.

References: [Tibia-Wiki 8.60 quest guide](https://tibia-wiki.com/8.60/en/quests/The_Scatterbrained_Sorcerer_Quest), [historical questionnaire and transcript variants](https://www.tibiawiki.com.br/The_Scatterbrained_Sorcerer_Quest).

### Eclesius Mission 3: bounded scene scan (static map evidence)

Revalidated the installed QA config: `mapName = "OTMap-ClientID"`, active OTBM SHA-256 `FF8A454A8228800C69440ECA08805149844ACC306CE7AA219D5AA13BC36DAD89`. Read-only scan with `tester_bot.otbm.map_tags` over `x=32278..32308, y=32275..32310, z=7..12` visited 3,605 item nodes. No ordinary lever items `2772/2773` or portal nodes with an endpoint in the bounds were found. One tagged item was present: ID `6258` at `(32288,32292,7)`, AID `1000`, UID `0`.

This does not establish that the scene is absent outside those bounds; no map changes were made. The three-lever scene, participant return report, final exit/reward and Astra remain pending. Historical order is left, right, middle; final reward is 750 gp and 2,500 XP. Detail: [`eclesius-hat-mission-review.md`](eclesius-hat-mission-review.md). Reference: [The Scatterbrained Sorcerer Quest 8.60](https://tibia-wiki.com/8.60/en/quests/The_Scatterbrained_Sorcerer_Quest).

### Curos: cooldown histórico corregido para 8.60

La especificación de las cuatro tareas de Curos tomaba las 20 horas de la guía viva como si fueran originales de 8.60. Se corrigió el intervalo objetivo a **24 horas**: el parche oficial de 14 de marzo de 2013 enumera Milk Delivery, Honour the Dead, Foul Spirits y To Feed a Beast como tareas que cambiaron de 24 a 20 horas. El ancla exacta del temporizador para la mecánica 8.60 queda pendiente de una fuente contemporánea; “desde el cobro” aparece en la guía actual y se conserva como evidencia secundaria, no como hecho histórico confirmado.

No se implementaron tareas ni se ejecutó Astra. La corrección evita incorporar una regla post-8.60 en el port. Referencias: [parche oficial 14 March 2013](https://www.tibia.com/news/?id=2328&subtopic=newsarchive), [An Uneasy Alliance, estado actual de la guía](https://tibia.gg/en/wiki/an-uneasy-alliance).

### Curos Milk Delivery: identificador estático del recipiente (8.60)

La captura de la guía 8.60 exige un Bucket of Milk y no un vial. El catálogo Mateuz confirma bucket 2873 como contenedor fluido; FLUID_MILK está definido en src/const.h y la tabla de fluidos de src/items.cpp. Por tanto, la condición estática debe comprobar recipiente 2873 y tipo FLUID_MILK; un vial 2874 con leche no debe aceptarse. Las fuentes no precisan si Curos consume el bucket completo o lo devuelve vacío al completar. No se implementó la task porque siguen sin existir el selector del ciclo aleatorio y el resto de las cuatro tareas, y el resultado del recipiente requiere validación en Astra. La guía 8.60 registra la entrega `task` → `yes`, 800 XP, 650 gp y el logro The Milkman. Referencias: [An Uneasy Alliance 8.60](https://tibia-wiki.com/8.60/en/quests/An_Uneasy_Alliance), [parche oficial 14 Mar 2013](https://www.tibia.com/news/?id=2328&subtopic=newsarchive).

### Astra runtime target check — sesión abierta en entorno distinto (2026-12-11)

La única ventana Astra visible era `AstraClient - OTCv8` y mostraba el servidor `Alkurius Compat Test` con el personaje `Rook Campaign Scout`. La conexión local activa en TCP 7172 pertenecía a `tfs.exe` bajo `Documents\BOT TIBIA TESTER\astra-global-bot\runtime-local\...`, no a la compilación/configuración Mateuz de este repositorio. No envié comandos ni cambié estado de personaje. Esta sesión no sirve para validar los handlers migrados de Mateuz; las pruebas Astra de los lotes quedan pendientes hasta abrir la instancia QA que cargue este servidor.

### Baa'Leal: saludo Efreet y Soulfire (8.60)

La rama Mateuz de Baa'Leal acepta `DJANNI'HAH` como saludo; una bienvenida normal sin esa clave aplica efecto visual, condición de fuego y corta el diálogo. Se comparó con `data/npc/scripts/Baa'leal.lua` del snapshot Alkurius: ambos usan `CONDITION_FIRE`, `condition:addDamage(150, 2000, -10)` y el saludo `djanni'hah`. La guía histórica confirma que el jugador debe saludar con esa palabra y recibe Soulfire si usa `hi`; The Djinn War se introdujo en 7.4, dentro del corte 8.60.

La adaptación solo cubre el saludo y el castigo; no certifica las misiones de Baa'Leal, que requieren revisar en cadena las storages de la facción, el handoff de Partos, la entrega de 600 gp y el paso hacia Alesar. **Astra pendiente:** confirmar duración/efecto, rechazo del diálogo con `hi`, aceptación de `DJANNI'HAH` y comportamiento con Soulfire activo.

Referencias: [The Djinn War — Efreet Faction, snapshot 8.60](https://tibia-wiki.com/8.60/en/quests/The_Djinn_War_Efreet_Faction) · [historial de The Djinn War](https://tibia-wiki.com/8.60/en/quests).

### Elathriel: comprar Copper Key sin perder el pago (8.60)

La contraparte Alkurius cobra 5.000 gp con `removeMoneyNpc`, entrega la Copper Key y le asigna ActionID 3012. Mateuz conserva el mismo precio y AID con el item 2970; el mapa usa AID 3012 en la puerta de Hellgate. Revisé que su handler usara `removeMoneyBank` para conservar la regla Mateuz de descontar primero del inventario y después del banco. Encontré que cobraba antes de verificar que la llave pudiera entrar al inventario. Ahora crea la llave con caída al suelo deshabilitada, cobra solo después de crearla y la elimina si el pago falla; el AID se asigna después del cobro correcto. La interacción conserva la pregunta `key` → `yes` y el mismo precio.

**Estado:** adaptación estática de la transacción. Astra pendiente: probar fondos en inventario, fondos en banco, saldo insuficiente y capacidad llena; comprobar que no aparezca una llave en el suelo, que no se cobre sin recompensa, que la llave abra AID 3012 y que un reintento funcione tras liberar espacio.

Fuente: `data/npc/scripts/Elathriel.lua` de Alkurius y los catálogos de items de ambos datapacks; guías de [Draconia 8.60](https://tibia-wiki.com/8.60/en/quests/Draconia_Quest) y [Hellgate](https://tibia-wiki.com/8.60/en/quests/Hellgate_Quest).

### Jean Pierre: lectura de los dos cookbooks (8.60)

Porté las dos acciones de lectura que estaban en Alkurius (`cookbook.lua`, `cookbook1.lua`) a revscriptsys de Mateuz: `data/scripts/actions/quests/hot_cuisine/cookbook_i.lua` para el item 9093 y `cookbook_ii.lua` para el 11541. El primer libro lista las diez recetas iniciales; el segundo, las cuatro siguientes del alcance 8.60 (Coconut Shrimp Bake, Blackjack, Demonic Candy Balls y Sweet Mangonaise Elixir). Corregí en el segundo texto los mangoes de 50 a 20: el script Alkurius contradice tanto los ingredientes de Jean Pierre como la guía 8.60, y ambos especifican 20.

**Resultado estático:** el parser identifica los dos IDs como items Mateuz y las acciones usan `item:getId()` con `player:showTextDialog`, igual que el spellbook nativo del datapack. El OTBM Client ID de QA, SHA-256 `FF8A454A8228800C69440ECA08805149844ACC306CE7AA219D5AA13BC36DAD89`, no contiene instancias sueltas de ninguno de los dos items; el escaneo fue completo, no limitado a una región. Así que el código puede mostrar las recetas, pero en ese mapa no hay copias físicas que el jugador pueda recoger. No coloqué objetos ni modifiqué el mapa porque la fuente disponible no contiene las posiciones originales de esos dos libros.

**Estado:** acciones adaptadas estáticamente; interacción in-game, ubicación de los libros, puerta compartida y relectura tras relog pendientes en Astra. La guía 8.60 describe catorce recetas previas a ambos libros y el enfriamiento de diez minutos para repetir cada receta una vez terminada la progresión; la receta 15 Zaoan Sauce de la guía queda fuera del código objetivo. Referencia: [Hot Cuisine Quest, guía 8.60](https://tibia-wiki.com/8.60/en/quests/Hot_Cuisine_Quest).

### Santa Claus: item del pool y selector de recompensas (8.60)

La tabla oficial del evento 8.60 enumera Soul Stone entre los premios raros y no incluye Nose Ring. En `items.xml` Mateuz, Soul Stone es 5809 y Nose Ring 5804; corregí el quinto item del pool `veryRareItems` de 5804 a 5809. También cotejé las demás entradas con nombres de `items.xml`: las categorías comunes, semi-raras y raras del script representan los regalos del evento.

Encontré un defecto distinto aún abierto en `getReward()`: toma un entero de 1 a 100, asigna `normalItems` para `<= 90` y después compara `<= 70`, `<= 30` y `<= 10`. Para los valores 91–100 la tabla queda vacía y `math.random(#rewardTable)` recibe un límite de 0. No cambié las probabilidades porque la guía confirma que el regalo es aleatorio pero no publica los pesos. La misma guía indica que Santa aparece del 12 al 31 de diciembre, permite un solo regalo en la temporada y entrega Blazebringer si el jugador ayudó a encender los diez basins de Lightbearer; no encontré en Mateuz un storage/registro de Lightbearer que permita implementar esa condición con seguridad.

**Estado:** una discrepancia de item del pool corregida estáticamente; selector, recompensa especial Lightbearer, entrega con inventario lleno, ventana estacional y persistencia anual requieren adaptación adicional. Astra no ejecutado. Referencias: [Christmas Event 8.60](https://tibia-wiki.com/8.60/en/Events/Christmas), [Santa Claus NPC 8.0](https://tibia-wiki.com/8.0/en/Npcs/Santa_Claus).

### Xorlosh: diálogo del ascensor y pistas de Royal Rescue (8.60)

Cotejé `npc/scripts/Xorlosh.lua` del snapshot Alkurius con el NPC de Mateuz y la guía 8.60 de Hidden City of Beregar. El flujo de Going Down coincide: `mission` ofrece el trabajo cuando GoingDown < 1; `yes` con el tema activo fija GoingDown=1 y DefaultStart=1; repetir `mission` en etapa 1 consume exactamente tres Gear Wheels y fija GoingDown=2. El ID origen 9690 y el de Mateuz 8775 se llaman `gear wheel` en sus respectivos catálogos. El NPC no entrega premio en este handoff; habilita la siguiente transición del ascensor.

Las pistas `tunnel` y `book` de Mateuz solo responden con RoyalRescue=1. El snapshot original ofrece el libro durante ese mismo estado y dirige al jugador a la biblioteca; la respuesta `book` adicional de Mateuz es un alias sin cambio de progreso. En esta revisión no encontré una divergencia que justifique cambiar el script. La guía y las menciones del log no bastan para certificar el elevador: faltan verificar visualmente el dispositivo en el OTBM de QA, sus transiciones, el consumo de 3 ruedas, el bloqueo/reintento, el quest log, y la ida y salida de la mina en Astra.

**Estado:** reconciliación NPC estática; sin cambio de código. El NPC sigue parcial hasta resolver el mapa y ejecutar las pruebas en la instancia Mateuz. Fuente: [Hidden City of Beregar Quest 8.60](https://tibia-wiki.com/8.60/en/quests/Hidden_City_of_Beregar_Quest).

### Eclesius Mission 3: variantes de respuestas confirmadas como hueco (8.60)

Revisé el transcript histórico estable de TibiaWiki de *The Scatterbrained Sorcerer Quest*. Confirma que el resultado compartido depende del personaje; muestra un diálogo completo para “blue eyes” y enumera “portion of tolerance”, “lonely” y “they like chocolate” como otras respuestas posibles. Mateuz solo implementa tres pares completos: ojos azules, chocolate y amarillo. El texto fuente no identifica qué respuestas exactas de Amarie y Grodrik producen “portion of tolerance” o “lonely”, así que no agregué aliases ni respuestas fabricadas. “They like chocolate” ya es aceptado por Eclesius.

**Estado:** código sin cambio; evidencia estática confirma que el pool actual es parcial. Para adaptar las otras dos variantes hace falta un transcript con ambas respuestas a las ocho preguntas o evidencia de diálogo equivalente. Mission 3, su recompensa, retorno del encuentro, selectores del mapa y Astra siguen pendientes; ninguna prueba runtime se infiere de esta revisión.

Fuente: [transcript histórico estable de The Scatterbrained Sorcerer Quest](https://www.tibiawiki.com.br/index.php?stableid=393514&title=The_Scatterbrained_Sorcerer_Quest), especialmente el transcript de preguntas y la nota de variantes.

### Eclesius Mission 3: reporte tras las dos Love Potions (adaptación estática)

Añadí el handoff de regreso a Eclesius para el estado 13. El NPC solo abre la pregunta de reporte cuando Amarie y Grodrik registran sus handoffs completos (storages 45216=15 y 45217=22); contestar `both` marca el reporte en el estado 45215=14 y concede el logro Matchmaker. Una respuesta distinta no consume objetos ni cambia el estado, y puede reintentarse hablando de nuevo con `mission`. El nombre y elegibilidad histórica del logro encajan con 8.60, cuando se introdujeron los achievements.

**Estado:** código y gates revisados estáticamente; Astra pendiente. Esto no completa Mission 3: siguen sin estar verificados o implementados el acceso/retorno de la dimensión, las tres palancas en orden, reporte final, 750 gp y 2,500 XP. No se validó que los storages del mapa permitan esa secuencia.

Referencias: [transcript de The Scatterbrained Sorcerer Quest](https://www.tibiawiki.com.br/index.php?stableid=393514&title=The_Scatterbrained_Sorcerer_Quest) (reporte `both`, achievement y continuidad de la misión), [Update 8.60](https://tibia.gg/en/wiki/update-8-60) (introducción de achievements).

### Eclesius Mission 4: Books of Many Colours (adaptación estática)

Porté al NPC el cuestionario secuencial de seis libros de la guía 8.60: Great Encyclopedia → light blue; Necromancing at its Most Romantic → light green; Collection of Counterspells against Counterspells → brown; Interesting Trivia about Grass Growth → red; Mathemagics for Dummies and Forgetful People → dark blue; How to Transmute Gold into Lead and Other Useful Conversions → dark green. Se guarda el índice actual del jugador en storage 45221, el NPC puede dar una pista aleatoria, un color incorrecto conserva el índice para reintento y una respuesta `yes` tras las seis respuestas concede 1,000 XP y fija el estado de misión 16. El storage de progreso evita repetir la recompensa tras completar el handoff.

Corregí la pista central al texto de la guía específica 8.60 (“counter spells”); una traducción de otro transcript podía leerse como “counting spells”. El código es estático: no confirmé que los seis libros visibles estén colocados con esos colores en el mapa configurado, ni probé que el handler cargue o persista correctamente en Astra. Mission 4 no se considera terminada hasta esa verificación. Mission 5, Mission 6 y las cinco tareas diarias de Eclesius siguen fuera del código migrado.

Referencia: [The Scatterbrained Sorcerer Quest, snapshot 8.60](https://tibia-wiki.com/8.60/en/quests/The_Scatterbrained_Sorcerer_Quest), secciones Mission 4, respuestas, pistas, reintento y recompensa.
### Santa Claus: calendario, reclamo seguro y premio Lightbearer (adaptación estática)

La guía snapshot 8.60 limita la visita del 12 al 31 de diciembre, permite un presente regular por jugador durante el evento y documenta por separado el Blazebringer para quien completó Lightbearer y encendió los diez basins. La contraparte Mateuz no comprobaba calendario, usaba un storage permanente (`840293 = 1`), daba el item antes de guardar el estado y podía marcar el reclamo aunque el contenedor no cupiera. También podía ejecutar `math.random(0)` cuando el roll 91–100 no elegía ningún tier.

La adaptación estática ahora restringe ambos diálogos al intervalo navideño, registra el año del presente y normaliza de forma conservadora el flag legacy `1` como reclamo del año actual. El Christmas Present (6510) se construye completo antes de añadirlo con `player:addItemEx(..., false)`; solo después de entrega exitosa se escribe el año. Los rollos sin tabla elegida ahora caen al pool normal en vez de abortar el handler. Se corrigió Nose Ring (5804) por Soul Stone (5809) en el pool `veryRareItems`. El diálogo `very special present` entrega mount ID 9 únicamente si el jugador tiene el logro `True Lightbearer` y aún no posee el mount.

**Límites y estado:** adaptación estática parcial; no probada en Astra. El achievement verifica el aporte del jugador, pero no existe en el datapack una señal global confirmada de que el mundo terminó Lightbearer; esa parte del requisito histórico sigue sin estar implementada/verificada. Las probabilidades por tier tampoco aparecen en la guía 8.60: la cascada existente compara primero `<= 90`, por lo que deja inaccesibles las tablas semi-rare/rare/very-rare; se conserva esa selección sin inventar odds y el fallback evita el crash, pero los objetos raros no quedan validados como obtenibles. La ficha 8.60 actualmente lista Transcendence Potion en el paquete de pociones, aunque el catálogo Mateuz tiene ese item como ID 49271 y la referencia de item lo sitúa en Update 15.00; no se añadió al servidor cliente 8.60. La guía también lista la transacción de un presente, no la regla de una vez por año a través de años distintos; la persistencia anual se basa en la ventana del evento y el comportamiento de un presente por evento, no en odds/cooldown explícitos.

**Pendiente Astra:** reclamar un presente con inventario/capacidad normal y lleno, reintentar sin perder contenido, reclamar en año posterior, denegar fuera de ventana, intentar Blazebringer sin/con `True Lightbearer`, denegar mount duplicado y comprobar cada tier una vez que se documente su probabilidad. Mientras el gate de mundo y las odds sigan abiertos, Santa Claus no cuenta como misión concluida.

Referencias: [Christmas, snapshot 8.60](https://tibia-wiki.com/8.60/en/Events/Christmas), [Transcendence Potion (ID 49271, versión de introducción 15.00)](https://tibia.gg/en/wiki/transcendence-potion), `data/items/items.xml`, `data/xml/mounts.xml` (Blazebringer ID 9) y `data/lib/core/achievements.lua` (True Lightbearer).

### Eclesius Mission 5 — A Drink to Remember (adaptación estática, 2026-12-11)

Porté los handoffs NPC del recorrido 8.60. Frodo registra la secuencia `eclesius` → `last night` → `talked`; Xodet registra `eclesius` → `potion` → `formula` → `eclesius` → `chit chat` → `magician` → `eclesius`. Eclesius solo acepta el reporte de Xodet después de ambas secuencias y luego habilita la búsqueda de su primer wand. En Xodet, el objeto Mateuz 9187 se intercambia por el Formula for a Memory Potion (9188) únicamente en la etapa correcta. La entrega valida capacidad antes de consumir el wand; el retorno a Eclesius consume una fórmula, entrega 500 gp y 1,000 XP y avanza a la etapa siguiente una sola vez.

Actualicé los storages 45222–45223, `eclesius.lua`, `frodo.lua`, `xodet.lua`, la ficha de Eclesius y las filas candidatas de Eclesius/Xodet. Frodo no aparecía como candidato independiente en el extracto Alkuriuis, pero es un endpoint requerido por la guía histórica y el NPC Mateuz ya existe en el mapa. El mapa XML del servidor declara Thais Frodo en `(32355,32209,7)` y Xodet en `(32399,32222,7)`, contando los offsets del spawn.

**Límite:** la guía 8.60 confirma que el wand está en el sótano de la tienda de Xodet, accesible desde las alcantarillas del sudeste. El nodo de cofre localizado por el escaneo OTBM no quedó identificado con evidencia visual ni enlazado al wand; por eso no añadí selector de cofre ni edité el mapa. La misión no está completa: faltan ese objeto/selector, la ruta, verificar el quest log y ejecutar todo el flujo en Astra, incluyendo inventario lleno y prevención de recompensa duplicada. Esta revisión es estática únicamente.

Referencia: [The Scatterbrained Sorcerer Quest 8.60, Mission 5](https://tibia-wiki.com/8.60/en/quests/The_Scatterbrained_Sorcerer_Quest).
