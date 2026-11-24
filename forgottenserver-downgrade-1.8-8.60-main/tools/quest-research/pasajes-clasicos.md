# Bear Room y Triangle Tower

Pruebas del 23 de noviembre de 2026 en la instancia aislada de Mateuz TFS 1.8 con el mapa convertido a Client ID.

| Quest | Palanca | Obstáculo | Cofres de recompensa |
| --- | --- | --- | --- |
| Bear Room | AID 5638 en `32148,32105,11` | Roca en `32145,32101,11` | Chain Armor en `32141,32097,11`, Brass Helmet en `32144,32096,11` y bolsa con oro y flechas en `32146,32097,11` |
| Triangle Tower | UID 50023 en `32573,32121,7` | Muro en `32566,32119,7` | Bolsa con Garlic Necklace, Small Sapphire y Dwarven Ring en `32565,32119,3` |

El motor comprobó que cada palanca retira y restaura su obstáculo. Cuatro personajes de prueba abrieron los cofres desde Astra y recibieron una recompensa. Cada cofre rechazó el segundo intento del mismo personaje. El perfil probó el mensaje de entrega para las bolsas. Su contenido se contrastó con los objetos de recompensa del mapa y la implementación del servidor.

Las pruebas de cofres usaron teletransporte directo. Quedan pendientes las rutas completas a pie, incluida la bajada hasta el cofre de la llave y la apertura de la puerta AID 4601 en `32145,32100,11`.

La llave de cobre de Bear Room está en el cofre UID 64113 en `32150,32112,12`. Se adaptó el acceso con pico en `32149,32110,11` mediante la herramienta de Mateuz, reconociendo AID 104 solo en esa casilla. La prueba de Astra cobró la llave con teletransporte directo y bloqueó el segundo intento. [Resultados de Astra](resultados/pruebas-katana/clasificacion.csv)

El motor confirmó que el pico abre el hoyo Client ID 394 y que las puertas AID 4601 y 4603 cargan cerradas con llave. El uso de cada llave en su puerta y la salida de la cueva quedan pendientes en Astra. [Prueba del motor](resultados/pruebas-katana/motor.tsv)

[Pruebas del motor](resultados/pruebas-pasajes/motor.tsv) · [Observaciones de Astra](resultados/pruebas-pasajes/observaciones.jsonl)

[Guía de Bear Room para 8.60](https://tibia-wiki.com/8.60/en/quests/Bear_Room_Quest) · [Guía de Triangle Tower para 8.60](https://tibia-wiki.com/8.60/en/quests/Triangle_Tower_Quest)

## Bear Room · Prueba de cobros y recorrido pendiente

El manejador Lua de Mateuz pasó una prueba con dos jugadores simulados para
los UID 64113–64116. Cada cofre rechazó el inventario lleno, permitió
reintentar, bloqueó el segundo cobro exitoso y permitió que el otro jugador
cobrara. La llave conservó AID 4601 en la comprobación. En el OTBM, la bolsa
del UID 64116 contiene 40 Gold Coins y 12 Arrows, como indica la guía 8.60.

Para cerrar en Astra, empezar con cuerda y pico en las ruinas al norte de
Rookgaard. Bajar por la cueva principal hasta el piso 11, abrir el barro
(`32149,32110,11`), bajar a por la llave (`32150,32112,12`) y subir de vuelta.
Si la roca bloquea el paso, accionar la palanca en `32148,32105,11`.
Abrir con la llave la puerta en `32145,32100,11`, combatir al oso y
reclamar los tres premios. Comprobar la salida normal y, con el paso
bloqueado, la salida alternativa por la rejilla y la escalera de la sala
de arañas. Registrar el resultado con un personaje sin privilegios.
