# Ciudadanía, santuarios y suministros 8.60

| Punto de Thais | Entrada | Destino |
|---|---|---|
| Ciudadanía | 32369,32246,6 | Templo 32369,32241,7 |
| Santuario de hielo | 32358,32242,6 | 32192,31419,2 |
| Santuario de tierra | 32360,32239,6 | 32972,32227,7 |
| Santuario de fuego | 32380,32242,6 | 32911,32336,15 |
| Santuario de energía | 32377,32239,6 | 33059,32716,5 |

La salida de cada santuario vuelve al gremio desde el que se entró. Para
entrar hace falta nivel 30. El encantamiento de gemas pide premium, nivel
30, 300 de mana y 2 soul por gema. Druidas usan zafiro para hielo y
esmeralda para tierra. Sorcerers usan rubí para fuego y amatista para
energía. Las gemas se usan sobre el altar correspondiente.

El script vincula los 13 teleports de ciudadanía, las 44 entradas y las
13 salidas registradas en el mapa con los Town y Tile de Mateuz. Svargrond
usa el almacenamiento de la prueba de bárbaro de Mateuz.

Las suites Astra `--verify-portals`, `--verify-supplies` y `--verify-gems`
se ejecutaron en el servidor aislado. Se comprobó la ciudadanía de Thais
en la base de datos, las cuatro idas y vueltas de Thais, y dos gemas
transformadas por cada elemento. El coste observado fue 600 de mana y 4
soul para cada pila de dos.

La matriz completa de Astra confirmó los 13 cambios de ciudadanía con
el mensaje de ciudad y la llegada al templo correctos. También confirmó
las 44 idas y vueltas de los santuarios, distribuidas en 11 ciudades.
Ab'Dendriel y Farmine tienen ciudadanía en el mapa convertido y el
inventario no muestra entradas de santuario en esas dos ciudades.
Svargrond se probó con la prueba de bárbaro completada en el scout.
Las coordenadas y el resultado individual están en
`resultados/matriz-portales/clasificacion.csv`.

Los sanadores pueden apuntar IH y UH a otros personajes. La prueba de
arranque valida el envío a ese destino con un combat simulado. La ronda
de Astra confirmó el efecto sobre el propio scout y el descuento de una
unidad de cada poción o runa. El primer ensayo usó un rango con flags que
impiden ganar salud y mana. Las pruebas válidas usaron el grupo normal.

La [prueba con dos ventanas de Astra](resultados/duo-curacion.csv) confirmó
IH y UH de un druida sobre un knight, con descuento de una runa por uso.
La Great Mana Potion recuperó mana al druida y quedó intacta al intentar
usarla con el knight. La Great Health Potion recuperó vida al knight.
Quedan pendientes las runas de ataque y de campo.

Fuentes históricas: [actualización 8.60](https://www.tibia.com/news/?id=1387&subtopic=newsarchive),
[encantamiento clásico](https://tibia.fandom.com/wiki/Enchanting).
