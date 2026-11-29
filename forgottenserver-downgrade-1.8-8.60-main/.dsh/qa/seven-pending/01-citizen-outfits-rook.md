# Plan de Prueba — Citizen Outfits on Rook

**Estado:** sin verificar (pendiente de ejecución en Astra)  
**Referencia:** https://tibia-wiki.com/8.60/en/quests/Citizen_Outfits_Quest_on_Rook  
**Scripts:** `data/npc/crystalserver/shops/mixed/norma.lua`, `amber.lua`, `hanna.lua`, `lubo.lua`

## Requisitos y accesos
- Personaje en Rookgaard, nivel 8+, sin vocación o con vocación
- Acceso a la Academia de Rookgaard
- NPCs: Norma (bar), Amber (tienda), Hanna (joyería), Lubo (tienda)

## Storage IDs a verificar (antes y después)
| Storage | Clave | Valor inicial | Valor esperado tras completar |
|---------|-------|---------------|-------------------------------|
| Storage.Quest.U7_8.CitizenOutfitsRook.AddonHatRook | AddonHatRook | 0 (o inexistente) | 2 (sombrero completado) |
| Storage.Quest.U7_8.CitizenOutfitsRook.MissionHatRook | MissionHatRook | 0 | 0 (se resetea tras entrega) |
| Storage.Quest.U7_8.CitizenOutfitsRook.AddonBackpackRook | AddonBackpackRook | 0 | 2 (mochila completada) |
| Storage.Quest.U7_8.CitizenOutfitsRook.MissionBackpackRook | MissionBackpackRook | 0 | 4 (se resetea tras entrega) |
| Storage.Quest.U7_8.CitizenOutfits.AddonHat | AddonHat | 0 | 2 (sombrero de Hanna) |
| Storage.Quest.U7_8.CitizenOutfits.AddonBackpack | AddonBackpack | 0 | 2 (mochila de Lubo) |

## Ítems necesarios
| Ítem | ID | Cantidad | Obtención |
|------|-----|----------|-----------|
| Legion Helmet | 3374 | 1 | Compra o drop |
| Chicken Feathers | 5890 | 100 | Drop de chickens |
| Honeycombs | 5902 | 50 | Drop de bees/bears |
| Minotaur Leather | 5878 | 100 | Drop de minotaurs |

## Pasos para probar en Astra

### Paso 1 — Norma: inicio del addon de sombrero
1. Ir a Norma en su bar en Rookgaard
2. Decir: `hi → addon → yes`
3. Resultado esperado: Norma pide legion helmet, 100 chicken feathers, 50 honeycombs
4. Storage `AddonHatRook` debe pasar a 1, `MissionHatRook` a 1

### Paso 2 — Norma: entrega del sombrero
1. Tener en inventario: Legion Helmet (3374), 100 Chicken Feathers (5890), 50 Honeycombs (5902)
2. Decir: `yes`
3. Resultado esperado: Norma consume los ítems, aplica addon 2 al outfit 136 y 128
4. Storage `AddonHatRook` debe ser 2, `MissionHatRook` debe ser 0

### Paso 3 — Amber: inicio del addon de mochila
1. Ir a Amber en la Academia de Rookgaard
2. Decir: `addon → yes`
3. Resultado esperado: Amber pide 100 minotaur leather
4. Storage `AddonBackpackRook` debe pasar a 1, `MissionBackpackRook` a 1

### Paso 4 — Amber: entrega de la mochila (primera parte)
1. Tener 100 Minotaur Leather (5878) en inventario
2. Decir: `yes`
3. Resultado esperado: Amber consume los ítems, establece timer de 2 horas
4. Storage `AddonBackpackRook` debe ser 2, `AddonBackpackRookTimer` = os.time() + 7200

### Paso 5 — Amber: entrega de la mochila (después de 2 horas)
1. Esperar 2 horas reales (o manipular storage para prueba acelerada)
2. Decir: `addon → yes`
3. Resultado esperado: Amber aplica addon 2 al outfit 136 y 128
4. Storage `AddonBackpackRook` debe ser 3

## Casos borde
- Sin capacidad libre: Norma/Amber rechaza el canje, jugador conserva ítems
- Ítems insuficientes: mensaje de error correspondiente
- Segundo intento tras completar: rechazo ("ya tengo un sombrero/mochila")

## Evidencia requerida
- Log de Astra con mensajes de cada NPC
- Captura de storage antes y después
- Confirmación de addons aplicados en el outfit del personaje

---
*No implementado en esta sesión. Pendiente de ejecución en Astra.*