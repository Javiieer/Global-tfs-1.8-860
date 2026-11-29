# Plan de Prueba — Iron Helmet

**Estado:** sin verificar — requiere investigación humana  
**Referencia:** https://tibia-wiki.com/8.60/en/quests/Iron_Helmet_Quest  
**Scripts:** Ninguno encontrado en `data/scripts/quests/` ni `data/scripts/actions/`

## Hallazgo en el OTBM

| Campo | Valor |
|-------|-------|
| Ítem | Iron Helmet (Client ID 3353) |
| Posición | `32649, 31887, 9` |
| AID | 0 (ninguno) |
| UID | 0 (ninguno) |
| Contexto | Spawn suelto sin acción de quest asociada |

**Conclusión del OTBM:** El Iron Helmet aparece como spawn decorativo en el mapa, no como premio de quest con AID/UID. No hay script dedicado que gestione esta quest.

## Investigación requerida (humana)

1. **Buscar sealed letter:** Revisar si existe un ítem de carta sellada relacionado con Iron Helmet en otros lugares del OTBM
2. **Consultar guías 8.60:** https://tibia-wiki.com/8.60/en/quests/Iron_Helmet_Quest para la ruta clásica
3. **Determinar NPC:** Identificar si hay un NPC que inicie o entregue la quest
4. **Decidir implementación:** Crear script Lua dedicado o documentar como contenido ausente

## Pasos propuestos para prueba en Astra (pendiente de definir tras investigación)

- TBD según resultado de la investigación humana

## Evidencia requerida

- Coordenadas del cofre/spawn relacionado con la quest en el OTBM
- Contenido histórico de la carta sellada (si existe)
- Script de quest si se decide implementar

---
*Requiere intervención humana para investigar en el OTBM y fuentes de Tibia 8.60.*