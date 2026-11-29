# Plan de Prueba — Desert Dungeon

**Estado:** sin verificar (pendiente de ejecución en Astra con 4 conexiones reales)  
**Referencia:** https://tibia.fandom.com/wiki/The_Desert_Dungeon_Quest  
**Scripts:** `data/scripts/quests/alkurius/desert_dungeon.lua`

## Requisitos y accesos
- 4 personajes, uno por cada vocación clásica (Sorcerer, Druid, Paladin, Knight)
- Todos nivel 20+
- Ubicación: Desert Dungeon, Jakundaf Desert

## Storage IDs a verificar
| Storage | Clave | Valor esperado tras completar |
|---------|-------|-------------------------------|
| (quest no usa storage persistente, solo teleport grupal) | — | — |

## Configuración del ritual (del script desert_dungeon.lua)
| Vocación | Stand (x,y,z) | Altar (x,y,z) | Ítem (ID) | Goal (x,y,z) |
|----------|---------------|---------------|-----------|--------------|
| Sorcerer (1) | 32677,32089,8 | 32679,32089,8 | Spellbook 648 | 32671,32071,8 |
| Druid (2) | 32669,32089,8 | 32667,32089,8 | Red Apple 3585 | 32673,32071,8 |
| Paladin (3) | 32673,32085,8 | 32673,32083,8 | Crossbow 3349 | 32670,32071,8 |
| Knight (4) | 32673,32093,8 | 32673,32094,8 | Sword 3264 | 32672,32071,8 |

Lever: UID 1912 en `32673,32086,8`

## Pasos para probar en Astra

### Paso 1 — Posicionamiento
1. Cada personaje se para en su tile de stand correspondiente
2. Colocar la ofrenda correcta en cada altar

### Paso 2 — Activación del lever
1. Cualquier personaje usa el lever UID 1912 en `32673,32086,8`
2. Resultado esperado: los 4 participantes son teletransportados a sus goal positions
3. Las ofrendas son consumidas (remove 1)

### Paso 3 — Salida
1. Desde la sala goal, encontrar la salida de regreso

## Casos borde
- Nivel < 20: rechazo ("You need a level 20 player of each classic vocation")
- Vocación incorrecta en un stand: rechazo
- Ofrenda faltante en un altar: rechazo ("An altar is missing its offering.")
- Goal obstructido: rechazo ("The destination is obstructed.")
- Si un teleport falla: reversión de los ya movidos

## Cofres de recompensa
| Cofre UID | Posición | Contenido |
|-----------|----------|-----------|
| 9158 | 32668,32069,8 | Platinum Coin (3035) |
| 9159 | 32675,32069,8 | Bolsa 2857 |

Ambos con cobro único por personaje.

## Evidencia requerida
- Log de Astra mostrando los 4 personajes en sus stand positions
- Confirmación de teleport grupal exitoso
- Confirmación de cobro único en cofres
- Prueba de reversión si un traslado falla

---
*Ya probado con LuaJIT (sin 4 conexiones reales). Pendiente de verificación en Astra con 4 clientes.*