# Curos: tareas repetibles 8.60

## Alcance histórico y fuente

La guía snapshot 8.60 de **An Uneasy Alliance** indica que, tras completar ambas misiones con Curos, ofrece una tarea aleatoria cada 20 horas. El jugador solicita una misión y acepta; al terminar, reporta con `task` (y, para entregas, confirma con `yes`). La misma guía documenta cuatro tareas y sus recompensas. El snapshot local de Alkuriuis conserva la conversación de las dos misiones principales, pero no contiene una implementación localizada de estas cuatro tareas; se deben portar desde el comportamiento histórico documentado, sin copiar sistemas custom.

Referencia: [An Uneasy Alliance Quest 8.60](https://tibia-wiki.com/8.60/en/quests/An_Uneasy_Alliance), apartados “Daily Tasks of Curos”.

## Matriz de comportamiento

| Tarea | Aceptación / requisito | Evidencia de finalización esperada | Recompensa 8.60 | Estado de port
| --- | --- | --- | --- |
| Milk Delivery | Aceptar la tarea; llevar un Bucket of Milk | Entregar el bucket con leche a Curos; impedir cobro sin el objeto | 800 XP, 650 gp, logro `The Milkman` | Pendiente
| To Feed a Beast | Aceptar la tarea; usar Obsidian Knife en el cadáver de un Killer Caiman | Obtener un Crocodile Steak del cadáver y entregarlo a Curos | 1,800 XP, 2,250 gp | Pendiente
| Honour The Dead | Aceptar la tarea | Meditar/estar sobre el Master Grave indicado al norte de Dragonblaze Peaks y registrar el evento una sola vez | 1,100 XP, 1,000 gp | Pendiente
| Foul Spirits | Aceptar la tarea; tener Wooden Flute | Tocar ante el espíritu arbóreo del infested grove; la guía indica que un intento fallido invoca esbirros y no se puede apaciguar mientras el espíritu está visible; repetir hasta éxito y reportar | 1,400 XP, 750 gp | Pendiente

La guía establece el intervalo de 20 horas para las tareas, pero la traducción exacta de selección aleatoria y punto de inicio del temporizador debe contrastarse con una instancia histórica antes de fijar semántica. No inventar coordenadas, AID/UID ni reemplazos visuales para el Master Grave o el espíritu: obtenerlos del OTBM ClientID y sidecar de la misma instancia, y verificar los objetos/monstruos en Nexa/Astra.

## Correspondencia de objetos Mateuz inspeccionada

- Crocodile Steak: item 10219 en `data/items/items.xml`.
- Obsidian Knife: item 5908 en `data/items/items.xml`.
- Wooden Flute: item 2948 en `data/items/items.xml`; el script de música general ya reconoce ese instrumento, por lo que la tarea debe integrarse sin romper su efecto global.
- `The Milkman` aparece declarado en `data/lib/core/achievements.lua`. La representación exacta de Bucket of Milk (contenedor y tipo de fluido en este OTB) aún requiere confirmar en runtime o en la tabla de fluidos del motor.

## Salvaguardas de implementación y QA

1. Requerir ambas misiones de An Uneasy Alliance completadas antes de ofrecer tareas.
2. Guardar por jugador la tarea vigente y el vencimiento de cooldown; no asignar otra mientras haya una pendiente ni permitir reportes de una tarea distinta.
3. Aplicar comprobación, consumo, entrega de recompensa y persistencia en orden transaccional: si no cabe el oro/objeto de recompensa, no consumir la entrada ni cerrar la tarea; si todo es oro/XP, completar sin duplicar con repetición del diálogo.
4. La tarea de Caimán debe requerir específicamente Killer Caiman y Obsidian Knife y producir el item Mateuz Crocodile Steak 10219; revisar drop/cadáver y consumo exacto antes de codificar.
5. La tumba y el árbol requieren transiciones de mapa con selector y coordenadas respaldadas por la instancia activa. Probar exclusividad por jugador, repetición, intentos fallidos y coexistencia con el uso normal de la flauta.
6. En Astra, probar cada tarea asignada y completada, cooldown inmediato y cumplido, abandono/reintento, objeto incorrecto, inventario/capacidad y doble `task`/`yes`. Registrar captura/log y el SHA del mapa.

**Resultado actual:** investigación estática; ninguna de las cuatro tareas está implementada ni probada en Astra. Esta ficha no declara Curos ni An Uneasy Alliance completados.
