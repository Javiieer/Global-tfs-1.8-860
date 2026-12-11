# Curos: tareas repetibles 8.60

## Alcance histórico y fuente

**An Uneasy Alliance** fue implementada en 8.54 y sus cuatro tareas de Curos pertenecen al corte 8.60. El intervalo histórico de 8.60 era de **24 horas**, no 20: la noticia oficial del 14 de marzo de 2013 dice expresamente que las tareas de Curos pasaron de 24 a 20 horas. La guía de quest hoy disponible está actualizada con la regla posterior, aunque su URL incluya `/8.60/`; no se debe tomar ese dato mutable como el cooldown original. Tras completar las dos misiones de Curos, el jugador solicita `mission`, acepta con `yes` y reporta con `task` (las tareas de entrega confirman con `yes`). El snapshot local de Alkuriuis conserva las dos misiones principales, pero no contiene una implementación localizada de estas cuatro tareas; se deben portar desde fuentes históricas, sin copiar sistemas custom.

Referencias: [An Uneasy Alliance Quest 8.60](https://tibia-wiki.com/8.60/en/quests/An_Uneasy_Alliance) y [An Uneasy Alliance en TibiaGG](https://tibia.gg/pt-br/wiki/an-uneasy-alliance), secciones de tareas y transcripciones.

## Matriz de comportamiento

### Resolución de discrepancias de fuentes

La captura 8.60 de la guía inglesa enumera cuatro tareas bajo un encabezado heredado que dice “3 Daily Tasks”; se cuentan las cuatro entradas individuales, no el rótulo. Para *To Feed a Beast*, la guía inglesa fija **2,250 gp**, mientras que la página portuguesa histórica indexada muestra 2,200 gp. Se adopta 2,250 gp porque es el dato explícito de la ruta inglesa 8.60 usada como referencia primaria para este port. No se toma el total agregado de 5,100 XP / 4,600 gp de la página portuguesa como autoridad, porque suma tareas distintas y su recompensa de caimán discrepa.

La ruta 8.60 confirma también que el logro `The Milkman` pertenece a Milk Delivery y que la interacción de la tarea de caimán es Obsidian Knife sobre Killer Caiman. No publica la tasa de obtención del steak; sigue prohibido asignar una probabilidad inventada. La tarea de Foul Spirits menciona el punto de uso frente al espíritu, pero la página no da coordenadas de selector; confirmar el tile y el estado visual del espíritu en el mapa de QA antes de enlazar la flauta.

Fuentes cotejadas en esta revisión: [An Uneasy Alliance, captura 8.60 en inglés](https://tibia-wiki.com/8.60/en/quests/An_Uneasy_Alliance) (tareas y diálogos, líneas 125–250); [Curos Tasks, página portuguesa](https://www.tibiawiki.com.br/index.php?stableid=161802&title=Curos_Tasks) (tabla y contexto de las tareas, incluida la cifra divergente de 2,200 gp).

| Tarea | Aceptación / requisito | Evidencia de finalización esperada | Recompensa 8.60 | Estado de port
| --- | --- | --- | --- |
| Milk Delivery | Aceptar la tarea; llevar un Bucket of Milk | Entregar el bucket con leche a Curos; impedir cobro sin el objeto | 800 XP, 650 gp, logro `The Milkman` | Pendiente
| To Feed a Beast | Aceptar la tarea; usar Obsidian Knife en el cadáver de un Killer Caiman | Obtener un Crocodile Steak del cadáver y entregarlo a Curos | 1,800 XP, 2,250 gp | Pendiente; chance histórico no publicado
| Honour The Dead | Aceptar la tarea | Meditar/estar sobre el Master Grave indicado al norte de Dragonblaze Peaks y registrar el evento una sola vez | 1,100 XP, 1,000 gp | Pendiente
| Foul Spirits | Aceptar la tarea; tener Wooden Flute | Tocar ante el espíritu arbóreo del infested grove; la guía indica que un intento fallido invoca esbirros y no se puede apaciguar mientras el espíritu está visible; repetir hasta éxito y reportar | 1,400 XP, 750 gp | Pendiente

La guía actual indica una tarea aleatoria a la vez y que el cooldown se cuenta desde la entrega. Para 8.60 debe usarse el intervalo original de 24 horas; la noticia oficial de 2013 confirma el cambio posterior a 20 horas, pero no especifica allí el evento exacto que inicia el timer. El ancla “al entregar” proviene de la guía actual y queda como evidencia secundaria hasta hallar un transcript contemporáneo. La oferta usa `mission` y `yes`; Milk Delivery y To Feed a Beast se cobran con `task` + `yes`, mientras Honour The Dead y Foul Spirits se reportan con `task`. La guía actual confirma que To Feed a Beast solo permite cortar el steak durante esa tarea y que puede requerir varios Killer Caimans, pero no publica el porcentaje. El snapshot TibiaGG describe fallos de Foul Spirits que invocan dos Haunted Treelings o dos Carniphilas, y exige matar los invocados y esperar el regreso de la forma inicial del espíritu. No inventar AID/UID ni reemplazos visuales: verificar visualmente en Nexa el punto de tumba enlazado y el sqm con sangre frente al árbol antes de elegir los selectores; ambos candidatos observados en OTBM/TSV se anotan arriba.

## Localización preliminar en la instancia activa

Las coordenadas enlazadas por la guía apuntan a la tumba en `(33139,31276,7)` y al sqm frente al árbol en `(33298,31388,7)`. Revisé de forma solo lectura esos vecindarios en `C:\ASTRA Global 860\forgottenserver-downgrade-1.8-8.60-main\data\world\OTMap-ClientID.otbm` (SHA256 `FF8A454A8228800C69440ECA08805149844ACC306CE7AA219D5AA13BC36DAD89`) y su TSV de la misma instancia. Cerca del punto de tumba está el objeto `1979` (Sanctified Grave) en `(33139,31275,7)`, una casilla al norte del punto enlazado. NexaMap 5.0 mostró ese punto en la costa oeste junto a la montaña, coherente con la descripción de la guía. En `(33298,31388,7)`, la vista de Nexa mostró el bosque de árboles encantados y la marca roja en el tile objetivo; el OTBM registra los objetos `1004` y `9996` (Dry Solstice Tree) allí, y el sidecar conserva esos IDs.

**Estado de evidencia:** Nexa confirma visualmente que los candidatos caen en la tumba y el punto rojo del bosque descritos por la guía. Esto no confirma todavía bindings, área de activación, estado/animación del espíritu ni finalización en juego; falta prueba de paso/uso en Astra. El editor reportó al cargar el workspace un error de lectura de `items.xml` y varios looktypes inválidos para criaturas/NPCs; no se toma ese problema del editor como bug del mapa o del servidor. No guardé ni modifiqué el OTBM.

## Correspondencia de objetos Mateuz inspeccionada

- Crocodile Steak: item 10219 en `data/items/items.xml`.
- Obsidian Knife: item 5908 en `data/items/items.xml`.
- Wooden Flute: item 2948 en `data/items/items.xml`; el script de música general ya reconoce ese instrumento, por lo que la tarea debe integrarse sin romper su efecto global.
- `The Milkman` aparece declarado en `data/lib/core/achievements.lua`. En Mateuz, el recipiente es el bucket `2873` (`data/items/items.xml`) y el motor define `FLUID_MILK` como fluido blanco (`src/const.h`, `src/items.cpp`). La comprobación estática correcta para un Bucket of Milk es `itemid == 2873` y `item:getFluidType() == FLUID_MILK`; un vial `2874` con leche no cumple el requisito de bucket. La guía 8.60 solo dice que se lleve el bucket, no especifica si Curos conserva el recipiente vacío ni el comportamiento exacto al cobrar. Confirmar en Astra si se consume el bucket completo o se devuelve vacío antes de cerrar esa parte.
- El Killer Caiman Mateuz genera cadáver ID 10221 (`dead killer caiman`), que decae a 10222. El Dreadmaw también genera cadáver ID 10221, así que revisar solo el ID no basta para distinguir la especie si se mantienen monstruos posteriores a 8.60. La acción Obsidian Knife ya existe en `data/scripts/actions/tools/skinning.lua` y registra IDs de cadáveres mediante una tabla de probabilidad, luego entrega el producto y transforma el cadáver. El port debe integrarse en ese flujo, solo mientras To Feed a Beast esté activa, y reconocer de forma confiable un cadáver de Killer Caiman; una marca persistente en el cadáver al crearse es una posibilidad a validar. Registrar una acción paralela sobre item 5908 podría competir con el registro actual y eludir consumo/decay. No encontré una probabilidad histórica verificable para obtener el steak, así que no añadiré una tasa arbitraria. TibiaWiki/TibiaGG confirma el objeto fuente y la interacción, pero omite el porcentaje.

El NPC fuente de Alkuriuis (`data/npc/scripts/Curos.lua`) no contiene ninguna de las cuatro tareas repetibles: solo conserva las ramas de Days of Doom y las dos misiones de An Uneasy Alliance. Por eso no hay un flujo de tareas heredado que se pueda copiar para resolver el random/cooldown; el contrato debe construirse desde la guía 8.60 y probarse. La tabla de skinning Mateuz usa un único corpse ID para Killer Caiman y Dreadmaw, por lo que cualquier extensión debe guardar/consultar una marca de especie en el objeto corpse dentro del flujo existente, y no habilitar el steak para todos los cadáveres 10221.

## Salvaguardas de implementación y QA

1. Requerir ambas misiones de An Uneasy Alliance completadas antes de ofrecer tareas.
2. Guardar por jugador la tarea vigente y el vencimiento de cooldown; no asignar otra mientras haya una pendiente ni permitir reportes de una tarea distinta.
3. Aplicar comprobación, consumo, entrega de recompensa y persistencia en orden transaccional: si no cabe el oro/objeto de recompensa, no consumir la entrada ni cerrar la tarea; si todo es oro/XP, completar sin duplicar con repetición del diálogo.
4. La tarea de Caimán debe requerir específicamente Killer Caiman y Obsidian Knife y producir el item Mateuz Crocodile Steak 10219; revisar drop/cadáver y consumo exacto antes de codificar.
5. La tumba requiere completar al pararse sobre el sqm exacto indicado por el mapa. La tarea del espíritu requiere tocar la flauta desde el sqm con sangre frente al árbol; una falla invoca dos Haunted Treelings o dos Carniphilas y debe esperar al estado inicial del espíritu antes de otro intento. Ambos requieren selector y coordenadas respaldados por la instancia activa. Probar exclusividad por jugador, repetición, intentos fallidos y coexistencia con el uso normal de la flauta.
6. En Astra, probar cada tarea asignada y completada, cooldown inmediato y cumplido, abandono/reintento, objeto incorrecto, inventario/capacidad y doble `task`/`yes`. Registrar captura/log y el SHA del mapa.

**Resultado actual:** investigación estática; ninguna de las cuatro tareas está implementada ni probada en Astra. El intervalo de 24 horas para el corte 8.60 está respaldado por la noticia oficial de 2013 que documenta el cambio 24→20 horas; el ancla exacta del timer en 8.60 aún requiere fuente contemporánea. La oferta aleatoria, storage de tarea activa y recompensas siguen pendientes de port; el porcentaje del steak, el estado visual del árbol y la coordenada exacta de la tumba siguen sin verificar. La identidad estática del Bucket of Milk quedó fijada a bucket `2873` con `FLUID_MILK`; el destino del recipiente al cobrar sigue pendiente de Astra. Esta ficha no declara Curos ni An Uneasy Alliance completados.

**Referencia histórica del cooldown:** [Tibia.com, Content Patch 14 March 2013](https://www.tibia.com/news/?id=2328&subtopic=newsarchive): enumera las cuatro tareas de Curos entre las que pasaron de 24 a 20 horas.

## Estado de la instancia Astra (11 dic 2026)

Se inspeccionó la ventana Astra disponible; estaba conectada a `Alkurius Compat Test` como `Rook Campaign Scout`, y el `tfs.exe` local provenía del runtime del Bot Tester. No se ejecutó ninguna interacción porque no era el servidor Mateuz de este repo. La validación de Curos sigue pendiente en la instancia correcta.
