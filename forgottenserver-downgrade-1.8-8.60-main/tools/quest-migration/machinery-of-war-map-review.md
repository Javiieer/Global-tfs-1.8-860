# Machinery of War: inventario del mapa Mateuz

Mapa revisado: `data/world/OTMap-ClientID.otbm` (SHA-256 `ff8a454a8228800c69440eca08805149844acc306ce7aa219d5aa13bc36dad89`). El escaneo es de lectura solamente; no se modificó el OTBM. Se usó el parser `tools/quest-audit/auditar.py` con selector de IDs.

## Paredes rotas de los seis sitios

Los cuatro centros de outpost y los dos centros de pared se cotejaron con las posiciones de `Marks.lua` de Alkuriuis. Los rótulos agrupan cada pared por el centro más cercano; esta agrupación geométrica requiere confirmación visual en Nexa/Astra antes de ejecutar la mecánica. IDs Mateuz presentes: `6280–6283` (broken brick wall según `data/items/items.xml`).

### Outpost A (32774, 31777, 7) — 7 segmentos

`32771,31778,7` (item 6283), `32771,31779,7` (item 6281), `32775,31774,7` (item 6280), `32775,31780,7` (item 6280), `32776,31775,7` (item 6283), `32776,31778,7` (item 6283), `32776,31779,7` (item 6281)

### Outpost B (32795, 31734, 7) — 7 segmentos

`32793,31735,7` (item 6283), `32793,31736,7` (item 6281), `32797,31731,7` (item 6280), `32797,31737,7` (item 6280), `32798,31732,7` (item 6283), `32798,31735,7` (item 6283), `32798,31736,7` (item 6281)

### Outpost C (32793, 31816, 7) — 7 segmentos

`32791,31816,7` (item 6283), `32791,31817,7` (item 6281), `32792,31818,7` (item 6280), `32795,31812,7` (item 6280), `32795,31818,7` (item 6280), `32796,31813,7` (item 6283), `32796,31816,7` (item 6283)

### Outpost D (32855, 31819, 7) — 7 segmentos

`32852,31820,7` (item 6283), `32853,31816,7` (item 6280), `32853,31822,7` (item 6282), `32856,31822,7` (item 6280), `32857,31817,7` (item 6283), `32857,31820,7` (item 6283), `32857,31821,7` (item 6281)

### Wall A (32812, 31792, 7) — 8 segmentos

`32808,31789,7` (item 6282), `32810,31789,7` (item 6282), `32811,31793,7` (item 6283), `32812,31794,7` (item 6282), `32813,31794,7` (item 6282), `32814,31794,7` (item 6282), `32815,31797,7` (item 6283), `32815,31798,7` (item 6283)

### Wall B (32802, 31775, 7) — 8 segmentos

`32798,31769,7` (item 6282), `32799,31769,7` (item 6282), `32800,31769,7` (item 6282), `32801,31772,7` (item 6283), `32803,31774,7` (item 6282), `32804,31774,7` (item 6282), `32805,31777,7` (item 6283), `32805,31778,7` (item 6283)

Total observado: **44 segmentos**; 7 en cada outpost y 8 en cada pared, 44 en conjunto. Esto coincide con el tope de 44 kits que describe la guía. Las transformaciones originales `1025/1026` se traducen en el sidecar server-ID de `OTMap.otbm` a IDs Mateuz `1270/1271`; el item 7785 es el Bricklayers’ Kit de Mateuz. No se implementó el handler aún: falta fijar el modelo correcto de cooldown global y respuesta de asalto antes de conceder progreso.

## Disparadores y maquinaria

AID `45210` hallado en los objetos de los planes: [(8070, (32974, 31773, 8), 45210, 0), (8071, (32975, 31773, 8), 45210, 0)]. Los planes son implementables sin añadir un UID inventado. Conteos del selector exacto de la fuente en la zona: `5609` (catapult) = 11; `5697` (ballista) = 9; wheels `5701/5702/5703` = 6/6/6. La guía solicita 8 catapultas, 8 balistas y 6 ruedas; los conteos de targets fuente exceden o no corresponden directamente a esas unidades. No se debe incrementar la misión con cada sprite componente. El siguiente paso es identificar los puntos de uso por máquina (y las seis ruedas físicas) en Nexa contra el mapa visual antes del handler de la tarea 2.

## IDs de referencia

- Mateuz `items.xml`: fire bug `5467`, bricklayers’ kit `7785`, broken brick walls `6280–6283`, brick walls `1270–1280`, catapults `5597–5612`, ballistae `5692–5703`.
- En el mapa viejo server-ID, `OTMap.otbm.item-ids.tsv` registra `5468→5467` (Fire Bug), `8613→7785` (Bricklayers’ Kit), `6281→6280`, `6282→6281`, `6283→6282`, `6284→6283`, `1025→1270`, `1026→1271`, `5609→5608`, `5697→5697`. La selección final debe respetar el mapa activo `OTMap-ClientID.otbm`, no importar sin revisión los selectores del OTBM viejo.
- Historia/mecánicas: [Machinery of War, introducida en 8.20](https://tibia.gg/pt-br/wiki/machinery-of-war-quest), con nivel 50, seis sitios, 44 kits, 8/8/6 máquinas y repetición/cooldowns descritos en la guía.
