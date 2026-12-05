# Revisión estática de las cadenas Djinn 8.60

Alcance de esta revisión: el inicio de To Appease the Mighty y el acceso de las facciones Efreet/Marid en Kazzan, Melchior, Umar y Ubaid. No sustituye el recorrido ni la validación en Astra.

## Melchior

Se comparó `melchior.lua` de Mateuz con Alkuriuis. Ambos responden al keyword `word of greeting`, revelan `DJANNI'HAH`, guardan `Faction.Greeting = 1` y marcan el grupo de facciones como iniciado; además, advierten que la elección de bando es permanente. Umar y Ubaid requieren ese saludo antes de la primera conversación, y al aceptar un bando ambos cambian el storage de saludo a 0. La dependencia interna coincide con el paso histórico de hablar primero con Melchior.

**Estado:** revisión estática sin discrepancia localizada en este segmento. Pendiente Astra: comprobar que la palabra desbloquee a ambos NPC, que no muten storages al hablar solo `greeting` y que la elección no sea reversible.

## Kazzan: To Appease the Mighty

La guía 8.60 permite comenzar por cualquiera de las dos fortalezas, repetir la visita en la otra y volver con Kazzan; también documenta la alternativa corta de ofrecer paz a Umar. Alkuriuis/Mateuz solo registraban la secuencia Umar→Ubaid; además, Umar no aceptaba el keyword `peace`. Mateuz ahora registra cada fortaleza con storages separados, acepta el orden Ubaid→Umar y permite la respuesta corta de paz de Umar. Kazzan paga 20 Platinum Coins (item Mateuz 3035) para la ruta Umar-corta o ambas fortalezas, y fija el estado final 4 solo después de que `addItem` tiene éxito. Sin capacidad, se conserva la etapa para reintentar.

La fuente Alkuriuis condicionaba el cobro a etapa 2 y no protegía la transición ante falta de inventario. La adaptación sigue las variantes expresas de la guía histórica y conserva el tipo/cantidad del premio. Se mantiene el bloqueo de inicio tras elegir una facción. Los personajes que ya tenían etapas 2/3 sin las nuevas marcas se manejan con compatibilidad conservadora, aunque no se puede inferir si un estado 3 antiguo representa una recompensa corta ya cobrada o una recompensa larga pendiente.

**Estado:** adaptación estática. Pendiente Astra: bloqueo de inicio tras elegir facción; Ubaid→Umar; Umar→Ubaid; ruta corta `peace` en Umar; item/recompensa exacta; falta de capacidad; persistencia y cobro repetido. La compatibilidad de storages antiguos también requiere inspección con un personaje de prueba que ya tenga esos valores.

## Ubaid y Umar

Los handlers Mateuz permiten saludo normal a quien ya tiene `Faction.EfreetDoor = 1` (Ubaid) o `Faction.MaridDoor = 1` (Umar); la palabra se exige en el primer acceso y el storage del bando opuesto conserva su exclusión. Para To Appease the Mighty, Umar y Ubaid ahora aceptan al primer contacto en cualquiera de los órdenes. Umar maneja la respuesta `appeasement` (rechazo) y el atajo `peace` (aceptación); las visitas se guardan por NPC y se exige la otra fortaleza para completar la ruta larga.

**Estado:** corrección estática, Astra pendiente. Falta comprobar primer saludo, membresía, retorno con `hi`, bloqueo de la otra facción, treaty dialogue en cada NPC, storages, recompensa y persistencia.

## Referencias

- [To Appease the Mighty Quest 8.60](https://tibia-wiki.com/8.60/en/quests/To_Appease_the_Mighty_Quest)
- [The Djinn War - Efreet Faction](https://tibia-wiki.com/8.60/en/quests/The_Djinn_War_Efreet_Faction)
- [The Djinn War - Marid Faction](https://tibia-wiki.com/8.60/en/quests/The_Djinn_War_Marid_Faction)
