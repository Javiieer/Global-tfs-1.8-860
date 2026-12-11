# Halvar / Barbarian Arena (8.60)

## Estado

**Adaptación estática del NPC y flujo principal; no validada en Astra.** Halvar exige Barbarian Test y cobra la tarifa. Añadí el flujo de entrada, diez combates, timeout, salida, progreso, puertas de recompensa, trofeos y cobro único de los cinco cofres por nivel. No marcar funcional hasta validar el recorrido en Astra.

## Referencias revisadas

- Alkuriuis: `npc/scripts/Halvar.lua`, `lib/quests/svargrond_arena.lua`, `movements/scripts/quests/svargrond arena/arenaEnter.lua`, `arenaPit.lua`, `arenaTrophy.lua`, y `creaturescripts/scripts/quests/svargrond arena/arena_kill.lua`; registros en `movements.xml` y `creaturescripts.xml`.
- Mateuz: `data/npc/crystalserver/quests/halvar.lua`; definiciones de monstruos en `data/monsters/quests/svargrond_arena/`.
- Snapshot histórico 8.60: [Barbarian Arena Quest](https://tibia-wiki.com/8.60/en/quests/Barbarian_Arena_Quest).

## Comportamiento histórico que debe conservarse

1. Barbarian Test completada y dificultades anteriores aprobadas antes de cada dificultad. Halvar cobra 1,000 gp por Greenhorn, 5,000 por Scrapper y 10,000 por Warlord; la tarifa solo inicia un intento.
2. Diez combates individuales consecutivos, una persona por sala, diez minutos por combate. No se permite reabastecerse dentro. La salida al sur abandona el intento; morir implica perder el cadáver/mochila.
3. Cada criatura debe corresponder al índice de sala y dificultad activa. Al derrotarla, se retira el pilar azul, aparece el teleport al siguiente combate y avanza el estado del jugador. Tras el décimo, el teleport lleva a la sala de recompensas y registra la dificultad completa.
4. Recompensas originales: Bronze, Silver o Golden Goblet según dificultad, más una elección del conjunto 8.60 para esa dificultad. Warlord concede el achievement `Warlord of Svargrond`; no agregar premios ni contenido posterior al corte.

## Storages y selectors encontrados

- La fuente define Arena 1100, Pit 13100, questlog 50140–50142 y storages de premio 26300/27300/28300. El NPC Mateuz ya utiliza los valores históricos locales Arena/Pit y questlog.
- En el OTBM configurado y verificado por hash `FF8A454A8228800C69440ECA08805149844ACC306CE7AA219D5AA13BC36DAD89`, los triggers de entrada son AID 25100, salida AID 25300 y los teleport se asignan con AID 25200. Los UIDs 23201–23203 corresponden a los tiles de trofeo.
- El OTBM guarda las cinco alternativas en cada sala de premios con los UIDs 4028–4042. Confirmé el contenido anidado en las 15 posiciones del mapa: present, backpack con recompensas, y tres armas por dificultad. Las guías 8.60 describen los premios y los ítems del catálogo Mateuz coinciden con esos contenidos.
- El pilar de fuente 1354 se traduce a Mateuz `blue shrine stone` 1841; el teleport 5023 se traduce a `magic forcefield` 1949. Los IDs de los goblets permanecen 5805–5807. No se usa el timer decorativo de Alkuriuis 10288 porque en Mateuz ese ID es `dragon throne kit`; el control temporal se implementa con un evento Lua de 10 minutos.

### Recompensas que contiene el OTBM configurado

| Dificultad | UID | Contenido principal |
| --- | ---: | --- |
| Greenhorn | 4028 | Present con Piggy Bank, Blue Surprise Bag, chocolate, 10 candies e Ice Cream Cone |
| Greenhorn | 4029 | Backpack con 100 Sniper Arrows y 100 Onyx Arrows |
| Greenhorn | 4030–4032 | Orcish Maul, Headchopper y Blacksteel Sword |
| Scrapper | 4033 | Present con Baby Seal Doll, chocolate, Ice Cream Cone y 10 candies |
| Scrapper | 4034 | Backpack con emblemas/runes, 200 Power Bolts y 100 Onyx Arrows |
| Scrapper | 4035–4037 | Cranial Basher, Heroic Axe y Mystic Blade |
| Warlord | 4038 | Present con Panda Teddy, chocolate, Ice Cream Cone y 10 candies |
| Warlord | 4039 | Backpack con 100 Infernal Bolts, Mastermind Potion, Bullseye Potion y emblemas/runes |
| Warlord | 4040–4042 | Blessed Sceptre, Royal Axe y Justice Seeker |

Cada tier usa el mismo AID/storage para sus cinco cofres; el primer cobro correcto bloquea las otras cuatro.

## Portación estática realizada

- El NPC de Alkuriuis no impone el requisito de Barbarian Test en su diálogo. La guía 8.60 sí lo exige y el handler Mateuz ya bloquea el intento antes del pago; conservar esa validación.
- `arenaPit.lua` de Alkuriuis tiene una errata (`moveableItem` en vez de `movableItem`) en la limpieza de objetos movibles. No copiarla literalmente.
- `data/scripts/actions/quests/svargrond_arena.lua` registra AID 25100/25200/25300, eventos de kill/login y UIDs 23201–23203/4028–4042. Solo el monstruo esperado para esa sala puede crear el teleport; el guardado de puerta 26101/27101/28101 y avance de Arena se efectúan tras vencer diez combates.
- La salida, timeout y muerte quitan el permiso AID 13100 con valor `-1`, ajustado al control de puertas Mateuz; la salida normal envía al punto de salida y aplica el atuendo `Coward` por 120 segundos. La siguiente sala renueva su sesión de diez minutos. Logout invalida los temporizadores Lua pendientes para evitar que afecten a un personaje que reutilice el ID de runtime.
- Los cofres clonan el contenido del contenedor del mapa, comprueban espacio/capacidad con `addItemEx` y persisten una sola recompensa por dificultad después de la entrega exitosa. Se conserva la estructura anidada del Present y de los backpacks del OTBM.
- No se copió la errata `moveableItem` de Alkuriuis. Tampoco se copió el ID decorativo 10288, que significa otro ítem en Mateuz.

## Pendiente para cerrar la migración

- Ejecutar en Astra con personaje normal cada dificultad: requisito previo, tarifa, entrada, diez salas en orden, sala ocupada, monstruo incorrecto, salida, timeout, muerte, logout durante combate, teleport de avance, trofeo, cinco opciones de premio, capacidad llena, repetición y desbloqueo de la siguiente dificultad.
- Confirmar visualmente que los tiles 25100, 25200, 25300, UIDs de trofeo/recompensa y direcciones de cada una de las diez salas corresponden al OTBM que Astra carga en runtime; el parseo del OTBM por sí solo no confirma navegabilidad.
- Revisar la recuperación del monstruo si el servidor reinicia mientras hay una sesión y el comportamiento de pérdida de suministros/objetos al morir. No se implementó persistencia del temporizador entre reinicios ni una purga de todos los objetos movibles que deje un jugador dentro de la sala.

## Resultado de esta revisión

Fuente Alkuriuis extraída en lectura directa del RAR local; el OTBM activo se cotejó por hash y se inspeccionó en lectura anidada sin modificarlo. La guía snapshot confirma Update 8.0, Barbarian Test, diez combates de diez minutos y premios 8.60. Los handlers del NPC, arenas y recompensas quedaron adaptados estáticamente. `git diff --check` pasó; no se ejecutaron compilación ni Astra. Estado: **no probado en runtime**.
