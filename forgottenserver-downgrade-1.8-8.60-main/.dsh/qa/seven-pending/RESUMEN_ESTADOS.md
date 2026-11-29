# Resumen de Estados — 7 Quests Pendientes de Verificación

**Fecha:** 29 de noviembre de 2026  
**Rama:** `codex/qa-seven-pending-quests`  
**Servidor:** Mateuz TFS 1.8, protocolo 8.60, mapa Client ID  
**Cliente de prueba:** Astra (a través de Tester Bot)  
**OTBM analizado:** `data/world/OTMap-ClientID.otbm` (93.63 MB)

## Tabla de estados

| # | Quest | Estado OTBM | Estado script | Estado prueba Astra | Causa / Observación |
|---|-------|-------------|---------------|---------------------|---------------------|
| 1 | Citizen Outfits on Rook | NPCs (no en OTBM) | Completado (norma, amber, hanna, lubo) | sin verificar | Scripts completos. Requiere ejecución en Astra con materiales y timer de 2h. |
| 2 | Druid Outfits on Rook | NPCs (no en OTBM) | Completado (tom) | sin verificar | Script completo. Requiere 50 bear paws + 50 wolf paws. |
| 3 | Desert Dungeon | Lever UID 1912 ✓ en `32673,32086,8` | Completado (`desert_dungeon.lua`) | parcial | Motor y Lua verificados. Falta prueba con 4 conexiones reales en Astra (nivel 20+). |
| 4 | Triangle Tower | Lever UID 50023 ✓ en `32573,32121,7`; Cofre UID 9197 ✓ en `32565,32119,3` | Completado (`classic_passages.lua`) | parcial | Motor y cofre verificados. Falta ruta a pie completa y prueba con personaje normal. |
| 5 | Outlaw Camp | Levers UID 3401/3402/3400 ✓; Power Ring 3050 ✓; Barrel 2523 ✓ | Completado (`outlaw_circuit.lua`, `outlaw_oven.lua`) | parcial | Mecánica de levers verificada. Falta traslado del barril por la torre y variante de dos anillos. |
| 6 | Isle of the Mists | Portal ✓ en `32831,32294,7`; Black Book 2821 en 12 posiciones (sin AID/UID) | Completado (`isle_of_the_mists.lua`) | parcial | Portal y esmeraldas probados. Falta identificar contenedor del libro negro entre 12 candidatos. |
| 7 | Iron Helmet | Spawn suelto 3353 en `32649,31887,9` (sin AID/UID) | **Ausente** | sin verificar — requiere humano | No hay script dedicado. No hay coordenadas de quest conocidas. Require investigación en OTBM y fuentes 8.60. |

## Estados definidos
- **paso confirmado:** Mecánica principal verificada en Astra con personaje normal, persistencia y cobro único confirmados.
- **bloqueado con causa confirmada:** Se identificó la causa del bloqueo (script faltante, NPC no cargado, coordenada incorrecta).
- **parcial:** Parte de la mecánica verificada, faltan tramos o pruebas específicas.
- **sin verificar:** No hay evidencia de ejecución en Astra.

## Archivos de plan detallado
- `01-citizen-outfits-rook.md`
- `02-druid-outfits-rook.md`
- `03-desert-dungeon.md`
- `04-triangle-tower.md`
- `05-outlaw-camp.md`
- `06-isle-of-the-mists.md`
- `07-iron-helmet.md`
- `OTBM_HALLAZGOS.md` — Hallazgos del análisis del mapa binario
- `iron-helmet-investigation-plan.json` — Plan JSON de investigación

## Suites de prueba del Tester Bot (`.dsh/qa/seven-pending/suites/`)
- `citizen-outfits-rook.lua`
- `druid-outfits-rook.lua`
- `desert-dungeon.lua`
- `triangle-tower.lua`
- `outlaw-camp.lua`
- `isle-of-the-mists.lua`
- `iron-helmet.lua` (placeholder de investigación)

## Requisitos humanos
- **Iron Helmet:** Investigación en OTBM para localizar cofre/carta sellada. Posible creación de script.
- **Isle of the Mists:** Identificar contenedor del libro negro entre 12 candidatos en el OTBM.
- **Todas:** Ejecución en Astra (no disponible en esta sesión de IA).

## Para ejecutar las pruebas (cuando el servidor esté disponible)
1. Instalar MySQL/MariaDB y configurar `config.lua`
2. Iniciar `tfs.exe` (puertos 7571/7572)
3. Copiar los `.lua` de `suites/` a `C:\Users\Slayer\Desktop\Tester-Bot-TFS-1.8\assets\qa\`
4. Ejecutar `run.ps1` con el cliente Astra dedicado

---
*Documento generado como parte del protocolo de desarrollo. No se ha escrito código de producción todavía.*