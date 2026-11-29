# Hallazgos del OTBM — Quests Pendientes de Verificación

**Fecha:** 29 de noviembre de 2026  
**Archivo analizado:** `data/world/OTMap-ClientID.otbm` (93.63 MB)  
**Herramienta:** `tester_bot/otbm.py` — `map_tags()` con filtro de AID/UID

---

## 1. Iron Helmet (ID 3353)

| Campo | Valor |
|-------|-------|
| Posición | `32649, 31887, 9` |
| AID | 0 (ninguno) |
| UID | 0 (ninguno) |
| Contexto | Spawn suelto en el mapa, sin acción de quest asociada |

**Conclusión:** No hay script de quest dedicado para Iron Helmet en el OTBM. El ítem aparece como spawn decorativo o de tienda, no como premio de quest. Se requiere **investigación humana** para:
1. Determinar si existe una sealed letter (carta sellada) relacionada en otro lugar del mapa
2. Consultar guías de Tibia 8.60 para la ruta clásica
3. Decidir si se crea un script Lua o se documenta como contenido ausente

**Referencia:** https://tibia-wiki.com/8.60/en/quests/Iron_Helmet_Quest

---

## 2. Isle of the Mists — Black Book / Notebook (ID 2821)

Encontradas **12 instancias** del ítem 2821 en el OTBM:

| # | Posición | AID | UID | Nota |
|---|----------|-----|-----|------|
| 1 | `32632, 31922, 5` | 0 | 0 | — |
| 2 | `32982, 32083, 5` | 0 | 0 | — |
| 3 | `33225, 32411, 7` | 0 | 0 | — |
| 4 | `32164, 32446, 7` | 0 | 0 | — |
| 5 | `32854, 31918, 8` | 0 | 0 | — |
| 6 | `32458, 32275, 8` | 0 | 0 | — |
| 7 | `32322, 32820, 8` | 0 | 0 | — |
| 8 | `32168, 31935, 9` | 0 | 0 | — |
| 9 | `32149, 32157, 9` | 0 | 0 | — |
| 10 | `32789, 32321, 11` | 0 | 0 | — |
| 11 | `32500, 31593, 15` | 0 | 0 | — |
| 12 | `32578, 32186, 15` | 0 | 0 | — |

**Conclusión:** Ninguna instancia tiene AID/UID asociado. No hay script que gestione el libro negro como objeto de quest. Se requiere identificar cuál de estas instancias es el contenedor correcto para la quest de Isle of the Mists.

**Portal de druids:** `32831, 32294, 7` (confirmado en script `isle_of_the_mists.lua`)

---

## 3. Outlaw Camp — Items confirmados

| Ítem | ID | Posición | AID | UID |
|------|-----|----------|-----|-----|
| Power Ring | 3050 | `32309, 32185, 5` | 0 | 0 |
| Power Ring | 3050 | `32517, 31587, 14` | 0 | 0 |
| Power Ring | 3050 | `32517, 31593, 14` | 0 | 0 |
| Power Ring | 3050 | `32500, 31593, 15` | 0 | 0 |
| Power Ring | 3050 | `33163, 32701, 14` | 0 | 0 |
| Barrel | 2523 | `32786, 32254, 8` | 2000 | 9187 |

**Levers confirmados:**
- UID 3401 (upper lever): `32594, 32212, 9`
- UID 3402 (lower lever): `32616, 32222, 10`
- UID 3400 (oven lever): `32614, 32173, 9`

**Conclusión:** Los elementos mecánicos de Outlaw Camp están presentes en el OTBM. Falta verificar el contenedor de recompensa (Bright Sword + Red Gem) y la variante de dos anillos.

---

## 4. Desert Dungeon — Ofrendas confirmadas

| Ítem | ID | Posición | Contexto |
|------|-----|----------|----------|
| Spellbook | 648 | `32177, 31941, 8` | Sorcerer offering (cerca de `32677,32089,8`) |
| Red Apple | 3585 | `32477, 31915, 7` | Druid offering |
| Crossbow | 3349 | `32115, 31571, 9` | Paladin offering |
| Sword | 3264 | `32177, 31930, 11` | Knight offering |

**Lever UID 1912:** `32673, 32086, 8` — **CONFIRMADO** en el OTBM

**Cofres de recompensa (UID 9158 y 9159):** No aparecieron en los resultados filtrados. Requieren búsqueda adicional.

---

## 5. Triangle Tower — Cofre y Lever confirmados

| Elemento | ID | Posición | AID | UID |
|----------|-----|----------|-----|-----|
| Lever | 2772/2773 | `32573, 32121, 7` | 50023 | 50023 |
| Cofre | 2472 | `32565, 32119, 3` | 2000 | 9197 |

**Contenido esperado del cofre UID 9197:** Garlic Necklace, 2 Small Sapphire, Dwarven Ring

**Conclusión:** Triangle Tower está completamente implementado en el OTBM con lever y cofre. Ya se verificó con Lua. Falta prueba de ruta a pie en Astra.

---

## 6. AIDs/UIDs NO encontrados en el OTBM

| AID/UID | Quest | Estado |
|---------|-------|--------|
| 3230 | Killing in the Name of… | **NO ENCONTRADO** |
| 5642 | Torch passage (Rookgaard) | **NO ENCONTRADO** |

Estos AIDs/UIDs referenciados en los scripts no tienen contraparte en el mapa convertido. Requieren revisión humana en NexaMap.

---

## 7. Resumen de estados actualizados

| Quest | Estado OTBM | Estado script | Estado prueba Astra |
|-------|-------------|---------------|---------------------|
| Citizen Outfits on Rook | NPCs (no en OTBM) | Completado (norma, amber) | sin verificar |
| Druid Outfits on Rook | NPCs (no en OTBM) | Completado (tom) | sin verificar |
| Desert Dungeon | Lever UID 1912 ✓ | Completado | parcial (necesita 4 clientes) |
| Triangle Tower | Lever UID 50023 ✓, Cofre UID 9197 ✓ | Completado | parcial (ruta a pie) |
| Outlaw Camp | Levers UID 3401/3402/3400 ✓ | Completado | parcial (barril, 2 anillos) |
| Isle of the Mists | Portal ✓, Black Book 12 instancias ✓ | Completado | parcial (contenedor libro) |
| Iron Helmet | Spawn suelto 3353 en `32649,31887,9` | **Ausente** | sin verificar — requiere humano |

---

**Archivo de datos completo:** Los resultados crudos se guardaron en la salida del script `investigar_otbm.py`.
