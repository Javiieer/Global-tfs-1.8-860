# Halvar / Barbarian Arena (8.60)

## Estado

**Adaptación parcial estática; no validada en Astra.** El NPC de Mateuz conserva el diálogo de tarifas y ahora exige el cierre de Barbarian Test antes de aceptar el pago. No se debe presentar la arena como funcional: todavía faltan sus transiciones de mapa, combate, temporizador y cobro de premios.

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
- El registro de mapa de la auditoría muestra la entrada AID 25100; las salas/salida usan AID 25300 y el AID 25200 se asigna al teleport dinámico después de cada victoria.
- Los UID 23201–23203 están asociados con la creación del trofeo en la fuente. Confirmar los tiles del OTBM cargado y sus items en Nexa antes de asignar handlers.
- Los IDs de objeto de la fuente (pilar 1354, teleport 5023, timer 10288 y goblets 5805–5807) son Server IDs de Alkuriuis. No copiarlos al código Mateuz sin cruzarlos con el catálogo ClientID/ServerID usado por esta instancia.

## Diferencias a tratar al portar

- El NPC de Alkuriuis no impone el requisito de Barbarian Test en su diálogo. La guía 8.60 sí lo exige y el handler Mateuz ya bloquea el intento antes del pago; conservar esa validación.
- `arenaPit.lua` de Alkuriuis tiene una errata (`moveableItem` en vez de `movableItem`) en la limpieza de objetos movibles. No copiarla literalmente.
- El evento de victoria de la fuente solo acredita al jugador cuyo killer corresponde al monstruo de la sala vigente. Preservar la condición de monstruo esperado; un kill de criatura ajena no debe crear teleport ni avanzar etapa.
- El permiso de entrada debe consumirse/limpiarse al entrar o salir según la secuencia original y no quedar reutilizable después de abandonar, expirar o morir.

## Pendiente para cerrar la migración

- Cotejar items y transformaciones por catálogo Mateuz; localizar y verificar físicamente cada selector y destino de teleport en el OTBM Cliente ID configurado.
- Implementar el registro del evento de kill de jugadores, pasos AID 25100/25200/25300, control de ocupación por sala, timer de diez minutos, limpieza segura al vencer/abandonar, progresión 1–10, retorno y gating de las dificultades.
- Revisar los UIDs 23201–23203 y los cofres de elección; proteger cada recompensa de doble cobro y validar capacity/inbox conforme al flujo original.
- Ejecutar en Astra con personaje normal cada dificultad: requisito previo, tarifa, entrada, diez salas en orden, sala ocupada, monstruo incorrecto, salida, timeout, muerte, teleport de avance, recompensa, repetición y desbloqueo siguiente.

## Resultado de esta revisión

Fuente Alkuriuis extraída en lectura directa del RAR local; NPC, helper, dos movimientos, evento de kill y storages cotejados estáticamente. La guía de snapshot identifica Update 8.0, prerequisito Barbarian Test, diez combates de diez minutos y sus premios en el corte 8.60. No se modificó el mapa, no se añadieron aún los handlers de combate/movimiento y no se ejecutó Astra.
