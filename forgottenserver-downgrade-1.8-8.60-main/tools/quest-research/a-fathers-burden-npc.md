# A Father's Burden — Tereban (8.60)

## Resultado de esta revisión

La lógica del NPC ya vive en Mateuz, en `data/npc/crystalserver/services/tereban.lua` y `data/npc/crystalserver/shops/buy/tereban_functions.lua`. Mantiene las ocho entregas en cualquier orden, consume un componente por diálogo `yes`, guarda el progreso por personaje y paga 2.500 XP por entrega. El cierre requiere progreso 8 y bloquea un segundo cobro con `Status = 2`.

Esta revisión encontró y corrigió una omisión en el pago final: el código entregaba la Old Cape y 8.000 XP, pero no los 8.000 gp del premio 8.60. Ahora añade la Old Cape (`11701`) al inventario sin permitir que caiga al suelo; si no cabe, conserva el progreso en 8/8 y permite volver a pedir la recompensa cuando haya espacio. Luego entrega los 8.000 gp con `player:addMoney(8000)` y paga 8.000 XP una sola vez. El motor deposita monedas en inventario o en el tile si no caben. El objeto queda consistente con el catálogo Mateuz 8.60: el ID de Alkurius `12657` figura como `RESERVED SPRITE` en `data/items/items.xml`, mientras `11701` es `old cape`.

También se agregó la entrada de Quest Log que faltaba en `data/XML/quests.xml`: una misión general y las ocho entregas. Los IDs correctos de CrystalCompat son: QuestLog `852906879`, Sinew `1178662357`, Wood `720382958`, Cloth `1473427005`, Silk `711287242`, Crystal `900740577`, Root `709142519`, Iron `688961177` y Scale `1164951617`. No se copian los IDs crudos 50203–50213 del XML de Alkurius. Al cobrar el cierre, Tereban completa el storage general además del estado de NPC, para que la misión se cierre después de las ocho entregas.

**Storage-ID correction (2026-12-11):** los IDs de la primera revisión se habían calculado con semilla cero en vez del algoritmo activo de `CrystalCompat` (prefijo completo `Storage.` e inicio de 500,000,000). El XML se corrigió para leer las mismas keys que escribe el NPC. Es una adaptación estática; queda pendiente la comprobación del Quest Log en Astra tras sincronizar el runtime QA, que ahora carga XML y scripts con hashes distintos a este checkout.

La guía 8.60 enumera 10 etapas jugables (aceptar, ocho materiales y reporte final), mientras el XML de referencia modela 9 filas de Quest Log: una fila general y ocho materiales. Se conserva ese esquema de nueve filas; el reporte final completa la fila general. Falta confirmarlo visualmente en Astra.

## Flujo que debe conservarse

1. `hi` → `mission` → `yes` inicia el encargo de Tereban.
2. Se aceptan Strong Sinew, Exquisite Wood, Spectral Cloth, Exquisite Silk, Magic Crystal, Mystic Root, Old Iron y Flexible Dragon Scale en cualquier orden.
3. Cada entrega correcta consume un objeto, cambia su storage de `1` a `2`, incrementa el progreso y otorga 2.500 XP. Una entrega rechazada no debe consumir ni avanzar.
4. Tras ocho entregas, `mission` paga una Old Cape, 8.000 gp y 8.000 XP una sola vez.

## Alcance y evidencia

- **Versión:** 8.60, explícita en la guía histórica enlazada abajo.
- **Referencia Alkurius:** `data/npc/scripts/Tereban.lua` del RAR local. Conserva los textos y estados de las ocho entregas, pero usa el ID de objeto `12657`; ese ID no se debe copiar al catálogo Mateuz.
- **Referencia Mateuz:** `data/npc/crystalserver/services/tereban.lua`, `data/npc/crystalserver/shops/buy/tereban_functions.lua`, `data/items/items.xml`.
- **Adaptación estática:** corregidos premio final y cierre del storage; añadidas nueve entradas de misión al Quest Log Mateuz con IDs de storage derivados de CrystalCompat. El catálogo de auditoría ahora identifica la misión y enlaza su versión.
- **Astra:** no ejecutada en esta revisión. Marcar como pendiente hasta comprobar las ocho entregas, rechazo sin objeto, persistencia, recompensa completa, capacidad insuficiente y repetición después del cierre con personaje de prueba.
- **Post-8.60:** el mismo helper contiene un diálogo separado de Threatened Dreams (U11.40). No se usa para A Father's Burden ni se incluye como contenido clásico en esta adaptación.

## Fuente histórica

- [Tibia-Wiki 8.60 — A Father's Burden Quest](https://tibia-wiki.com/8.60/en/quests/A_Fathers_Burden_Quest): versión, secuencia de ocho componentes, 2.500 XP por entrega y Old Cape + 8.000 XP + 8.000 gp al cierre.
- [TibiaWiki/Fandom — resumen y requisitos](https://tibia.fandom.com/wiki/A_Father%27s_Burden_Quest): enumera el requisito de las primeras misiones de The New Frontier y White Raven Monastery. El NPC actual no impone estos storages al aceptar; esta revisión no los convirtió en bloqueo porque primero hace falta verificar si son requisitos de inicio o de acceso a las rutas. Mantener esa comprobación como pendiente, no asumirla.
