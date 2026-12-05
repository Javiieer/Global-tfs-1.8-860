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

El estado individual de las 393 fuentes candidatas (incluidas las 387 con contraparte declarada/nominada) esta en initial-audit/npc-migration-status.csv: 146 filas con revision/adaptacion estatica, 9 con revision parcial, 16 sin misión clásica/fuera de alcance, 219 pendientes de triage, 2 con migracion integral pendiente y 1 fuente sin registro XML que requiere confirmar uso en mapa. Son scripts fuente, no misiones distintas. Ninguna fila queda probada en Astra solo por revision estatica.

El lote NPC contrastado queda en npc-review-log.md: 146 filas con revision/adaptacion estatica, 9 revisiones parciales, 16 sin misión clásica/fuera de alcance, 219 pendientes de triage, 2 migraciones integrales pendientes (Rapanaio / Isle of Evil y Halvar / Svargrond Arena) y 1 fuente sin registro XML. Billy tiene revisión estática del intercambio repetible de pan por Small Health Potion; Bolfona/Frafnar tienen cotejado el handoff de Sweet as Chocolate Cake y la apertura de la mina oeste; Boozer tiene añadido el llenado de botella y premio de The Ultimate Booze. Carina tiene revisado el susto del toy mouse y el intercambio de la carta por el collar. Charlotta tiene cotejado el pago de 200 gp y el reporte de la contraseña a Eleonore. Broken Servant Sentry se excluyó por ser contenido 9.10 sin spawn en este mapa. Bozo tiene revisada solo la Mision 10; Awareness of the Emperor tiene revisión estática de los handoffs de misiones 11-12. Sven tiene corregidos cierres de quest log; Hjaern, Santiago, Lee'Delle, Tom (addon de Rook) y Berenice (Calassa) tienen adaptación estática; Angus y Mortimer tienen revisión parcial de dos handoffs del Explorer Society; Barry tiene revisión estática de su reporte y paso entre quarters; los siete guardias de Yalahar tienen cotejo estático de reportes y rutas, con una corrección de diálogo en Peter; Ceiron, Ustan y A Majestic Warwolf tienen cotejo estático de sus ramas NPC de Druid Outfits Quest; Bo'Ques y Fa'Hradin tienen cotejo de las misiones Marid 1–2, y Gabel cuenta con el handler UID 3024 portado para el intercambio de lámparas (Astra pendiente); Dermot, Benjamin, Chrystal, Dove, Liane y Talphion tienen revisión estática de ramas Postman Missions 05–07; Kevin, Hugo y Kroox siguen parciales por otras ramas no revisadas; el contador de Mission 07 y la derivación Lokur→Kroox se corrigieron. Bron tiene cotejo estático de su rama clásica de Barbarian Outfits. Budrik queda parcial: To Outfox y Turmoil of War coinciden estáticamente y el marcador compartido `JOIN_STOR` ya se mapeó a `PlayerStorageKeys.killingInTheNameOfJoin=100157`; faltan recorrido normal, contadores y marcadores del mapa. Daniel Steelsoul tiene revisión estática de Against the Spider Cult y cuatro entregas clásicas de Killing in the Name Of; falta verificar mapa/kill events en Astra. Bunny Bonecrusher queda parcial: la fuente Alkuriuis no tiene misión; el flujo Tower Defence existente en Mateuz falta auditar junto a Thanita y sus acciones. Brodrosch conserva rutas clásicas a Cormaya/Farmine, la transición del cartero y elimina Gnomprona (12.90). Azalea no tiene misión 8.60 en la fuente y se retiró su rama Adventurer Stone 9.80. Barnabas Dee y Barazbaz solo contienen Dark Trails/Oramond 10.50; se eliminaron los scripts sin spawn actual. Hyacinth no tiene misión clásica en la fuente y su rama Rookie Guard 9.10 queda excluida. Baxter queda parcial: Machinery of War (8.20); el scan del OTBM activo halló 44 paredes rotas y AID 45210 en los planes, pero los selectores de máquinas exceden los objetivos de la guía. Ver `machinery-of-war-map-review.md`; falta revisión visual, cooldown/raid y port funcional. La revisión estática no equivale a validación Astra; el conteo es de scripts, no de misiones unicas.
