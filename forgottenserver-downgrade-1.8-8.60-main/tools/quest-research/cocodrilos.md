# Paw and Fur — Crocodiles

Estado en Mateuz 8.60: adaptación pendiente. La referencia histórica indica aceptar la tarea de Grizzly Adams, cazar 300 cocodrilos, reportar la caza para recibir experiencia y puntos y desbloquear a The Snapper.

| Elemento | Coordenadas del mapa convertido |
| --- | --- |
| Grizzly Adams, Port Hope | `32693,32767,6` |
| Aparición de The Snapper | `32616,32729,8` |

El NPC de Crystal incluido en Mateuz referencia `tasks.GrizzlyAdams`, `getTaskByName` y `KillCounter`. La revisión del datapack no encontró sus definiciones ni un evento de muerte que conecte los cocodrilos con ese contador. El jefe tiene una aparición fija de 3600 segundos. Esa aparición no acredita que exista un acceso condicionado a la tarea.

## Referencia del RAR original de Alkurius

| Archivo en `forgottenserver86/data` | Comportamiento |
| --- | --- |
| `lib/quests/killing_in_the_name_of.lua` | Tarea 3. Pide 300 cocodrilos, premium y nivel 6–49. Define 800 EXP, un punto Paw and Fur, el logro Blood-Red Snapper y un permiso para el jefe. |
| `npc/scripts/Grizzly Adams.lua` | Acepta la tarea y procesa `report`. Al entregar, reinicia el contador y aumenta el número de entregas. |
| `creaturescripts/scripts/quests/killing in the name of/kills.lua` | El evento `KillingInTheNameOfKills` incrementa el contador de tareas activas y excluye jugadores y criaturas invocadas. |
| `movements/movements.xml` y `movements/scripts/quests/killinginthenameof/boss.lua` | Registra `StepIn` para el UID 3230. Con permiso y sala libre, mueve al jugador a `32610,32723,8` y crea a The Snapper en `32617,32732,8`. El intento dura diez minutos. |

Storages calculados para la tarea 3: `1503` para estado, `65003` para bajas, `48953` para entregas, `2500` para puntos Paw and Fur y `34100` para el permiso a The Snapper. El acceso se activa al pisar el objeto. El RAR no registra esta tarea como una acción de uso en `actions.xml` ni como entrada de `XML/quests.xml`.

El escaneo de los nodos de ítem de `OTMap.otbm` y `OTMap-ClientID.otbm` no encontró el UID ni el AID 3230. El script de referencia indica `32612,32733,8` como posición de la llama y allí figura el ítem 10176 en el inventario del mapa de origen. La posición es candidata para revisar en NexaMap antes de asignar el disparador.

La validación pendiente con un personaje normal debe cubrir aceptar la tarea, contabilizar muertes de cocodrilos, rechazar la entrega antes de 300, entregar experiencia y puntos una sola vez y entrar al área del jefe exclusivamente después de reportar.

[Referencia histórica de 8.60](https://tibia-wiki.com/8.60/en/quests/Killing_in_the_Name_of_Quest)
