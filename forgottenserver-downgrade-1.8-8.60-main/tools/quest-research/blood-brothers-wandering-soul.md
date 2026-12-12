# Blood Brothers: A Wandering Soul / Blood Crystal (8.60)

## Hallazgo en Mateuz

El OTB de Mateuz identifica los items por su Client ID. En `data/items/items.xml`,
8453 es el Blood Crystal sin cargar y 8225 es el cargado; 8225 decae de vuelta a
8453. Julius tenía un chequeo `getItemCount(9369)`, cuyo ID corresponde a otro
objeto en el catálogo Mateuz. Eso impedía que un jugador normal entregara al
diálogo el crystal que compra a Black Bert.

El spawn del mapa declara `A Wandering Soul` en `(32910,31489,7)`, pero no había
una definición Lua Mateuz para ese NPC. El RAR de Alkurius contiene el NPC XML
con `default.lua`, sin implementación de la carga. La guía 8.60 requiere decir
`blood crystal` y obtener el item cargado; por eso se adaptó una interacción
propia que valida la etapa y convierte un item a la vez.

## Cambios aplicados

- Añadido `data/npc/crystalserver/quests/a_wandering_soul.lua`. Solo carga
  crystals cuando `BloodBrothers.Mission05` está en la etapa 2 o 3 y el
  personaje tiene un item 8453. Transforma uno a 8225 y llama a `decay()`.
  No altera storages ni consume el objeto. La etapa 3 permite recargar mientras
  se prepara el grupo; al avanzar a la 4, la carga queda bloqueada.
- Julius valida 8453 al aceptar el crystal sin cargar y exige 8225 para
  continuar desde el reporte. No consume el objeto cargado, que se necesita
  para el paso cooperativo.
- La duración de 8225 cambia de 604800 a 86400 segundos y decae a 8453, según
  la guía de 8.60.
- Añadido `test_blood_crystal_migration.py` como guarda estática de IDs,
  duración y restricciones básicas del flujo.

## Criterio histórico

La guía 8.60 documenta que Blood Brothers se incorporó en 8.40. Julius manda a
cargar el crystal hablando con A Wandering Soul; el Charged Blood Crystal dura
24 horas. Para la siguiente misión, hacen falta cuatro personajes con crystals
cargados, y un jugador que ya terminó la etapa no puede cargar los crystals de
otros. La guía también documenta que se puede recargar mientras se prepara el
grupo usando `hi`, `mission`, `blood crystal`.

Fuentes: [Tibia-Wiki 8.60 — Blood Brothers Quest](https://tibia-wiki.com/8.60/en/quests/Blood_Brothers_Quest),
[NPC A Wandering Soul](https://tibia.gg/en/wiki/a-wandering-soul),
[TibiaGG — Blood Brothers](https://tibia.gg/en/wiki/blood-brothers).

## Verificación y estado

- **Adaptación estática: parcial, implementada.** Los IDs y el ciclo de decay
  coinciden con `items.xml`; el nombre del spawn coincide con el tipo de NPC.
- **Backend:** el tipo nuevo se registra en `data/npc/crystalserver`; se carga
  cuando el runtime usa `npcSystem = "crystal"` y la carga recursiva del TFS.
- **Prueba automatizada:** correr
  `python tools/quest-audit/test_blood_crystal_migration.py -v`.
  Esto protege el mapeo y condiciones del código, no simula el motor.
- **Astra: pendiente.** Verificar diálogo sin privilegios, crystal faltante,
  crystal sin cargar, carga normal, segundo crystal, carga fuera de etapa,
  decay tras 24 h y avance o rechazo de Julius. Probar el acceso cooperativo
  con cuatro personajes antes de marcar Blood Brothers completa.
- **TFS:** no se ha arrancado ni modificado el servidor en producción.
