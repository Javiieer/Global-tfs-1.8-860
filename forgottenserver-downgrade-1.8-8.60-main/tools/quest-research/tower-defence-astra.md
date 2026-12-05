# Tower Defence Quest · Carlin y Femor Hills

**Astra PASS**, 25 de noviembre de 2026. Un Knight de nivel 60,
grupo 1, hizo el recorrido completo de 325 puntos de paso en la copia
aislada de Mateuz. El bot habló con Bunny desde el pasillo. La prueba
de atravesar la puerta abierta de su sala recibió un rechazo de movimiento.

La misión de 8.10 usa los NPC de Mateuz e integra el recorrido en Tibia
Tales. Se requieren una Rope y un Fire Bug. Evan vende el Fire Bug por
100 gp en Liberty Bay. El personaje de prueba lleva ambas herramientas.
[Guía de 8.60](https://tibia-wiki.com/8.60/en/quests/Tower_Defence_Quest) · [Fire Bug](https://tibia.gg/en/wiki/fire-bug)

| Paso | Posición en Mateuz | Mecánica |
| --- | --- | --- |
| Encargo | Bunny Bonecrusher cerca de `32317,31751,5` | Abrir la puerta del castillo en `32318,31751,5` y decir `hi → hail general → mission → yes`. Entrega un parcel de suministros (140). |
| Entrega | Thanita cerca de `32535,31773,1` | Subir por las escaleras y hablar con `hi → mission`. Thanita toma el paquete y da la orden de matar al Goblin Leader. |
| Entrada de la cueva | `32593,31782,6` | Bajar por el agujero del estanque. Para subir por la salida interior se necesita cuerda. |
| Puerta sellada | `32600,31758,9` | Se abre después de llevar el paquete. La puerta usa el permiso de paso del motor. |
| Cama y combate | Cama en `32606,31756–31757,9`, puerta del líder en `32605,31754,9` | El Fire Bug abre la puerta. El crédito corresponde al ganador por daño del Goblin Leader que aparece en `32604,31753,9`. |
| Contraseña | Thanita, torre de Femor Hills | Volver con `hi → mission`. Thanita asigna una de las cuatro contraseñas y la anota en **Password from Thanita**. |
| Premio | Bunny Bonecrusher, castillo de Carlin | Decir `hi → hail general → mission` y la contraseña. Entrega 50 Shiver, 50 Earth, 50 Flaming y 50 Flash Arrows, con cobro único. |

Mateuz ya incluía los dos NPC, el Goblin Leader y las dos puertas.
La cama faltaba en la sala. El script coloca las dos mitades de la cama
de paja al arrancar y activa las puertas existentes. La posición de la
cama se eligió junto a la puerta del líder en el mapa Client ID.

El paquete 140 quedó definido como ítem de quest de 18 oz, conforme a su
entrada 8.60 y su grupo en el OTB de Mateuz. La definición anterior
enviaba a Astra un byte de contenedor que ese objeto no espera.
[Ficha del parcel 8.60](https://tibia-wiki.com/8.60/en/Items/Parcel_Watchtower)

Las pruebas de Lua confirmaron el bloqueo de la puerta antes de entregar
el paquete, la apertura con Fire Bug, el crédito exclusivo para quien
causó más daño y el registro independiente de las dos quests en Tibia
Tales.

El recorrido confirmó la entrega y el consumo del paquete, el uso de
cuerda, los 75 EXP del Goblin Leader y la contraseña en el diario.
Bunny rechazó una contraseña incorrecta y un segundo cobro.
Tras cerrar sesión, MariaDB conservó la etapa 5, la contraseña asignada
y las cuatro pilas de 50 flechas. La prueba con espacio para solo tres
pilas se hizo en Lua y confirmó que el premio parcial se revierte.

Ejecución `bf64e36112c94c2f818869ef09dd243a`. Mapa Client ID
`b60ae639ec11a4339d12a1fbada6febf118b7b00a3ee9f4932b0e48334b1c91a`.
TSV `9a1332c840102de62f69b71a2ead329b65b509a412b034d804c88595da00c607`.
Escenario `tower-defence.lua` del Tester Bot.

## Alcance de esa validación y mapa actual

La evidencia PASS anterior corresponde únicamente al OTBM con hash
`b60ae639ec11a4339d12a1fbada6febf118b7b00a3ee9f4932b0e48334b1c91a`.
La configuración actual de la carpeta principal usa `OTMap-ClientID`, cuyo
SHA-256 leído ahora es `e28aca8065b44d8910c9fb20790d2ef5b54590c1ab2cd1985a576967a3dbfc4a`;
por tanto, el recorrido PASS no certifica esta versión del mapa.

En la versión actual siguen presentes las dos puertas declaradas por el
script en `(32600,31758,9)` y `(32605,31754,9)`, además del spawn del Goblin
Leader que coincide con `(32604,31753,9)`. Sin embargo, el OTBM actual no
contiene nodos de objeto en las dos posiciones de la cama que usa el script
`(32606,31756,9)` y `(32606,31757,9)`, y no se encontró suelo ID 429 ni las
mitades de straw mat 764/765 en ese cuarto. El evento solo crea esas mitades
si el suelo en dichas posiciones es ID 429. Esto deja el uso del Fire Bug sin
un objetivo confirmado en este OTBM. Se conserva el resultado histórico, pero
la prueba Astra debe repetirse después de corregir/verificar el mapa actual.
No se editó el mapa ni se cambió la posición del evento en este lote.
