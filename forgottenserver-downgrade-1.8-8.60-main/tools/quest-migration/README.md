# Migración de quests Alkuriuis → Mateuz TFS 1.8 / 8.60

Esta carpeta registra la migración de mecánicas históricas de Tibia 8.60. El datapack de Alkuriuis se usa como referencia de AID, UID, storages, coordenadas y diálogo; no se copia como fuente ejecutable ni se importan sus sistemas globales o contenido custom.

## Fuente y destino

- Fuente local: `C:\Users\Slayer\AppData\Local\Server860Build\Alkurius-OTServer-860.rar`.
- Árbol de referencia extraído fuera del repositorio: `C:\ASTRA Global 860\references\alkurius860-source\forgottenserver86\data`.
- Destino: `data/` de este repositorio Mateuz TFS 1.8.
- Corte de versión: Tibia 8.60. Se excluye contenido posterior aunque exista en Alkuriuis.
- Guía histórica: [índice de quests Tibia 8.60](https://tibia-wiki.com/8.60/en/quests).

## Reglas de portación

1. Confirmar la quest en el índice 8.60 y abrir su guía antes de tocar mecánicas.
2. Cruzar el script fuente con su registro XML, los AID/UID del mapa Cliente ID y el catálogo Mateuz. No convertir un UID del mapa en un storage ni copiar IDs de ítems de Alkuriuis.
3. Reimplementar con los eventos revscript y APIs de TFS 1.8. Conservar solo el comportamiento que respalda la guía; rehacer diálogos y premios custom para la forma original.
4. Incluir también las misiones que dependen de NPCs. Revisar cada diálogo, requisito, storage, entrega y retorno contra 8.60; adaptar la rama dentro del NPC Mateuz existente cuando haga falta. No sustituir NPCs Mateuz por archivos de Alkuriuis ni importar sus sistemas globales.
5. Marcar cada parte como `adaptada`, `requiere mapa`, `requiere fuente/wiki` o `pendiente de Astra`. Solo la ejecución con personajes normales confirma funcionalidad.

## Línea base del cruce automático

El reporte `initial-audit/` compara el RAR de referencia con el OTBM Cliente ID actual. Encontró 82 grupos candidatos, 2,382 objetos con AID/UID, 715 objetos con alguna acción de la referencia, 739 con movimiento, 27 NPCs cuyas ramas usan storages posteriores a 8.60 y cinco grupos detectados fuera de versión. Esta lectura es un mapa de trabajo, no una certificación de quests ni una migración terminada.

El inventario del RAR cuenta 203 acciones bajo `actions/scripts/quest`, 123 movimientos bajo `movements/scripts/quests` y 20 eventos de criatura bajo `creaturescripts/scripts/quests`; además marca 393 scripts NPC para cotejo manual. No equivalen a 346 quests: son handlers y fragmentos, algunos fuera del mapa, repetidos por cadena o posteriores a 8.60. El índice histórico tiene 202 entradas. El destino ya contiene 35 módulos agrupados en `data/scripts/quests/alkurius`; el nombre de carpeta es histórico y no significa que se haya instalado el motor o los NPCs de Alkuriuis.

El detector también registra enlaces literales entre fuentes y handlers Mateuz: en la última generación, 306 de 346 scripts tienen selectores XML y 31 tienen al menos un candidato por selector o campo literal. El número es conservador: módulos que recorren tablas o registran selectores mediante helpers no siempre exponen literales. `target_selector_candidates` nunca significa «portado» ni «probado».

## Estado de migración

La línea base no autoriza a marcar el conjunto como adaptado. Cada una de las 202 entradas 8.60 debe tener su mecánica enlazada a los objetos reales del mapa, código Mateuz y guía histórica; entradas agrupadas o cadenas se desglosan en requisitos, estado, recompensa y salida. Los módulos actuales y las pruebas ya documentadas en `tools/quest-research/` se conservan como evidencia de trabajo anterior, pero se vuelven a cotejar con el código y la guía cuando se cierre su ficha. El estado vigente de cobertura está en [`tools/quest-audit/Auditoría de cobertura 8.60.md`](../quest-audit/Auditoría%20de%20cobertura%208.60.md) y el índice granular en [`Inventario de quests 8.60.md`](../quest-audit/Inventario%20de%20quests%208.60.md).

### Primer lote estático: Draconia

Se añadieron al código Mateuz las acciones de muro, los saltos de piso, las placas cooperativas, el portal de salida y el uso del Dragonfetish; se cerraron también las ocho puertas AID 3001–3008. Se cotejaron los NPCs existentes An Old Dragonlord (White Mushroom → Dragonfetish) y Elathriel (Copper Key 3012); se alineó el cobro de la llave con `removeMoneyNpc`: Mateuz descuenta del inventario y luego del banco mediante `removeMoneyBank`. Se conservaron los NPCs Mateuz. El código está pendiente de arranque y recorrido en Astra. El estado de cada transición queda en [`ab-dendriel.md`](../quest-research/ab-dendriel.md).

El archivo `source-scripts.csv` conserva cada ruta fuente, registro XML, API legacy y candidatos Mateuz. `npc-script-candidates.csv` localiza diálogos con marcadores de quest/storage y propone el archivo homónimo de Mateuz por nombre normalizado; esa coincidencia también es solo candidata. Estos NPCs sí forman parte de la migración, pero no se copian en bloque. La lectura actual excluye contenido posterior detectado en `fuera-de-version.csv`; cada diálogo global y rama de storage debe validarse por separado para retirar los añadidos de Alkuriuis sin perder los intercambios originales de 8.60.

## QA posterior

El bot/Astra se ejecutará después de cerrar la portación estática por lotes, como pediste. Para cada quest se registrarán origen, requisito, transición, premio, salida, resultado observado y evidencia Astra. No usar GM, teleport de prueba ni datos de producción para certificar el recorrido normal.

## Inventario y avance de misiones de NPC

El primer cruce devuelve 393 scripts fuente con palabras o APIs relacionadas con quest/storage; 387 tienen una contraparte Mateuz al cruzar el nombre declarado por el XML del NPC. Esto NO significa que existan 387 misiones confirmadas ni que las 170 contrapartes fuera de `npc/crystalserver/quests/` queden excluidas: varios intercambios de quest viven dentro de NPCs de tienda, viaje o servicio. Cada candidato debe revisarse antes de descartarlo.

`initial-audit/npc-script-candidates.csv` es la cola completa de revisión: conserva cada fuente, enlace XML, contraparte sugerida, ruta/clase Mateuz y estado. La clasificación por carpeta solo ordena el trabajo; no determina si la misión está implementada. Se compararán diálogo, keywords, requisitos, storages, consumos, premios, repetición y límite 8.60, enlazando luego el NPC con su quest, mapa y guía histórica. Los únicos estados de cierre serán adaptada estáticamente, probada en Astra, no aplica (con causa) o requiere revisión humana/mapa.

Primer corte reproducible: 217 contrapartes están en la carpeta Mateuz `quests`; 127 en `shops`, 11 en `travel`, 32 en `services`, 6 no tienen contraparte. Las 170 en otras rutas siguen dentro de la cola hasta revisar el contenido, así que no se pierde ninguna misión alojada en otro tipo de NPC.

El estado individual de las 393 fuentes candidatas (incluidas las 387 con contraparte declarada/nominada) está en `initial-audit/npc-migration-status.csv`. Cien filas tienen revisión/adaptación estática (incluye limpiezas de scripts posteriores a 8.60 y candidatos sin misión); las ramas aplicables permanecen pendientes de Astra, y The Lightbearer requiere implementar su mecánica histórica completa, no portar el script custom de Alkurius. Once fuentes están fuera de alcance (A Beggar/Dark Trails post-8.60, Addoner custom, Marco Polo/Tibian Cortes custom, Marvin voting custom, Mazarius post-10.90, Navigator/Deepling post-8.60, Noozer/Cults post-8.60, Orockle/War Against the Hive 9.40 y Oblivion/Omrabas/Gravedigger of Drefia 10.10); una fuente duplicada carece de registro XML. Los otros 281 scripts siguen en triage. Los registros corresponden a scripts fuente, no a quests distintas.

El lote NPC contrastado queda en `npc-review-log.md`: 100 filas con revisión/adaptación estática (70 revisiones individuales y 30 limpiezas de contenido fuera de versión; siete scripts posteriores al corte se retiraron con cero spawns confirmados (cuatro de Forgotten Knowledge 11.02, dos de MotA/Cults y Appaloosa 9.10)), once fuentes fuera de alcance (A Beggar/Dark Trails 10.50; Addoner; Marco Polo y Tibian Cortes custom; Marvin voting custom; Mazarius 10.90; Navigator/Deepling posterior a 8.60; Noozer/Cults posterior a 8.60; Orockle/War Against the Hive 9.40; Oblivion y Omrabas/Gravedigger of Drefia 10.10) y un duplicado sin registro XML. Las ramas aplicables siguen pendientes de validación Astra; The Lightbearer aún requiere implementación histórica. Los tres spawns de Marco Polo/Tibian Cortes están pendientes de revisión en Nexa Map.
