# The Beginning · Verificación en Astra

**PASS de punta a punta**, 25 de noviembre de 2026. El Tester Bot usó
un personaje nuevo de grupo 1, nivel 1, vocación 0, 0 EXP e inventario
vacío. La instancia aislada usó Mateuz TFS 1.8, protocolo 860 y tasas
x1. Se restauraron en la copia local los tres NPC Crystal con sus
apariciones del repositorio.

| Paso | Comprobación |
| --- | --- |
| Santiago | Desde `31976,32277,7` llegó a pie al NPC, equipó el Coat de la bolsa UID 50080 y recibió el Club. Consiguió la Torch del UID 50082 y bajó al piso 9. |
| Cucarachas | Mató tres cucarachas con el Club, abrió sus cuerpos y devolvió las tres patas a Santiago. El personaje llegó a nivel 2 con 100 EXP y terminó la lección de salud y comida. |
| Zirella | Arrastró una rama desde el árbol en `32067,32281,7` hasta el carro de `32060,32270,7`. Recibió otros 50 EXP. |
| Pala y cuerda | Cobró el UID 50093, abrió el suelo en `32067,32264,7` y recogió la cuerda del UID 50094. El rope spot `32067,32265,8` lo dejó en `32067,32266,7`. |
| Carlos | Abrió el selector de atuendo, cazó un conejo y vendió un trozo de carne por 2 gp en la ventana de comercio. |
| Puente | Cruzó el tablero del piso 6 y llegó a `32075,32246,7`. MariaDB guardó residencia Rookgaard (6), nivel 2, vocación 0 y 150 EXP. |

Astra rechazó el segundo cobro de los cuatro cofres. El recorrido
completo se ejecutó en una sola sesión. El tester guardó los 17 tramos
y la posición de retorno con cuerda. La confirmación de Zirella ahora
entrega las indicaciones antes de cerrar el diálogo.

Ejecución `f100de677c134bf1a965df8092e58cc1`.
Mapa Client ID `b60ae639ec11a4339d12a1fbada6febf118b7b00a3ee9f4932b0e48334b1c91a`.
TSV `6d0f1f0f304769226c1469f01fc1422761d72baf53944e26c8e43b70f46bdbe8`.
Escenario `the-beginning.lua`. [Guía histórica](https://tibia.fandom.com/wiki/The_Beginning_Quest)
