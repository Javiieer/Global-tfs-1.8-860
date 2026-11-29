# Plan de Prueba — Isle of the Mists

**Estado:** parcial (portal de druids y esmeraldas probadas, pendiente contenedor del libro negro)  
**Referencia:** https://tibia-wiki.com/8.60/en/quests/Isle_of_the_Mists  
**Scripts:** `data/scripts/quests/alkurius/isle_of_the_mists.lua`

## Datos conocidos (del script isle_of_the_mists.lua)
| Elemento | Posición |
|----------|----------|
| Mainland Portal (stepin) | `32831,32294,7` |
| Island Arrival | `32858,32336,7` |
| Restricción | Solo druids pueden permanecer; no-druids son teletransportados de vuelta |

## Storage IDs a verificar
| Storage | Clave | Valor esperado |
|---------|-------|----------------|
| (quest sin storage dedicado en script actual) | — | — |

## Ítems conocidos
| Ítem | Client ID | Notas |
|------|-----------|-------|
| Libro negro | 2821 | Contenedor exacto pendiente de identificar en el OTBM |
| Esmeraldas | — | Cobro único, ya probado |

## Pasos para probar en Astra

### Paso 1 — Acceso a la isla
1. Ir al portal en `32831,32294,7` (Plains of Havoc)
2. Si es druid: entrar a la isla, llegar a `32858,32336,7`
3. Si NO es druid: ser teletransportado de vuelta con mensaje "Only druids can enter the Isle of the Mists."

### Paso 2 — Esmeraldas
1. Recoger las dos esmeraldas de cobro único
2. Segundo intento: rechazo

### Paso 3 — Libro negro
1. Identificar el contenedor del libro negro (Client ID 2821) en el OTBM
2. Cobrar el libro negro

### Paso 4 — Regreso
1. Volver a Plains of Havoc desde la isla

## Casos pendientes
- Identificar contenedor exacto del libro negro en el mapa
- Verificar regreso a pie (no solo teleport)
- Probar con personaje no-druid el rechazo del portal

## Evidencia requerida
- Log de Astra con acceso al portal (druid y no-druid)
- Confirmación de esmeraldas de cobro único
- Identificación del contenedor del libro negro (coordenadas y UID)

---
*Portal de druids y esmeraldas probadas en Astra. Pendiente: contenedor del libro negro, regreso completo.*