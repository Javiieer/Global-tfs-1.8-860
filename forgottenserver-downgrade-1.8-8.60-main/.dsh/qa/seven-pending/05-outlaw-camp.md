# Plan de Prueba — Outlaw Camp

**Estado:** parcial (mecánica principal probada, pendiente traslado del barril por la torre y variante de dos anillos)  
**Referencia:** https://tibia-wiki.com/8.60/en/quests/The_Outlaw_Camp_Quest  
**Scripts:** `data/scripts/quests/alkurius/outlaw_circuit.lua` (UID 3401, 3402), `outlaw_oven.lua` (UID 3400)

## Datos conocidos (del script outlaw_circuit.lua)
| Elemento | Posición | ID |
|----------|----------|-----|
| Upper Lever | `32594,32212,9` | 2772/2773, UID 3401 |
| Lower Lever | `32616,32222,10` | 2772/2773, UID 3402 |
| Tray | `32594,32214,9` | — |
| Receiver | `32613,32220,10` | — |
| Orc Passage (muro 1271) | `32604,32216,9` | — |
| Barrel Slot | `32614,32209,10` | — |
| Reward Passage (muro 1270) | `32614,32205,10` | — |
| Movable Stone | `32614,32206,10` | 1791/1270 |
| Burn Position | `32615,32221,10` | — |
| Ring ID | 3050 (Power Ring) | — |
| Barrel ID | 2523 | — |
| Fire ID | 2118 (Fire Field) | — |

## Script outlaw_oven.lua
| Elemento | Posición | ID |
|----------|----------|-----|
| Lever | `32614,32173,9` | 2772/2773, UID 3400 |
| Oven (closed) | `32623,32188,9` | 2535/2536 |
| Oven (open) | `32623,32189,9` | 2535/2536 |

## Storage IDs a verificar
| Storage | Clave | Valor esperado |
|---------|-------|----------------|
| (quest sin storage dedicado en script actual) | — | — |

## Pasos para probar en Astra

### Paso 1 — Mecanismo del anillo (Upper Lever UID 3401)
1. Colocar Power Ring (3050) en el tray `32594,32214,9`
2. Usar el lever superior en `32594,32212,9`
3. Resultado esperado: anillo se mueve al receiver `32613,32220,10`, muro de orco se retira

### Paso 2 — Mecanismo del barril y horno (Lower Lever UID 3402)
1. Colocar barril (2523) en barrel slot `32614,32209,10`
2. Usar el lever inferior en `32616,32222,10`
3. Resultado esperado: piedra se transforma en muro, pared de recompensa se retira, fuego se crea

### Paso 3 — Horno (UID 3400)
1. Usar lever del horno en `32614,32173,9`
2. Resultado esperado: horno se mueve de closed a open position

### Paso 4 — Recompensa
1. Acceder al área de recompensa tras retirar muro
2. Cobrar Bright Sword y Red Gem (cobro único)
3. Segundo intento: rechazo

## Casos pendientes (según auditoría)
- Traslado del barril original de la superficie hasta `32598,32200,8`
- Transferencia del barril por la torre hasta el circuito
- Variante de dos anillos (dos Power Rings)

## Evidencia requerida
- Log de Astra con activación de ambos levers
- Confirmación de cobro único de recompensa
- Prueba de variante de dos anillos

---
*Mecánica de levers probada en Lua. Pendiente: ruta completa con barril, variante de dos anillos, verificación en Astra.*