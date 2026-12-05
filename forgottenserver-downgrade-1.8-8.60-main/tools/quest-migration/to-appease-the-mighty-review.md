# To Appease the Mighty — revisión de migración NPC 8.60

## Referencia histórica

La guía de 8.60 fecha la misión en Update 8.1 y describe las variantes válidas: visitar ambas fortalezas en cualquier orden, o usar el atajo de ofrecer `peace` a Umar en la fortaleza Marid y omitir Ubaid. La rama normal con Umar distingue `appeasement` (los Marid rechazan el tratado) de `peace` (lo aceptan); después de la ruta normal se visita la otra fortaleza y se vuelve a Kazzan.

Fuentes: [To Appease the Mighty Quest 8.60](https://tibia-wiki.com/8.60/en/quests/To_Appease_the_Mighty_Quest), [transcripción histórica del diálogo y el atajo de Umar](https://tibia.fandom.com/wiki/To_Appease_the_Mighty_Quest).

## Adaptación actual

- Kazzan inicia el estado `ToAppeaseTheMightyQuest = 1`, sujeto a no haber elegido ya una facción.
- Umar y Ubaid pueden ser el primer NPC visitado. Se registra la visita por separado en `PlayerStorageKeys.toAppeaseUmarVisited` (100161) y `toAppeaseUbaidVisited` (100162).
- Umar conserva la ruta larga al decir `appeasement` y responde al atajo `peace`; ambas opciones registran su visita. `peace` permite volver directamente a Kazzan.
- Ubaid registra su respuesta a Kazzan. Para la ruta de ambas fortalezas, el segundo NPC solo puede completar el paso si la primera fortaleza quedó registrada.
- Kazzan acepta el atajo solo si Umar fue visitado y Ubaid no es requisito; acepta la ruta larga cuando ambos se registraron. Entrega 20 Platinum Coins (item Mateuz 3035) y fija el estado terminal 4 solo si el jugador puede recibir el premio.
- Los estados legados 2/3 sin marcas nuevas conservan acceso a la recompensa según el comportamiento anterior. Un estado antiguo 3 es ambiguo (atajo ya pagado o ruta larga pendiente), así que no es posible probar estáticamente que cuentas existentes no obtengan un reclamo adicional.

## Estado y verificación

**Adaptación estática, no validada en Astra.** No se probó el bloqueo por facción, ambas órdenes de visita, las dos respuestas de Umar, el atajo, capacidad insuficiente, persistencia ni el bloqueo de repetición. Las marcas separadas no cambian los NPC de facción ni añaden sistemas de Alkuriuis; registran solo el progreso de esta misión.
