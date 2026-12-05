# Revisión estática de las cadenas Djinn 8.60

Alcance de esta revisión: el inicio de To Appease the Mighty y el acceso de las facciones Efreet/Marid en Kazzan, Melchior, Umar y Ubaid. No sustituye el recorrido ni la validación en Astra.

## Melchior

Se comparó `melchior.lua` de Mateuz con Alkuriuis. Ambos responden al keyword `word of greeting`, revelan `DJANNI'HAH`, guardan `Faction.Greeting = 1` y marcan el grupo de facciones como iniciado; además, advierten que la elección de bando es permanente. Umar y Ubaid requieren ese saludo antes de la primera conversación, y al aceptar un bando ambos cambian el storage de saludo a 0. La dependencia interna coincide con el paso histórico de hablar primero con Melchior.

**Estado:** revisión estática sin discrepancia localizada en este segmento. Pendiente Astra: comprobar que la palabra desbloquee a ambos NPC, que no muten storages al hablar solo `greeting` y que la elección no sea reversible.

## Kazzan: To Appease the Mighty

La guía 8.60 permite volver con el tratado después de visitar ambas fortalezas y documenta una alternativa corta que visita solo a Umar. Mateuz solo aceptaba cobrar en el storage 3, lo que cubría Umar y después Ubaid, pero no la ruta corta de Umar (storage 2). Kazzan ahora acepta ambos estados, entrega 20 Platinum Coins (item Mateuz 3035) y avanza el storage únicamente si `addItem` tuvo éxito. Si no cabe el premio, el storage queda reclamable. La ruta corta termina en 3 y la ruta de ambas fortalezas en 4; ambos estados impiden volver a cobrar.

La fuente Alkuriuis condicionaba el cobro a etapa 2 y no protegía la transición ante falta de inventario. La adaptación sigue las dos variantes expresas de la guía histórica y conserva la cantidad y tipo de premio clásicos. La exclusión al iniciar tras elegir facción se mantiene.

**Estado:** adaptación estática. Pendiente Astra: rechazo de inicio para personaje que ya eligió facción, ambas rutas, recompensa exacta, falta de capacidad, persistencia y prevención de cobro repetido.

## Ubaid y Umar

Los handlers Mateuz ahora permiten saludo normal a quien ya tiene `Faction.EfreetDoor = 1` (Ubaid) o `Faction.MaridDoor = 1` (Umar); la palabra se exige en el primer acceso y el storage del bando opuesto conserva su exclusión. Esto alinea el gate de saludo con los NPC Alkuriuis.

**Estado:** corrección estática, Astra pendiente. Falta comprobar primer saludo, membresía, retorno con `hi`, bloqueo de la otra facción, treaty dialogue en cada NPC, storages, recompensa y persistencia.

## Referencias

- [To Appease the Mighty Quest 8.60](https://tibia-wiki.com/8.60/en/quests/To_Appease_the_Mighty_Quest)
- [The Djinn War - Efreet Faction](https://tibia-wiki.com/8.60/en/quests/The_Djinn_War_Efreet_Faction)
- [The Djinn War - Marid Faction](https://tibia-wiki.com/8.60/en/quests/The_Djinn_War_Marid_Faction)
