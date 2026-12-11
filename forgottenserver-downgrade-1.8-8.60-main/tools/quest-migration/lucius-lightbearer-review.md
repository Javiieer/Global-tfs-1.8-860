# Lucius: The Lightbearer (8.50 / corte 8.60)

## Alcance confirmado

The Lightbearer es un evento original introducido en 8.50 y está dentro del corte 8.60. No es una misión permanente de un personaje aislado: el NPC inicia una actividad de mundo compartida, con diez cuencas repartidas por el mapa, temporizadores y consecuencias globales. Por eso no se considera migrado por copiar únicamente un diálogo o un contador individual.

La guía archivada 8.60 fija el periodo anual del 11 al 15 de noviembre, el comienzo en el server save del día 11, 10 cuencas y un fuego que dura tres horas. El diálogo de Lucius en esa misma guía dice que una antorcha extiende la llama dos horas y luego habla de mantenerla cinco días. El encabezado de la guía, en cambio, dice cuatro días. Se registra la discrepancia en vez de escoger una duración sin evidencia adicional.

Requisitos indicados por la guía: The Way to Yalahar, Mission 8 de The Ape City y acceso a Ramoa de The Shattered Isles; para acceder a sitios concretos también se requieren Rope, Shovel, Levitate y Copper Keys. El evento da 1–3 Midnight Shards por basin encendida y tiene estados de éxito/fallo globales y recompensas ligadas a encender una o las diez cuencas. La implementación completa debe incluir los objetos, su interacción, expiración, temporizadores compartidos, raids/consecuencias y handoffs de recompensa que correspondan al snapshot 8.60.

Fuentes: [The Lightbearer 8.60](https://tibia-wiki.com/8.60/en/Events/The_Lightbearer), especialmente líneas 29–40, 53–106 y 417–420; [Lightbringer's Basin](https://tibia.gg/en/wiki/lightbringers-basin), que identifica el client ID 9043 y su introducción en 8.50; [notas del objeto](https://tibiadb.wiki/item/lightbringer-s-basin), que describen la expiración de tres horas.

## Evidencia actual en Mateuz y mapa QA

- `data/npc/crystalserver/services/lucius.lua` solo registra el handler genérico de NPC; no contiene diálogo de evento, storage ni recompensa.
- `data/items/items.xml` define el item 9042 como `magical torch`, con duración de 86400 segundos y decay a 0, consistente con la antorcha de un día. El item 9043 aparece nombrado `yalahar coal basin`, aunque la referencia de 8.60 identifica el client ID 9043 como Lightbringer's Basin. No cambiar su nombre/definición hasta confirmar su server ID y usos en el catálogo OTB Mateuz: la diferencia de nomenclatura puede reflejar una conversión ClientID/ServerID incorrecta.
- El mapa QA de la misma instancia, `C:\ASTRA Global 860\forgottenserver-downgrade-1.8-8.60-main\data\world\OTMap-ClientID.otbm`, SHA-256 `FF8A454A8228800C69440ECA08805149844ACC306CE7AA219D5AA13BC36DAD89`, contiene 15 objetos con ID 9043 en estas posiciones: `(32076,31121,1)`, `(32752,31642,14)`, `(32154,31950,7)`, `(32424,31942,14)`, `(32603,31900,14)`, `(32522,32205,12)`, `(31895,32587,7)`, `(32829,31022,8)`, `(33231,31638,13)`, `(32771,31979,7)`, `(32828,32363,7)`, `(33015,32383,11)`, `(33016,32552,7)`, `(33156,32677,13)` y `(32555,32865,7)`. El OTBM no tiene AID/UID en esos nodos. El conteo de 15 no basta para asignar cuáles son las diez cuencas globales y cuáles, si las hay, pertenecen a la decoración/templo; hace falta contraste visual en Nexa con la paleta de sprites correcta.
- En NexaMap 5.0, `Search > Find Item > Find by Client ID` para `9043` devuelve una sola entrada llamada `9043 - yalahar coal basin`. Navegué a `(32076,31121,1)`, el primer nodo 9043 del OTBM; la vista corresponde a una zona helada con un brasero/fuego visible y es visualmente compatible con el candidato de Formorgar Glacier. No seleccioné el objeto ni guardé el mapa. La búsqueda confirma la etiqueta de paleta y la vista respalda un candidato geográfico, pero no revela el ServerID guardado, no valida los otros 14 nodos y no resuelve por sí sola el conflicto de nomenclatura.
- `data/world/OTMap-spawn.xml` coloca `Lucius` en `(32890,31087,7)` y también declara `LuciusLight` en `(32440,31851,12)`. El segundo nombre no tiene handler Mateuz actualmente. Mantener ambos candidatos hasta cotejar la ubicación del Templo de la Luz y los XML originales; no inferir que el spawn duplicado es un sistema custom solo por el nombre.

## Decisión de migración

No se adapta todavía el NPC ni se enlaza el ID 9043 a una acción. Faltan resolver el cruce ClientID/ServerID del objeto, identificar visualmente las 10 cuencas de evento, el destino/transición al Templo de la Luz y la discrepancia de duración de cuatro/cinco días. Un script incompleto permitiría reclamar la antorcha sin sostener el evento ni respetar el estado compartido. El código custom de Alkuriuis que cobraba 5,000 gp por una antorcha reusable y llevaba una cuenta personal de diez cuencas sigue excluido.

**Estado:** investigación y revisión estática; sin código modificado, sin edición del mapa y sin prueba Astra. No contar The Lightbearer como migrado o terminado.

## Próxima validación necesaria

1. En Nexa, comparar los 15 nodos 9043 del mapa ClientID con el sprite, el item catalog y las ubicaciones históricas; revisar también los 15 registros equivalentes del mapa ServerID y su TSV.
2. Confirmar si los dos NPC spawns son los lugares histórico de Magician Quarter y Temple of Light, y comprobar teletransporte/retorno.
3. Resolver con otra captura histórica 8.60 si la duración total de evento es cuatro o cinco días; conservar por separado el timer de basin (3 h) y la extensión por antorcha (2 h).
4. Solo después definir storage global persistente, consumo/uso de torch una vez por basin/personaje, expiry y fail state; contrastar en Astra antes de declarar funcional.
