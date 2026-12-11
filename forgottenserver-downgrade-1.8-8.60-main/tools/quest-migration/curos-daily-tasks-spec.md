# Curos: tareas repetibles 8.60

## Alcance histórico y fuente

La guía snapshot 8.60 de **An Uneasy Alliance** indica que, tras completar ambas misiones con Curos, ofrece una tarea aleatoria cada 20 horas. El jugador solicita una misión y acepta; al terminar, reporta con `task` (y, para entregas, confirma con `yes`). La misma guía documenta cuatro tareas y sus recompensas. El snapshot local de Alkuriuis conserva la conversación de las dos misiones principales, pero no contiene una implementación localizada de estas cuatro tareas; se deben portar desde el comportamiento histórico documentado, sin copiar sistemas custom.

Referencias: [An Uneasy Alliance Quest 8.60](https://tibia-wiki.com/8.60/en/quests/An_Uneasy_Alliance) y [An Uneasy Alliance en TibiaGG](https://tibia.gg/pt-br/wiki/an-uneasy-alliance), secciones de tareas y transcripciones.

## Matriz de comportamiento

| Tarea | Aceptación / requisito | Evidencia de finalización esperada | Recompensa 8.60 | Estado de port
| --- | --- | --- | --- |
| Milk Delivery | Aceptar la tarea; llevar un Bucket of Milk | Entregar el bucket con leche a Curos; impedir cobro sin el objeto | 800 XP, 650 gp, logro `The Milkman` | Pendiente
| To Feed a Beast | Aceptar la tarea; usar Obsidian Knife en el cadáver de un Killer Caiman | Obtener un Crocodile Steak del cadáver y entregarlo a Curos | 1,800 XP, 2,250 gp | Pendiente
| Honour The Dead | Aceptar la tarea | Meditar/estar sobre el Master Grave indicado al norte de Dragonblaze Peaks y registrar el evento una sola vez | 1,100 XP, 1,000 gp | Pendiente
| Foul Spirits | Aceptar la tarea; tener Wooden Flute | Tocar ante el espíritu arbóreo del infested grove; la guía indica que un intento fallido invoca esbirros y no se puede apaciguar mientras el espíritu está visible; repetir hasta éxito y reportar | 1,400 XP, 750 gp | Pendiente

La guía aclara que solo se asigna una tarea por vez al azar y que el temporizador de 20 horas comienza cuando se entrega la tarea; la aceptación inicial no inicia el cooldown. Para Milk Delivery y To Feed a Beast, la transcripción solicita `task` y luego `yes` para entregar; para Honour The Dead y Foul Spirits, el reporte es `task`. No inventar AID/UID ni reemplazos visuales: verificar visualmente en Nexa el punto de tumba enlazado y el sqm con sangre frente al árbol antes de elegir los selectores; ambos candidatos observados en OTBM/TSV se anotan arriba.

## Localización preliminar en la instancia activa

Las coordenadas enlazadas por la guía apuntan a la tumba en `(33139,31276,7)` y al sqm frente al árbol en `(33298,31388,7)`. Revisé de forma solo lectura esos vecindarios en `C:\ASTRA Global 860\forgottenserver-downgrade-1.8-8.60-main\data\world\OTMap-ClientID.otbm` (SHA256 `FF8A454A8228800C69440ECA08805149844ACC306CE7AA219D5AA13BC36DAD89`) y su TSV de la misma instancia. Cerca del punto de tumba está el objeto `1979` (Sanctified Grave) en `(33139,31275,7)`, una casilla al norte del punto enlazado. En el punto del árbol aparecen los IDs `1004` y `9996` (Dry Solstice Tree); el sidecar mapea esos IDs de forma idéntica. **Son candidatos respaldados por coordenadas del mapa de referencia y por contenido OTBM, no confirmación del selector de acción**: falta inspección visual Nexa y prueba de paso/uso en Astra. No se tocó el mapa.

## Correspondencia de objetos Mateuz inspeccionada

- Crocodile Steak: item 10219 en `data/items/items.xml`.
- Obsidian Knife: item 5908 en `data/items/items.xml`.
- Wooden Flute: item 2948 en `data/items/items.xml`; el script de música general ya reconoce ese instrumento, por lo que la tarea debe integrarse sin romper su efecto global.
- `The Milkman` aparece declarado en `data/lib/core/achievements.lua`. La representación exacta de Bucket of Milk (contenedor y tipo de fluido en este OTB) aún requiere confirmar en runtime o en la tabla de fluidos del motor.
- El Killer Caiman Mateuz genera cadáver ID 10221 (`dead killer caiman`), que decae a 10222. La acción Obsidian Knife ya existe en `data/scripts/actions/tools/skinning.lua` y registra IDs de cadáveres mediante una tabla de probabilidad, luego entrega el producto y transforma el cadáver. La tarea debe añadirse en ese flujo existente, solo mientras To Feed a Beast esté activa; registrar una acción paralela sobre item 5908 podría competir con el registro actual y eludir consumo/decay. No encontré una probabilidad histórica verificable para obtener el steak, así que no añadiré una tasa arbitraria. TibiaWiki/TibiaGG confirma el objeto fuente y la interacción, pero omite el porcentaje.

## Salvaguardas de implementación y QA

1. Requerir ambas misiones de An Uneasy Alliance completadas antes de ofrecer tareas.
2. Guardar por jugador la tarea vigente y el vencimiento de cooldown; no asignar otra mientras haya una pendiente ni permitir reportes de una tarea distinta.
3. Aplicar comprobación, consumo, entrega de recompensa y persistencia en orden transaccional: si no cabe el oro/objeto de recompensa, no consumir la entrada ni cerrar la tarea; si todo es oro/XP, completar sin duplicar con repetición del diálogo.
4. La tarea de Caimán debe requerir específicamente Killer Caiman y Obsidian Knife y producir el item Mateuz Crocodile Steak 10219; revisar drop/cadáver y consumo exacto antes de codificar.
5. La tumba requiere completar al pararse sobre el sqm exacto indicado por el mapa. La tarea del espíritu requiere tocar la flauta desde el sqm con sangre frente al árbol; una falla invoca dos Haunted Treelings o dos Carniphilas y debe esperar al estado inicial del espíritu antes de otro intento. Ambos requieren selector y coordenadas respaldados por la instancia activa. Probar exclusividad por jugador, repetición, intentos fallidos y coexistencia con el uso normal de la flauta.
6. En Astra, probar cada tarea asignada y completada, cooldown inmediato y cumplido, abandono/reintento, objeto incorrecto, inventario/capacidad y doble `task`/`yes`. Registrar captura/log y el SHA del mapa.

**Resultado actual:** investigación estática; ninguna de las cuatro tareas está implementada ni probada en Astra. Esta ficha no declara Curos ni An Uneasy Alliance completados.
