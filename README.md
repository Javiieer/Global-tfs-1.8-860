# Global TFS 1.8 860

Proyecto de **Mateuz TFS 1.8**, protocolo **8.60**, con el cliente **Astra**.
El objetivo es usar el mapa global convertido, adaptar las quests y sistemas
clásicos y registrar qué recorridos se han comprobado en el juego.

| Carpeta | Contenido |
|---|---|
| `forgottenserver-downgrade-1.8-8.60-main` | Código del servidor, scripts Lua, esquema, spawns corregidos y herramientas de auditoría. |
| `AstraClient-main` | Código del cliente y perfil QuestResearch para probar el servidor aislado. |

## Configuración local

Conserva las licencias y créditos de cada proyecto. Usa el `config.lua.dist`
del servidor como base de tu `config.lua`, configura tu base de datos y
coloca tu `OTMap-ClientID.otbm` en `data/world` y conserva el `items.otb`
de Mateuz incluido. Configura `mapName = "OTMap-ClientID"` y
`npcSystem = "crystal"`. Los XML de spawns y casas
acompañan a ese mapa. Si el mapa cambia en Nexa, comprueba que el archivo
lateral `.item-ids.tsv` siga correspondiendo.

Coloca los archivos de cliente 8.60 que ya tienes en
`AstraClient-main/data/things/860`. Las credenciales, los binarios, los
archivos originales de juego, el mapa OTBM y el MyAAC local se conservan
fuera del repositorio. Los pasos de compilación de cada componente están
en su documentación.

## Auditorías

- [Quest Audit](forgottenserver-downgrade-1.8-8.60-main/tools/quest-audit/README.md)
- [Quest Research para Astra](forgottenserver-downgrade-1.8-8.60-main/tools/quest-research/README.md)
- [Sistemas clásicos](forgottenserver-downgrade-1.8-8.60-main/tools/quest-research/sistemas-clasicos.md)
- [Quests de Edron](forgottenserver-downgrade-1.8-8.60-main/tools/quest-research/edron.md)

Las pruebas funcionales se ejecutan en el servidor aislado. Los CSV
distinguen objetos visibles, rutas transitadas y recompensas probadas.
Solo se incorporan quests cuya existencia hasta la versión 8.60 esté
comprobada. Se conservan los monstruos del mapa para eventos.

Astra confirmó [los 13 teleports de ciudadanía y las 44 idas y vueltas
de santuarios](forgottenserver-downgrade-1.8-8.60-main/tools/quest-research/resultados/matriz-portales/clasificacion.csv)
disponibles en el mapa convertido. Los santuarios tienen entradas en
11 ciudades. Ab'Dendriel y Farmine tienen teleport de ciudadanía.
