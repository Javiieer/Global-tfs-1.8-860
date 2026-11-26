# Tesoros de Demona · Mateuz 8.60

Crystal Wand, Demona Ring y Purple Tome comparten el acceso de Griffin
Shield y la puerta de nivel 60 en `32483,31722,15`. La ruta de Northport
quedó registrada en [Griffin Shield](griffin-shield-astra.md). Los
contenedores estaban en el OTBM con AID 2000 y los ítems correspondientes
en su interior. Mateuz ahora valida su UID, posición, contenido y nivel
antes de clonar cada premio. El cobro se guarda por personaje y UID.

| Quest | Premios y posición |
| --- | --- |
| Crystal Wand | Crystal Wand, UID 9144 en `32479,31611,15`. Silver Rune Emblem de Sudden Death, UID 9143 en `32481,31611,15`. |
| Demona Ring | Stealth Ring, UID 64137 en `32504,31596,14`. Energy Ring, UID 64132 en `32515,31596,14`. |
| Purple Tome | Purple Tome, UID 9200 en `32421,31594,15`. Mapas UID 9188 y 9201 en `32424,31591,15` y `32427,31591,15`. |

El archivo de referencia `(8.6) Tibia Global Full com Questlog` usa
Server ID. Confirma en las mismas casillas la varita (2184), los mapas
(1956 y 1957) y el tomo (1982). Ese archivo tiene una runa Sudden Death
(2268) en la casilla del emblema de Mateuz. La guía 8.60 enumera el
emblema como premio y también menciona un libro junto con él. Los dos
cofres revisados de Mateuz contienen un objeto cada uno y los otros
libros inspeccionados de la sala tienen títulos distintos. La bolsa y
el libro de la guía siguen pendientes de cotejo con una fuente de 8.60
que permita confirmar su ubicación y contenido. [Crystal Wand 8.60](https://tibia-wiki.com/8.60/en/quests/Crystal_Wand_Quest)

Los hashes, transiciones y pasos reproducibles se registran en el
[plan del Tester Bot](https://github.com/Javiieer/Tester-Bot-TFS-1.8/blob/codex/qa-transiciones/assets/qa/demona-treasures.md).

## Resultados en Astra

Un scout de nivel 59 recibió el rechazo de la puerta y uno de nivel 240
cruzó a Demona sin privilegios. Los siete objetos se obtuvieron y
cada contenedor rechazó el segundo uso. El tester registró en sesiones
distintas las ramas de los tesoros y el regreso a superficie por
`32400,31656,15` → `32512,31625,7`. Algunos scouts quedaron atrapados
en combate. Los reintentos salieron de puntos ya comprobados y
usaron la escalera oriental para los anillos y el pasillo sur de
la biblioteca para el tomo. La cura `exura ico` eliminó la parálisis
y el cliente confirmó el consumo de pociones de maná.

Tras reiniciar QA, MariaDB conservó los siete registros de cobro
de los scouts de las pruebas.
