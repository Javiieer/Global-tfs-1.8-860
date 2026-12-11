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

### Elathriel · compra de Copper Key

La rama clásica `ashari` → `key` → `yes` ofrece la Copper Key por 5.000 gp.
El script Mateuz usa el objeto 2970 y le asigna AID 3012, que coincide con
la puerta de Hellgate del mapa ClientID. La compra ahora intenta colocar la
llave directamente en el inventario antes de cobrar. Si no cabe, no descuenta
dinero; si el pago bancario falla, retira la llave creada. Solo confirma la
compra y asigna AID 3012 después de cobrar correctamente.

**Estado: adaptación estática.** Revisado el flujo de pago, entrega y AID;
no es una prueba funcional. Falta validar en Astra: inventario lleno con
5.000 gp, compra exitosa y llave con AID 3012, fondos insuficientes sin llave,
y apertura de la puerta de Hellgate. La ficha previa documenta la apertura
de la puerta y el recorrido con una llave, pero no prueba estos cuatro casos
de compra tras esta corrección.

Fuente de NPC: [Elathriel en TibiaWiki](https://tibia.fandom.com/wiki/Elathriel).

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
