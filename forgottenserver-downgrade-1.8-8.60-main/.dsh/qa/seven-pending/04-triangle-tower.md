# Plan de Prueba — Triangle Tower

**Estado:** parcial (motor verificado, pendiente ruta a pie en Astra)  
**Referencia:** https://tibia-wiki.com/8.60/en/quests/Triangle_Tower_Quest  
**Scripts:** `data/scripts/quests/alkurius/classic_passages.lua` (registro de pasaje UID 50023)

## Datos conocidos (verificados en motor y pasajes-clasicos.md)
| Elemento | Valor |
|----------|-------|
| Palanca | UID 50023 en `32573,32121,7` |
| Obstáculo (muro) | `32566,32119,7` (ID 1270) |
| Cofre recompensa | UID 9197 en `32565,32119,3` |
| Contenido cofre | Garlic Necklace, 2 Small Sapphire, Dwarven Ring |
| Portal de salida | `32566,32120,8` → `32569,32110,7` |
| Ubicación | Jakundaf Desert, al norte |

## Storage IDs a verificar
| Storage | Clave | Valor esperado |
|---------|-------|----------------|
| (quest sin storage dedicado en script actual) | — | — |

## Pasos para probar en Astra

### Paso 1 — Llegada a la torre
1. Caminar a Jakundaf Desert, localizar Triangle Tower en `32573,32121,7`
2. Verificar presencia del lever UID 50023

### Paso 2 — Apertura de la entrada
1. Usar el lever (transforma 2772 → 2773)
2. Resultado esperado: muro en `32566,32119,7` se retira

### Paso 3 — Acceso al cofre
1. Entrar y subir al cofre UID 9197 en `32565,32119,3`
2. Resultado esperado: obtener Garlic Necklace, 2 Small Sapphire, Dwarven Ring
3. Segundo intento: rechazo ("already claimed")

### Paso 4 — Salida
1. Si el muro se cerró, bajar al sótano
2. Usar portal en `32566,32120,8` para salir en `32569,32110,7`

## Casos borde
- Muro cerrado con jugador dentro: usar portal de salida del sótano
- Segundo cobro del cofre: rechazo
- Ruta a pie desde Jakundaf Desert: pendiente de verificar

## Evidencia requerida
- Log de Astra con apertura de lever, acceso al cofre, y salida
- Confirmación de contenido del cofre (2 Small Sapphire en pila)

---
*Motor verificado con 4 personajes de prueba. Queda pendiente: ruta completa a pie desde Jakundaf Desert, prueba con personaje normal (no admin), y dos salidas.*