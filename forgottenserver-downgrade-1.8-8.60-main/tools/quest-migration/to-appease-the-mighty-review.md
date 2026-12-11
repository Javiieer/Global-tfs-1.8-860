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

## Matriz estática de estados y casos Astra

| Caso | Secuencia de NPC | Estado esperado antes del cobro | Resultado esperado en Kazzan |
| --- | --- | --- | --- |
| Inicio bloqueado por facción | misión | sin cambio; sin iniciar | no iniciar si `MaridDoor >= 1` o `EfreetDoor >= 1` |
| Ruta corta 8.60 | Kazzan inicia → Umar → `mission` → `kazzan` → `peace` → Kazzan `mission` | misión 2; `toAppeaseUmarVisited=1`; Ubaid sin visitar | entregar 20 Platinum Coins; misión 4; rechazar otro cobro |
| Ruta larga, Marid primero | Kazzan inicia → Umar → `mission` → `kazzan` → `appeasement` → Ubaid → `mission` → `kazzan` → Kazzan | primero misión 2, luego 3 con ambas marcas en 1 | entregar 20 Platinum Coins; misión 4; rechazar otro cobro |
| Ruta larga, Efreet primero | Kazzan inicia → Ubaid → `mission` → `kazzan` → Umar → `mission` → `kazzan` → Kazzan | primero misión 2, luego 3 con ambas marcas en 1 | entregar 20 Platinum Coins; misión 4; rechazar otro cobro |
| Orden incorrecto/omisión | solo Ubaid y luego Kazzan | misión 2; Umar sin visitar | no entregar recompensa |
| Inventario sin capacidad | cualquier ruta válida; pedir `mission` sin espacio | etapa y marcas sin cambio de terminal | no consumir progreso; permitir reintento |

La matriz se deriva de los handlers Mateuz `data/npc/crystalserver/quests/{kazzan,umar,ubaid}.lua` y la asignación de marcas `data/lib/core/storages.lua`. La fuente 8.60 confirma que el atajo es específico de Umar; el camino solo Ubaid no debe bastar. Esto verifica coherencia del código y de sus condiciones, no el diálogo en vivo, la navegación, persistencia tras relog ni el comportamiento real de capacidad.

## Estado y verificación

**Adaptación estática, no validada en Astra.** La revisión de handlers confirma el orden de storages y la condición del atajo descritos en la matriz. No se probó en runtime el bloqueo por facción, ambas órdenes de visita, las dos respuestas de Umar, el atajo, capacidad insuficiente, persistencia ni el bloqueo de repetición. Las marcas separadas no cambian los NPC de facción ni añaden sistemas de Alkuriuis; registran solo el progreso de esta misión.
