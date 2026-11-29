# Plan de Prueba — Druid Outfits on Rook

**Estado:** sin verificar (pendiente de ejecución en Astra)  
**Referencia:** https://tibia-wiki.com/8.60/en/quests/Druid_Outfits_Quest_on_Rook  
**Scripts:** `data/npc/crystalserver/shops/mixed/tom.lua`

## Requisitos y accesos
- Personaje en Rookgaard
- NPC: Tom the Tanner (su casa al suroeste de la Academia)

## Storage IDs a verificar
| Storage | Clave | Valor inicial | Valor esperado |
|---------|-------|---------------|----------------|
| Storage.Quest.U7_8.DruidOutfitsRook.DruidBodyAddonRook | DruidBodyAddonRook | 0 | 2 (completado) |

## Ítems necesarios
| Ítem | ID | Cantidad |
|------|-----|----------|
| Bear Paw | 5896 | 50 |
| Wolf Paw | 5897 | 50 |

## Pasos para probar en Astra

### Paso 1 — Tom: inicio de la misión
1. Ir a la casa de Tom (suroeste de la Academia)
2. Decir: `addon`
3. Resultado esperado: Tom ofrece añadir bear paws y wolf paws al outfit
4. Storage `DruidBodyAddonRook` debe pasar a 1

### Paso 2 — Tom: entrega de las patas
1. Tener 50 Bear Paws (5896) y 50 Wolf Paws (5897) en inventario
2. Decir: `paws` o `bear paws`, luego `yes` cuando Tom pregunte
3. Resultado esperado: Tom consume 50 de cada ítem, aplica addon 1 al outfit 148 y 144
4. Storage `DruidBodyAddonRook` debe ser 2

## Casos borde
- Ítems insuficientes: Tom dice "You don't have all items."
- Segundo intento: Tom dice "Sorry, but I can only make one backpack per person" (adaptado a druid outfit)

## Evidencia requerida
- Log de Astra con la conversación completa con Tom
- Confirmación de addons de druid aplicados

---
*No implementado en esta sesión. Pendiente de ejecución en Astra.*