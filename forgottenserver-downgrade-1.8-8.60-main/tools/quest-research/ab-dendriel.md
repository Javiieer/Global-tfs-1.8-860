# Ab’Dendriel 8.60

## Acceso a Hellgate

Astra pasó el recorrido desde `32654,31673,7` con un personaje de grupo
jugador. Elathriel cobró 5000 gp en el piso 9 y entregó la Copper Key.
Mateuz restaura el estado bloqueado de la puerta AID 3012
en `32675,31649,10` al cargar el OTBM Client ID `deaa6d9`.
Astra confirmó el rechazo al usarla directamente, la apertura con la
llave y el cruce del portal `32675,31646,10 → 32725,31589,12`.
MariaDB guardó la llegada y la llave con AID 3012.

La prueba llegó hasta la plataforma de Hellgate. La subida de la
escalera, la cadena de llaves de Draconia y el regreso quedan pendientes.

[Plan y registro de Astra](https://github.com/Javiieer/Tester-Bot-TFS-1.8/blob/codex/venore-quests/assets/qa/ab-dendriel-hellgate.md) ·
[Guía de la ruta](https://tibia.gg/en/wiki/draconia-quest)

## Exploración de Hellgate y Draconia

El scout de Hellgate subió la escalera de `32725,31589,12`,
llegó a `32779,31564,11` y regresó a la plataforma. El TSV
de esta prueba empieza en x=32665. El primer agujero del recorrido
a Redbone Castle descrito por la referencia está en `32590,31575,11`.

En Draconia, un personaje sin llaves abrió directamente la puerta
AID 3001 en `32814,31597,7`. Astra confirmó el cambio de 5098 a
5099 y la presencia de la llave 3002 en `32802,31576,7`.
El OTBM registra la llave 3001 dentro del esqueleto UID 19911 de
`32794,31572,7`. El scout llegó al cadáver desde el corredor oeste.
El intento de abrirlo agotó el tiempo sin confirmar el cobro.
Queda recuperar la llave y comprobar el cierre con la cadena jugable.

[Planes, recorridos y hallazgos](https://github.com/Javiieer/Tester-Bot-TFS-1.8/blob/codex/venore-quests/assets/qa/edron-ab-scouts.md) ·
[Coordenadas de la ruta hacia Redbone Castle](https://mortha.net/quest?id=draconia)

## An Old Dragonlord: intercambio White Mushroom → Dragonfetish

IDs Mateuz verificados en `data/items/items.xml`: White Mushroom `3723`; Dragonfetish `3206`. La guía de Draconia describe el intercambio como una salida alternativa; el handler se corrigió estáticamente para no consumir el hongo antes de entregar el fetiche y para impedir duplicarlo mientras el anterior siga en posesión. Se eliminó la referencia a `Storage.Dragonfetish`, que no existe en las definiciones de storages del repo. La fuente consultada sobre repetición indica que se puede pedir otro después de usar el primero.

**No probado en Astra:** falta confirmar que el fetiche se consuma en el altar del mapa actual, que el NPC permita repetir después de ese consumo y que el hongo permanezca intacto cuando no hay capacidad.
