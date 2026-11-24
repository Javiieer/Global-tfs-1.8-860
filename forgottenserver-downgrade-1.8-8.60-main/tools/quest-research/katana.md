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

Queda pendiente una ronda completa con pala, cuerda, llave y un personaje de Rookgaard. Debe incluir abrir la tumba, llegar a los campos de veneno, abrir la puerta AID 4603 con la llave entregada, usar la palanca, reclamar ambos premios y verificar la salida.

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

Una prueba del manejador Lua con dos jugadores simulados confirmó en los
UID 64110–64112 que un inventario lleno permite reintentar, que el segundo
cobro exitoso se bloquea y que un segundo personaje puede reclamar su
propio premio. [Ubicación histórica de la tumba](https://www.tibiawiki.com.br/wiki/Katana_Quest)
