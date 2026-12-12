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

## Blood Brothers • Mission05 en Astra • 2026-12-12

Mateuz Global 8.60, revisión `bb6cac0`. Coinciden los SHA-256 de ambos NPC y de items.xml entre el laboratorio y el código local. La biblioteca crystalcompat coincide al normalizar finales de línea.

- Mapa ClientID `E28ACA8065B44D8910C9FB20790D2EF5B54590C1AB2CD1985A576967A3DBFC4A`
- Spawns de QA `58835F3D747BEEECADEEDBD667257CBA5C7166F9E9547E69FA0A35CC8B735893`
- Corrida `7578c807ed9e4646bac7a4e5c718d49d` con seis casos aprobados, 660 MiB de memoria residente máxima del cliente y 1015 MiB libres como mínimo.

Cada scout comenzó junto al NPC en una casilla del OTBM. La posición de referencia fue 32910,31490,7 para A Wandering Soul y 32830,31277,7 para Julius. El bot buscó al NPC móvil en Astra y comprobó la mochila antes y después. Tras desconectarse, el laboratorio leyó el storage 704494253 y el inventario persistente.

| Scout | NPC | Etapa inicial | Entrada | Resultado confirmado | Etapa guardada |
|---|---|---:|---|---|---:|
| 1 | Soul | 1 | 8453 | Rechazó la carga y conservó 8453 | 1 |
| 2 | Soul | 2 | Sin cristal | Rechazó la carga sin crear objetos | 2 |
| 3 | Soul | 2 | 8453 | Transformó a 8225 y al repetir quedó un solo 8225 | 2 |
| 4 | Julius | 1 | 8453 | Reconoció el cristal y lo conservó | 2 |
| 5 | Julius | 2 | 8453 | Exigió la carga sin consumir el cristal | 2 |
| 6 | Julius | 2 | 8225 | Explicó el acceso y conservó 8225 | 3 |

Los intentos previos registraron daño de monstruos, parada por salud y rechazo por cuenta todavía conectada. Se equiparon knights de QA de nivel 200, grupo 1. El primer scout derrotó dos Haunted Treelings y esperó 69,15 s en el paso de salida segura. No se cambió la regla de una sesión por cuenta.

**Pendiente de probar** el viaje entre NPC con el mismo personaje, dos cristales simultáneos, el decaimiento real de 24 horas y el acceso cooperativo de cuatro jugadores. Black Bert ya tiene una prueba separada y aprobada. Este lote acredita los diálogos y el comercio, no toda la quest.

## Repetición y límites

En `b6632b885f71471096c7a4c9ac4f52e7` Julius se despidió antes de la aceptación final. Cinco casos pasaron en el cliente y el lote quedó sin verificar. Se redujo la distancia de saludo a una casilla y se añadió un reintento limitado tras despedida explícita, volviendo a preguntar por la misión.

La corrida final `090619646a8c44baa9f208bb658c6ccd` aprobó los seis casos y los seis estados persistidos. Pico del cliente de 655 MiB, mínimo libre de 1067 MiB. No se activó el reintento en esta corrida. El perfil ligero ya no llama al analizador ausente al salir. Astra sigue avisando de preferencias locales sin escritura y una textura ausente. Se verificaron las diez huellas del perfil y el archivo de inicio de sesión después de cerrar.

## Black Bert en Astra

La corrida `bfe5705eaa1f45c49984f4db7247b387` aprobó tres escenarios con salida segura y lectura de inventario persistente.

- Storage 8: el comercio fue rechazado y se conservaron cinco Crystal Coins.
- Storage 9 con cinco Crystal Coins: ofreció el Blood Crystal sin cargar a 50.000 gp y entregó un ID 8453.
- Storage 9 con seis Crystal Coins: entregó el mismo objeto y conservó una moneda.

El cliente alcanzó 633 MiB y dejó 1.100 MiB libres como mínimo. La tienda ahora comprueba `Storage.Quest.U8_2.TheThievesGuildQuest.Questline >= 9`. El catálogo usa explícitamente `id = 8453`, ya que los dos estados del objeto comparten el nombre visible `blood crystal` en `items.xml`.
