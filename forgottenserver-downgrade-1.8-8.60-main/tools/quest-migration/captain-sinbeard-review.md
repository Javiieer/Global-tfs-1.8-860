# Captain Sinbeard — rutas clásicas (revisión estática)

## Cruce de handlers

Comparé `data/npc/scripts/Captain Sinbeard.lua` de Alkuriuis con `data/npc/crystalserver/travel/captain_sinbeard.lua` de Mateuz.

| Destino | Precio | Fuente/target | Resultado |
| --- | ---: | --- | --- |
| Edron | 160 gp | Coinciden | Conservado |
| Venore | 150 gp | Coinciden | Conservado |
| Port Hope | 80 gp | Coinciden | Conservado |
| Liberty Bay | 90 gp | Coinciden | Conservado |
| Darashia | 100 gp | Coinciden | Conservado |
| Yalahar | 230 gp | Coinciden | Conservado; ambos usan el gate de Searoutes Around Yalahar |

Las seis posiciones de llegada también coinciden entre ambos handlers. Los dos aplican descuento Postman. La condición de Yalahar se mantuvo de forma idéntica: rechaza mientras el jugador no tenga habilitado el enlace Ankrahmun y su contador de ciudades siga por debajo de cinco. El flujo de Karith y la guía 8.60 describen que al completar cinco pruebas se habilitan las rutas alrededor de Yalahar.

Mateuz comprueba además el Scarab Cheese antes de permitir el viaje. Esto está alineado con la tarea Wednesday de The Travelling Trader: Rashid advierte que el olor impide usar barcos y el walkthrough exige recorrer Ankrahmun–Port Hope a pie. El handler de Alkuriuis no contenía ese bloqueo; se conserva la protección Mateuz y se considera una corrección clásica coherente, no una rama custom.

## Pendientes y estado

La lista de viaje del diálogo Mateuz menciona Travora, pero no hay `addTravelKeyword` para ese destino. El script fuente Alkuriuis tampoco contiene ese handler. Travora existía desde 8.53, aunque la documentación disponible en esta revisión no confirma que la ruta de 1.000 gp actual ya estuviera operativa en el corte 8.60 ni aporta un landing tile para esta instancia. No inventé una ruta ni edité el mapa.

**Estado:** revisión estática completada para las seis rutas clásicas y el bloqueo de Scarab Cheese; segmento Travora sin resolver; Astra pendiente para tarifas, descuento, gates, rechazo por queso y tiles de llegada. Esto no certifica la navegación en runtime.

Referencias: [Captain Sinbeard 8.0](https://tibia-wiki.com/8.0/en/Npcs/Captain_Sinbeard) (NPC y rutas clásicas), [The Travelling Trader 8.60](https://tibia-wiki.com/8.60/en/quests/The_Travelling_Trader_Quest) (Scarab Cheese y restricción de barcos), [In Service of Yalahar 8.60](https://tibia-wiki.com/8.60/en/quests/In_Service_of_Yalahar_Quest) (cinco rutas), [Captain Sinbeard, tabla actual](https://tibia.gg/en/wiki/captain-sinbeard) (Travora 1.000 gp; no se toma como prueba histórica 8.60).
