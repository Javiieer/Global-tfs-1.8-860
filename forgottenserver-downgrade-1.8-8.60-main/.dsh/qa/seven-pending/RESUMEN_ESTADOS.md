# Resumen de Estados — 7 Quests Pendientes de Verificación

**Fecha:** 29 de noviembre de 2026  
**Rama:** `codex/qa-seven-pending-quests`  
**Servidor:** Mateuz TFS 1.8, protocolo 8.60, mapa Client ID  
**Cliente de prueba:** Astra

## Tabla de estados

| # | Quest | Estado | Causa / Observación | Próximo paso |
|---|-------|--------|---------------------|--------------|
| 1 | Citizen Outfits on Rook | sin verificar | Scripts completos (norma, amber, hanna, lubo). Requiere ejecución en Astra con materiales y timer de 2h. | Ejecutar plan `01-citizen-outfits-rook.md` en Astra |
| 2 | Druid Outfits on Rook | sin verificar | Script completo (tom.lua). Requiere 50 bear paws + 50 wolf paws. | Ejecutar plan `02-druid-outfits-rook.md` en Astra |
| 3 | Desert Dungeon | parcial | Script `desert_dungeon.lua` verificado con LuaJIT. Falta prueba con 4 conexiones reales en Astra. | Ejecutar plan `03-desert-dungeon.md` en Astra con 4 clientes |
| 4 | Triangle Tower | parcial | Motor y cofre verificados (UID 9197, 2 Small Sapphire). Falta ruta a pie completa y prueba con personaje normal. | Ejecutar plan `04-triangle-tower.md` en Astra |
| 5 | Outlaw Camp | parcial | Levers UID 3401/3402/3400 verificados en Lua. Falta traslado del barril por la torre y variante de dos anillos. | Ejecutar plan `05-outlaw-camp.md` en Astra |
| 6 | Isle of the Mists | parcial | Portal de druids y esmeraldas probadas. Falta identificar contenedor del libro negro (Client ID 2821). | Ejecutar plan `06-isle-of-the-mists.md` en Astra + investigación en OTBM |
| 7 | Iron Helmet | sin verificar — requiere humano | No hay script dedicado. No hay coordenadas conocidas. Require investigación en OTBM y fuentes 8.60. | Investigación humana + posible creación de script |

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

## Requisitos humanos
- **Iron Helmet:** Investigación en OTBM para localizar cofre/carta sellada. Posible creación de script.
- **Isle of the Mists:** Identificar contenedor del libro negro en el mapa convertido.
- **Todas:** Ejecución en Astra (no disponible en esta sesión de IA).

---
*Documento generado automáticamente como parte de la Fase 2 del protocolo de desarrollo. No se ha escrito código de producción todavía.*