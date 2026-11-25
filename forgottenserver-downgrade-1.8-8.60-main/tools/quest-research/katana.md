# Katana Quest en Rookgaard

Adaptación sobre el OTBM convertido, con los Client IDs de Mateuz y la guía histórica como referencia. Los tres cuerpos del mapa conservan su contenido y el manejador cobra una vez por personaje y cuerpo. Si la entrega falla por capacidad, se puede reintentar.

| Paso | Coordenadas | Identificador |
| --- | --- | --- |
| Tumba central | `32151,32150,7` | Suelo 593 en el OTBM. La pala de Mateuz lo transforma en el agujero 594. |
| Cuerpo con Silver Key | `32176,32132,9` | UID 64110, llave 2969 con AID 4603 |
| Puerta con llave | `32179,32149,10` | AID 4603 |
| Palanca oculta | `32182,32145,11` | AID 5637 |
| Puerta que abre la palanca | `32177,32148,11` | Cerrada 5107, abierta 5108 |
| Cuerpo con Katana | `32174,32149,11` | UID 64111 |
| Cuerpo con Viking Helmet | `32175,32145,11` | UID 64112 |

Las primeras pruebas verificaron los premios y la puerta por separado.

Una prueba Lua con objetos simulados comprobó que la palanca abre y cierra, y que conserva la puerta abierta si alguien ocupa la casilla. En cada cuerpo comprobó el reintento tras una entrega fallida y el bloqueo tras un cobro exitoso. El contenido, las posiciones y el AID de la llave se cotejaron en el OTBM.

En la instancia aislada, el motor abrió y cerró la puerta de la palanca y clonó la llave con su AID. Tres exploradores llegaron por teletransporte a sus cuerpos respectivos, recibieron el premio y comprobaron que el segundo intento quedaba bloqueado. [Resultados de Astra](resultados/pruebas-katana/clasificacion.csv)

[Guía histórica de Katana Quest](https://tibia-wiki.com/8.60/en/quests/Katana_Quest)

La revisión de la entrada cotejó el suelo de la tumba y la transformación
de la pala, incluido el cierre del agujero tras 60 segundos según
`items.xml`. El recorrido a probar va por el agujero oeste hacia los
esqueletos, luego al punto de cuerda al este y a los campos de veneno.
Después de obtener la llave, bajar por el agujero al este, usar la llave
AID 4603, accionar la palanca y reclamar los dos premios antes de volver.
Anotar en Astra cualquier cambio de piso o puerta que bloquee el trayecto.

## Prueba en Mateuz y Astra · 24 de noviembre de 2026

Se ubicó a Admin Global junto al cuerpo de la llave y, tras recogerla,
junto a la puerta del piso 10. A partir de la puerta se recorrió el tramo
a pie en Astra.

- El cuerpo `64110` entregó la Silver Key (`2969`). La llave `4603`
  abrió la puerta y permitió bajar por la escalera al piso 11.
- La palanca oculta `5637` abrió la puerta interior. El personaje cruzó
  a pie hasta los cuerpos de recompensa.
- Los cuerpos `64111` y `64112` entregaron una Katana (`3300`) y un
  Viking Helmet (`3367`). Ambos aparecieron en la mochila y rechazaron
  un segundo cobro.
- El teletransporte azul sacó al personaje de la sala de recompensas.
  En esa sesión se verificó la salida de la sala.

Una prueba del manejador Lua con dos jugadores simulados confirmó en los
UID 64110–64112 que un inventario lleno permite reintentar, que el segundo
cobro exitoso se bloquea y que un segundo personaje puede reclamar su
propio premio. [Ubicación histórica de la tumba](https://www.tibiawiki.com.br/wiki/Katana_Quest)

## Recorrido completo y persistencia

El 25 de noviembre de 2026, el tester recorrió la quest con un personaje
de grupo 1 desde la tumba hasta la superficie. Un primer intento se
atascó en la ruta automática frente al corredor de veneno. Con pasos
individuales, Astra cruzó el corredor, obtuvo la Silver Key y confirmó
que la puerta AID 4603 estaba cerrada antes de usarla. La palanca AID 5637
abrió la sala. Los cuerpos entregaron una Katana y un Viking Helmet.
Los tres cuerpos rechazaron un segundo cobro.

El personaje cruzó el portal 32171,32145,11 hacia 32166,32148,11.
El segundo portal, en 32167,32145,11, lo devolvió a 32179,32148,11,
fuera de la sala. Usó cuerda y escaleras hasta salir en 32151,32151,7.
El tester guardó la corrida bajo el SHA256 del OTBM importado.
[Escenario Lua](https://github.com/Javiieer/Tester-Bot-TFS-1.8/blob/v0.2.0/assets/qa/katana.lua)

Después de reiniciar la instancia aislada, el mismo personaje repitió los
tres cuerpos desde un punto de prueba junto a la llave. Los tres
rechazaron la entrega y el inventario conservó una copia de cada objeto.
[Bitácora](resultados/pruebas-katana/recorrido-y-persistencia.txt)
