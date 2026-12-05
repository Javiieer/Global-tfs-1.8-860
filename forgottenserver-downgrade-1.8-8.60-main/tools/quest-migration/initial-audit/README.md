# Inventario inicial de referencia Alkuriuis / Mateuz

Este inventario es estático. La coincidencia por AID/UID solo propone archivos candidatos; no confirma que una mecánica esté migrada ni que sea original de 8.60.

- Scripts fuente de acciones de quest: 203
- Scripts fuente de movimientos de quest: 123
- Scripts fuente de eventos de criatura: 20
- Scripts fuente de eventos globales: 0
- Scripts de NPC candidatos por referencias a quest/storage: 393
- Candidatos enlazados desde un XML de NPC Alkuriuis: 392
- Scripts candidatos sin registro XML fuente: 1 (no asumir que el mapa los usa)
- Candidatos presentes en spawns NPC del mapa actual: 292
- Candidatos con contraparte por nombre o alias Mateuz: 387 (no equivale a una misión validada)
- Candidatos con contraparte en carpeta de quests Mateuz: 217 (clasificación por ruta, aún requiere cotejo 8.60)
- Candidatos fuera de la carpeta `quests`: 176 (170 con contraparte en shops/travel/services y 6 sin contraparte)
- Definiciones de Quest Log legadas parseables: 33
- Módulos ya agrupados bajo data/scripts/quests/alkurius: 35

## Archivos

- `source-scripts.csv`: cada script ligado a un XML legacy, sus selectores y llamadas de API antigua.
- `npc-script-candidates.csv`: NPC fuente con marcadores amplios, contraparte normalizada, clase de carpeta Mateuz y estado pendiente. Las coincidencias de nombre no representan quests confirmadas.

Siguiente paso: unir cada fila con el índice y guía histórica 8.60, el registro AID/UID del mapa y un handler Mateuz. Ningún candidato se considera `completado` por aparecer en este reporte.
