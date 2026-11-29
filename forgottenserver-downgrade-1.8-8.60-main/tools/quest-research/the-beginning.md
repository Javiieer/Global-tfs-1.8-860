# The Beginning · Ayudas del tutorial

La pasada de punta a punta ya cubre Santiago, Zirella, Carlos y el cruce a Rookgaard. Los resultados por paso y la residencia guardada constan en el [registro de Astra](the-beginning-astra.md).

En Astra, `!tutorial` abre la última indicación automática que recibió el
personaje. Si aún no recibió ninguna, muestra cómo iniciar con Santiago.
Santiago y Zirella conservan las flechas del mapa y añaden un texto breve
en inglés para cada paso. La ventana se muestra una vez por personaje y se
puede cerrar con OK, Enter o Escape. Los clientes clásicos reciben el texto
en el chat.

Las ventanas del tutorial en Astra usan una tarjeta con el objetivo y el
botón **Continue**. La primera muestra **Find Santiago**. Las flechas
clásicas son privadas y señalan puntos cercanos según el progreso: playa
y rampa, cofre, sótano, Zirella, pala y cuerda, Carlos y puente.

| Paso | Momento |
| --- | --- |
| Bienvenida | Primer saludo a Santiago o `!tutorial` sin historial |
| Abrigo | Santiago señala el cofre en `32033,32277,6` |
| Cucarachas | Santiago señala el acceso en `32036,32277,6` |
| Leña | Zirella señala el camino en `32064,32273,7`. Los árboles usables están en `32067,32281,7`, `32073,32276,7` y `32081,32276,7`. |
| Camino a Carlos | Zirella termina su encargo y señala el cofre en `32058,32266,6` |

En la instancia de prueba, abrir primero `!tutorial` en Astra. Confirmar
que el texto cabe y que los tres controles cierran la ventana. Cuando se
habiliten los NPC del tutorial en la copia, recorrer con un personaje de
nivel 1, comprobar cada pareja de flecha y ventana, volver a conectar y
verificar que los avisos automáticos ya leídos no se repiten.

## Recorrido clásico adaptado

La creación entrega un personaje de nivel 1, vocación 0 e inventario
vacío en PreRook (`31976,32277,7`). El primer ingreso muestra la ayuda de
Santiago en inglés. Carlos abre la selección de atuendo durante su lección.

| Paso | Punto en Mateuz | Comprobación |
| --- | --- | --- |
| Santiago | `32032,32273,6` | Saludar, sacar el Coat de la bolsa en el UID 50080 (`32032,32276,5`), equiparlo y recoger el Club del NPC. |
| Sótano | UID 50082 en `32033,32278,8` | Cobrar la Torch. Reunir tres patas de cucaracha. El encargo da 100 EXP. |
| Zirella | `32059,32270,7` | Usar un árbol seco, arrastrar la rama y usarla sobre el carro en `32060,32270,7`. Entregar el encargo y verificar 50 EXP. |
| Pala | UID 50093 en `32059,32265,7` | Cobrar la pala después del encargo. Abrir el suelo en `32067,32264,7`. |
| Cuerda | UID 50094 en `32067,32264,8` | Cobrar la cuerda y usarla en `32067,32265,8` para salir. |
| Carlos | `32082,32267,7` | Cambiar el atuendo, vender carne o jamón y comprobar la entrada a Rookgaard por el puente. |

El UID 50083 conserva objetos ajenos al tutorial en el mapa base. Su
acción lo mantiene cerrado. Los UID 50082 y 50094 sirven la antorcha y
la cuerda con cobro único, respectivamente. Las recompensas de platino
y anillo del mapa convertido no se entregan.

Comprobar a pie en Astra la aparición inicial, el acceso a los cofres, la
reapertura del agujero, el retorno con cuerda y el puente a Rookgaard.
El puente del pueblo es el elevado, con escaleras en `32075,32257,7`
y tablero en el piso 6. Las filas Y 32256 y 32252 están registradas por
posición en Mateuz. El cruce hacia el norte pide terminar las lecciones
de Santiago y Zirella y haber vendido carne o jamón a Carlos. Tras
cruzar la segunda fila, el personaje pasa a residir en Rookgaard.

## Pasada con Rook Ruta Prueba en Astra

Personaje de prueba nuevo, grupo 1, nivel 1, vocación 0, 0 EXP y sin
objetos iniciales. Apareció en la playa y mostró la tarjeta inglesa
**Find Santiago**. Las flechas azules se vieron en el sendero, en el
primer puente y junto a la escalera de la casa.

Se llegó a Santiago a pie, se abrió su diálogo con `hi` y se aceptó
la tarea. Se entró por el lado norte de la casa, se subió al cofre de
`32032,32276,5` y se cobró la bolsa. El segundo intento devolvió
`The chest is empty.`. Se abrió la bolsa y se equipó el Coat.
La [pasada completa del bot](the-beginning-astra.md) cubrió después el
regreso a Santiago, las cucarachas, Zirella, Carlos y el puente al pueblo.

## Prueba de cofres y leña sin cliente

En Lua se probaron los cinco cofres con dos personajes simulados. Pasaron
el rechazo de la casilla incorrecta, el reintento con espacio, el cobro
independiente por personaje y el bloqueo del cofre con objetos ajenos al
tutorial. La pala queda cerrada hasta que Zirella confirma el encargo.

La preparación del mapa repite el arranque sin duplicar el carro. Al
usar los árboles, se confirmó que un jugador no puede entregar la rama
de otro, usarla desde el inventario ni entregarla desde lejos. Si falla
la retirada de la rama, el progreso se conserva y permite reintentar.
La [pasada completa en Astra](the-beginning-astra.md) confirmó el
arrastre de la rama, el descenso con la pala y el regreso con la cuerda.

## Requisitos de traslado a la ciudad elegida

Para una beta limitada a Rookgaard, activar `rookgaardOnly = true` en
`config.lua` y reiniciar el servidor. La opción controla el paso del
Oráculo en el sistema Crystal y el texto del tutorial. Con `false`,
el Oráculo permite el viaje a personajes elegibles.

El mapa base es `mapName = "OTMap-ClientID"`. El sistema de NPC se
elige con `npcSystem` y la creación nativa con los ajustes `newPlayer*`
de `config.lua`. Para este recorrido, usar los NPC Crystal y los valores
de PreRook indicados arriba.

MyAAC crea personajes a partir de muestras de su base de datos. Para la
VPS, verificar con una cuenta normal que la web usa solo la muestra sin
vocación, nivel 1, inventario vacío y posición `31976,32277,7`, con
residencia PreRook (22). Activar la beta no reubica personajes existentes.

La revisión estática de teleports con destino explícito en el área de
Rookgaard y PreRook encontró cuatro conexiones locales, entre ellas las
de Katana. Las otras cinco entradas inspeccionadas apuntan a `0,0,0`.
Queda comprobar en Astra los pasos que ejecutan scripts y la creación
desde MyAAC en la instancia de la VPS.

1. **PreRook → Rookgaard.** En Mateuz el puente pide completar The
   Beginning: Santiago (estado 13), Zirella (8) y Carlos (7 o más
   tras vender carne o jamón). Al cruzar hacia el norte por la fila
   Y 32252 cambia la residencia a Rookgaard. Los encargos dan 150 EXP
   en total y faltan 4.050 EXP para nivel 8 si no se ganó EXP adicional.
2. **Rookgaard → Island of Destiny.** Residir en Rookgaard, tener nivel
   8 o 9 y carecer de vocación. En la Academia (`32104,32190,6`), decir
   `hi → yes → yes`. Se cambia la residencia al llegar a `32091,32027,7`.
3. **Island of Destiny → continente.** Elegir una vocación con
   `hi → join → yes` y hablar con Captain Kurt (`32097,31964,6`).
   Decir `hi → passage → ciudad → yes`. El viaje es gratuito y exige
   llevar como máximo 1.000 gp. El puerto recibe al personaje y el
   templo de la nueva residencia queda como punto de reaparición.

| Ciudad | Acceso | Puerto de llegada |
| --- | --- | --- |
| Ab'Dendriel | Gratis | `32734,31668,6` |
| Carlin | Gratis | `32387,31820,6` |
| Thais | Gratis | `32310,32210,6` |
| Venore | Gratis | `32954,32022,6` |
| Liberty Bay | Premium | `32285,32892,6` |
| Edron | Premium | `33175,31764,6` |
| Darashia | Premium | `33289,32481,6` |

Student Book, Bear Room, Katana, Present, Short Sword y las demás
quests de Rookgaard son opcionales para el traslado. También son
opcionales el equipo del gremio y las cuevas de la isla. La cuenta
Premium amplía los destinos, y el acceso al continente está disponible
para cuentas gratuitas.

Una prueba Lua con un personaje simulado recorrió el puente, el Oráculo,
la elección de Druid y el viaje a Thais. Comprobó el rechazo por lecciones
incompletas, residencia incorrecta, nivel fuera de rango, viaje sin
vocación, puerto Premium, exceso de oro y fallo de teletransporte. Queda
recorrer los diálogos y zonas en Astra. La prueba de Carlos debe incluir
la palabra `outfit` y confirmar que abre la selección sin dar por hecha
la venta de carne.

El 24 de noviembre, Slayer pruebas confirmó en Astra que recibió el
Coat del UID 50080 y la Torch del UID 50082. La captura muestra al
personaje en el sótano con ambos objetos equipados. Queda comprobar
el segundo cobro, la entrega de tres patas a Santiago y los 100 EXP
del encargo.

[Diseño original de CipSoft](https://www.tibia.com/news/?id=767&subtopic=newsarchive)
· [Santiago, video de 2009](https://www.youtube.com/watch?v=gp4-jPefIK0)
· [Zirella, video de 2009](https://www.youtube.com/watch?v=noGSbCw1pcc)
· [Carlos, video de 2009](https://www.youtube.com/watch?v=kxW3rmq4tQY)
