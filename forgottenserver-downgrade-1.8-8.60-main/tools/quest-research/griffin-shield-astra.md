# Griffin Shield Quest · Maze of Lost Souls

La [guía de 8.60](https://tibia-wiki.com/8.60/en/quests/Griffin_Shield_Quest)
indica pala, cuerda, acceso de nivel 30 y tres recompensas. Los Client ID
y su distribución provienen del OTBM de Mateuz y se cotejaron con el
archivo `(8.6) Tibia Global Full com Questlog` en Server ID.

| Punto | Coordenadas de Mateuz | Mecánica |
| --- | --- | --- |
| Entrada de Northport | `32490,31697,7` | La pala abre el montículo y el jugador baja al piso 8. |
| Palanca | `32528,31724,10` | Al girar a la derecha abre la entrada del laberinto. Girar a la izquierda mantiene abierta la entrada hasta reiniciar. |
| Abertura del laberinto | `32483,31633,9` → `32483,31633,10` | El suelo cambia de Client ID 355 a 385. |
| Puerta este | `32486,31633,10`, AID 1030 | Nivel 30. Vuelve a cerrarse al salir de la casilla. |
| Griffin Shield | `32498,31721,15`, UID 9131 | Client ID 3433. El cuerpo entrega un escudo por personaje. |
| Obsidian Lance | `32500,31721,15`, UID 9132 | Client ID 3313. Los huesos entregan una lanza por personaje. |
| Dwarven Axe | `32503,31724,15`, UID 9133 | Client ID 3323. Los huesos entregan un hacha por personaje. |
| Puerta de Demona | `32483,31722,15`, AID 1060 | Nivel 60. |
| Portal de salida de Demona | `32400,31656,15` → `32512,31625,7` | Retorno de nivel 60 o superior desde Demona. |
| Portal del piso 14 | `32511,31722,14` → `32512,31622,8` | Permite volver desde Griffin sin entrar a Demona. La escalera en el destino sube a `32512,31623,7`. |

La acción de la palanca usa la posición exacta. Los tres contenedores
validan su UID, su posición y el contenido que se clona. El nivel 30 se
verifica también al cobrar porque el OTBM ofrece un descenso existente
cerca de la palanca por `32521,31726,10`. El mapa de QA conservó sus
conexiones. La prueba principal baja por los accesos del mapa y usa un
portal al salir de Demona.

## Evidencia y próximos recorridos

El [plan del Tester Bot](https://github.com/Javiieer/Tester-Bot-TFS-1.8/blob/codex/qa-transiciones/assets/qa/griffin-shield.md)
registra las ejecuciones, los reintentos y los hashes del OTBM y del TSV.
El tramo de la guía entre `32418,31597,11` y la escalera de
`32429,31579,11` queda sin verificar en Astra. El planificador del TSV
encontró un recorrido de regreso por la puerta este. Se usó ese camino
para llegar a los premios mediante el descenso existente cerca de la
palanca. La ausencia de un enlace en el TSV por sí sola no demuestra un
error en el mapa.

En Astra, un scout de nivel 240 y grupo 1 abrió la entrada, usó cuerda,
cobró las tres recompensas, comprobó el rechazo del segundo cobro en
cada contenedor y salió de Demona a `32512,31625,7`. Retomó el recorrido
desde su posición guardada tras dos interrupciones del tester.
MariaDB conservó los tres cobros y sus objetos después de reiniciar QA.

Dos scouts adicionales comprobaron el límite con el código final.
Nivel 29 recibió el rechazo del cofre del escudo. Nivel 30 cobró los
tres premios, la puerta de nivel 60 lo rechazó y regresó a la
superficie por el portal del piso 14 y la escalera. La ejecución
`c24a6075658d4c4aa457b8421f1098e0` pasó 44 pasos.

El OTBM ya tiene los contenedores para las siguientes quests de Demona.
Estas coordenadas son de inspección del mapa. El cobro y los requisitos
de esas quests siguen pendientes de prueba.

| Quest | Contenedores para comprobar |
| --- | --- |
| Crystal Wand | UID 9144 en `32479,31611,15` y UID 9143 en `32481,31611,15`. |
| Purple Tome | UID 9200 en `32421,31594,15` y mapas UID 9188 y 9201 en `32424,31591,15` y `32427,31591,15`. |
| Demona Ring | Stealth Ring UID 64137 en `32504,31596,14` y Energy Ring UID 64132 en `32515,31596,14`. |
