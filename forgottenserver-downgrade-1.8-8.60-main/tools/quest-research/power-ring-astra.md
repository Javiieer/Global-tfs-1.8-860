# Power Ring Quest · Femor Hills

**Astra PASS**, 25 de noviembre de 2026. Un Knight normal hizo la ida
y vuelta desde el río con el plan JSON del Tester Bot. El informe
registró 82 comprobaciones, incluidos el libro de magias, Light, las
escaleras, la cuerda y los dos cobros únicos.
[Guía de 8.60](https://tibia-wiki.com/8.60/en/quests/Power_Ring_Quest)

| Punto | Posición en Mateuz | Resultado |
| --- | --- | --- |
| Río al norte de la alfombra | `32576,31797,7` | Usar cuerda en el Rope Spot 386. En Mateuz se llega a `32576,31798,6`. |
| Entrada subterránea | `32593,31782,6` | Bajar por el agujero hacia el primer piso de la cueva. |
| Camino al tesoro | `32608,31778,7` y `32602,31782,8` | Descender a los pisos 8 y 9. En el regreso, subir con cuerda desde `32608,31778,8`. |
| Caja de Power Ring | `32599,31776,9`, UID 50046 | Client ID 3050. Entrega uno. El segundo uso se rechaza. |
| Caja de Bronze Amulet | `32601,31776,9`, UID 50047 | Client ID 3056 con 200 cargas. Entrega uno. El segundo uso se rechaza. |
| Regreso | `32576,31800,7` | El personaje volvió con los dos premios en la bolsa. |

Las cajas ya estaban en el OTBM con AID 2000 y sus premios. Se registró
cada UID en el sistema de recompensas de Mateuz. Cada caja guarda su
propio cobro y la entrega prioriza la mochila para mantener el anillo
sin equipar.
MariaDB confirmó ambos premios guardados tras cerrar sesión y las
200 cargas del amuleto.

Una pasada quedó detenida al subir del piso 9 y volver a caer por el
agujero. El plan final divide la salida y recorre las casillas de la
cueva de una en una para mantener el recorrido previsto.

Ejecución `a455e0ae297d4646a6a8a3268f728a44`. Mapa Client ID `b60ae639ec11a4339d12a1fbada6febf118b7b00a3ee9f4932b0e48334b1c91a`.
TSV `9a1332c840102de62f69b71a2ead329b65b509a412b034d804c88595da00c607`.
Archivo `assets/qa/power-ring.plan.json` del Tester Bot.
