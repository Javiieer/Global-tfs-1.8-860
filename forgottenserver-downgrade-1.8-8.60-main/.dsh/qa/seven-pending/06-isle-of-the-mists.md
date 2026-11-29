# Plan de Prueba — Isle of the Mists

**Estado:** parcial (portal de druids y esmeraldas probadas, pendiente contenedor del libro negro)  
**Referencia:** https://tibia-wiki.com/8.60/en/quests/Isle_of_the_Mists  
**Scripts:** `data/scripts/quests/alkurius/isle_of_the_mists.lua`

## Datos conocidos (verificados en OTBM y script)

| Elemento | Posición | Notas |
|----------|----------|-------|
| Mainland Portal (stepin) | `32831, 32294, 7` | Solo druids pueden permanecer |
| Island Arrival | `32858, 32336, 7` | Llegada a la isla |
| Portal de salida | `32566, 32120, 8` → `32569, 32110, 7` | Desde sótano si el muro se cierra |

## Black Book / Notebook (Client ID 2821) — 12 instancias en el OTBM

| # | Posición | AID | UID | ¿Contenedor correcto? |
|---|----------|-----|-----|----------------------|
| 1 | `32632, 31922, 5` | 0 | 0 | Pendiente de verificar |
| 2 | `32982, 32083, 5` | 0 | 0 | Pendiente de verificar |
| 3 | `33225, 32411, 7` | 0 | 0 | Pendiente de verificar |
| 4 | `32164, 32446, 7` | 0 | 0 | Pendiente de verificar |
| 5 | `32854, 31918, 8` | 0 | 0 | Pendiente de verificar |
| 6 | `32458, 32275, 8` | 0 | 0 | Pendiente de verificar |
| 7 | `32322, 32820, 8` | 0 | 0 | Pendiente de verificar |
| 8 | `32168, 31935, 9` | 0 | 0 | Pendiente de verificar |
| 9 | `32149, 32157, 9` | 0 | 0 | Pendiente de verificar |
| 10 | `32789, 32321, 11` | 0 | 0 | Pendiente de verificar |
| 11 | `32500, 31593, 15` | 0 | 0 | Pendiente de verificar |
| 12 | `32578, 32186, 15` | 0 | 0 | Pendiente de verificar |

**Conclusión del OTBM:** Ninguna instancia tiene AID/UID asociado. Ninguna tiene script de quest vinculado. Se requiere intervención humana para identificar cuál es el contenedor correcto del libro negro.

## Storage IDs a verificar
| Storage | Clave | Valor esperado |
|---------|-------|----------------|
| (quest sin storage dedicado en script actual) | — | — |

## Pasos para probar en Astra

### Paso 1 — Acceso a la isla
1. Ir al portal en `32831,32294,7` (Plains of Havoc)
2. Si es druid: entrar a la isla, llegar a `32858,32336,7`
3. Si NO es druid: ser teletransportado de vuelta con mensaje "Only druids can enter the Isle of the Mists."

### Paso 2 — Esmeraldas
1. Recoger las dos esmeraldas de cobro único
2. Segundo intento: rechazo

### Paso 3 — Libro negro
1. Identificar el contenedor exacto del libro negro (Client ID 2821) en el OTBM (ver tabla arriba)
2. Cobrar el libro negro

### Paso 4 — Regreso
1. Volver a Plains of Havoc desde la isla

## Casos pendientes
- Identificar contenedor exacto del libro negro en el mapa (12 candidatos sin AID/UID)
- Verificar regreso a pie (no solo teleport)
- Probar con personaje no-druid el rechazo del portal

## Evidencia requerida
- Log de Astra con acceso al portal (druid y no-druid)
- Confirmación de esmeraldas de cobro único
- Identificación del contenedor del libro negro (coordenadas exactas)

---
*Portal de druids y esmeraldas probadas en Astra. Pendiente: contenedor del libro negro, regreso completo.*