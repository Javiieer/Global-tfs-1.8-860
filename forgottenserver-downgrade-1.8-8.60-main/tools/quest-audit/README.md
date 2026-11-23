# Auditoría de quests de Mateuz TFS 1.8 con protocolo 8.60

Desde la carpeta del servidor, ejecutar en PowerShell con Python 3.11+ y el tar de Windows:

```powershell
python .\tools\quest-audit\auditar.py --reference "$env:LOCALAPPDATA\Server860Build\Alkurius-OTServer-860.rar"
python .\tools\quest-audit\auditar.py --reference "$env:LOCALAPPDATA\Server860Build\Alkurius-OTServer-860.rar" --quest "Black Knight"
```

El auditor lee el mapa activo por defecto si se llama `data/world/OTMap-ClientID.otbm`. Usa `--map` para analizar una copia editada con Nexa y `--server-log` para resumir eventos faltantes. Los resultados se reemplazan en cada ejecución. La caché evita leer todo el OTBM de nuevo mientras se conserve su SHA256.

- `catalogo.csv` cruza el diario con los grupos de scripts 8.60 del RAR local, aplica equivalencias verificables de nombres y muestra el estado de las adaptaciones.
- `disparadores.csv` permite buscar por AID, UID o coordenada y comparar los selectores del origen con registros literales del RevScriptSys de Mateuz.
- `auditoria.log` resume la lectura, los eventos faltantes y las incidencias puntuales que se pueden revisar en Nexa.

La lista es de candidatos del paquete local. Incluye grupos, piezas de quest y entradas del diario que pueden contener varias quests. Para dar por terminada una quest, verificar que existía en 8.60, comprobar el recorrido en Astra y confirmar la persistencia y el premio. Para reducir trabajo, consultar `--quest` y las filas del disparador antes de abrir archivos completos.

Mantener el cliente Astra, el ejecutable de Mateuz TFS 1.8, su catálogo de ítems, NPC y sistemas. Consultar el RAR solo para metadatos, selectores, coordenadas y dependencias. Implementar los enlaces necesarios en `data/scripts/quests/alkurius` con las APIs existentes. Evitar copiar el diario, NPC, sistemas de recompensa o librerías de Alkurius. Si falta un NPC, identificar el equivalente de Mateuz antes de adaptar el acceso.

La corrección de un objeto en Nexa puede cambiar posición, referencias y huellas del OTBM. Regenerar la auditoría después de editar y verificar que el mapa y su archivo lateral `.item-ids.tsv` siguen correspondiendo antes de desplegar. El auditor abre el OTBM en modo lectura.

Referencias: [TibiaWiki — Quests](https://www.tibiawiki.com.br/wiki/Quests), [Wrath of the Emperor — introducida en 8.6](https://www.tibiawiki.com.br/index.php?stableid=201015&title=Wrath_of_the_Emperor_Quest), [RevScriptSys de TFS](https://github.com/otland/forgottenserver/wiki/Revscriptsys).
El archivo fuera-de-version.csv conserva la evidencia de las exclusiones confirmadas. Cualquier candidato sin versión confirmada permanece pendiente.

## Corte de versión y copia para Nexa

Solo una quest o capítulo con fecha de introducción comprobada hasta 8.60 puede entrar en la migración. Si un NPC clásico contiene capítulos modernos, conservar su interacción clásica y revisar cada capítulo por separado. El CSV npc-revisar.csv detecta referencias de versión en los NPC presentes en el mapa. Sus resultados requieren revisión manual porque el nombre de un storage no fecha al NPC.

La carpeta resultados/copia-clasica contiene una copia de revisión con el mismo nombre de mapa y los XML de casas y spawns originales. El ejecutable, el mapa activo, el cliente y el items.otb no se cambian al preparar esta copia. El log limpieza-mapa.log registra la única edición OTBM confirmada aquí. Las demás zonas y decoraciones deben verificarse antes de certificar un mapa 8.60 completo.

## NPC de épocas posteriores y añadidos de Alkurius

limpiar_spawns_npc.py muestra el plan por defecto. Ejecutarlo con --apply aplica las exclusiones documentadas en npc-excluidos.csv al OTMap-spawn.xml de Mateuz y a la copia de Nexa. Guarda el XML original en resultados/respaldos-spawns y registra coordenadas y evidencia en npc-retirados.csv. Valida que cada monstruo conserve exactamente sus atributos y los del grupo de aparición.

La lista solo contiene identidades confirmadas. Las variantes de nombre de NPC clásicos se conservan cuando corresponden a la versión. Un NPC activo en memoria se actualiza al volver a cargar el mapa.
