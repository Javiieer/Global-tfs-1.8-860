# Citizen Outfit Quest on Rookgaard — QA final

**Estado:** completada para Tibia 8.60 en la instancia aislada Mateuz TFS 1.8. No se modificó el servidor de producción ni el mapa original.

## Mecánicas verificadas

- **Norma, Add-on 2 (sombrero):** el jugador confirmó en Astra que el Add-on 2 del atuendo Citizen sigue disponible después de cerrar sesión y entrar de nuevo. Norma aparece en `(32097, 32177, 7)`, según `data/world/OTMap-spawn.xml`.
- **Amber, Add-on 1 (mochila):** se acepta la comisión, se entregan exactamente 100 Minotaur Leathers, el servidor consume los 100 y fija el plazo de fabricación. Amber aparece en `(32103, 32182, 8)`; la prueba se hizo junto a ella desde `(32101, 32184, 8)`.
- **Bloqueo temprano:** al volver a pedir la mochila antes de que venza el plazo, Amber responde que todavía no está terminada.
- **Cobro:** vencido el plazo, Amber entrega la mochila una sola vez. Un segundo intento responde que solo fabrica una por jugador.
- **Persistencia:** después de reloguear, Astra vuelve a recibir el Citizen femenino (`looktype 136`) con `addons=3`. La base aislada registra las variantes Citizen masculina `128` y femenina `136`, ambas con `addons=3`. Eso deja los Add-on 1 y 2 desbloqueados en ambas variantes.

La cuenta del jugador puede seguir usando el Add-on 2 como apariencia equipada. Desbloquear el Add-on 1 no lo equipa automáticamente.

## Ruta y datos usados

El scout `Rook Gift Cargo` recorrió desde `(32090, 32185, 7)` hasta Amber, usando 15 puntos de ruta. El cambio de piso quedó registrado de `(32096, 32190, 7)` a `(32096, 32191, 8)`. La ruta se calculó con el TSV exportado de la misma instancia QA, no con coordenadas inventadas.

- Motor: Mateuz TFS 1.8, protocolo 860.
- Mapa QA: `OTMap-ClientID.otbm`.
- SHA-256 OTBM: `FF8A454A8228800C69440ECA08805149844ACC306CE7AA219D5AA13BC36DAD89`.
- Export usado por el planificador: `quest-tiles.tsv`, 5,660 líneas.
- Script de Amber revisado: `data/npc/crystalserver/shops/buy/amber.lua`; su comportamiento corresponde al flujo probado.

## Evidencia Astra

| Fase | Run ID | Resultado |
|---|---|---|
| Entregar 100 cueros, confirmar consumo y rechazo temprano | `cd034efedd954a01b38db4601f36a756` | PASS |
| Cobrar tras vencer el temporizador de QA y bloquear segundo cobro | `5478bfdfce134fca911c45ef5ad8f26c` | PASS |
| Reloguear y volver a consultar el atuendo Citizen | `cc0a9aae71e446999c74a1ac4c5dd6f3` | PASS |
| Confirmación manual del Add-on 2 de Norma tras relog | Revisión del usuario en Astra | Confirmado |

Los logs de Astra están en [`evidence/`](evidence/).

## Temporizador y alcance

La mecánica conserva las **2 horas reales** de espera de 8.60. Para comprobar el cobro en esta sesión, se adelantó el temporizador únicamente en la base `alkurius_compat_test` de QA, después de verificar en Astra el rechazo temprano. No se alteró el plazo de producción.

La referencia histórica consultada es [Citizen Outfit Quest on Rook, Tibia Wiki 8.60](https://tibia-wiki.com/8.60/en/quests/Citizen_Outfits_Quest_on_Rook). La fila `Citizen Outfits Quest on Rook` quedó completada en `tools/quest-audit/Seguimiento de quests 8.60.xlsx`; la fila general del Citizen Outfit de continente queda independiente.
