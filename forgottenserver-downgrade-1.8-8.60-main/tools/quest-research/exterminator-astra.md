# The Exterminator Quest · Carlin

**Astra PASS**, 25 de noviembre de 2026. Un Knight de nivel 40,
grupo 1, completó la ida y el regreso en la instancia aislada de
Mateuz TFS 1.8. El recorrido calculado tiene 69 puntos de paso,
incluidos los tres de entrada al gremio que se reutilizan al volver.

Padreia abre la misión con `hi → mission → yes`. Se baja dos pisos
por las alcantarillas, se vierte el veneno en el estanque y se vuelve
con `hi → mission`. La recompensa es una Small Sapphire, una Small Ruby,
una Small Emerald y una Small Amethyst. La misión se introdujo en 8.10.
[Guía de 8.60](https://tibia-wiki.com/8.60/en/quests/The_Exterminator_Quest)

| Paso | Posición en Mateuz | Comprobación |
| --- | --- | --- |
| Gremio de druidas | Puerta `32305,31817,7`. Padreia cerca de `32302,31814,7`. | El NPC entrega un Special Flask (135). Tibia Tales muestra la primera etapa. Un segundo encargo conserva un solo frasco. |
| Alcantarilla | `32327,31816,7` → `32327,31816,8` | Usar la rejilla 435. El Knight puede leer su Spellbook (3059) y lanzar `utevo lux`. |
| Escalera | `32313,31823,8` → `32313,31824,9` | Bajar a pie. En el regreso, la escalera conduce a `32313,31822,8`. |
| Estanque | `32306,31821,9` y `32306,31822,9` | Las dos casillas de agua (622) ya tienen AID 4207. El frasco se convierte en un Vial vacío (2874). Una casilla seca conserva el frasco. |
| Entrega | Regreso por la escalera 1948 hasta `32327,31817,7`, luego al gremio | Padreia entrega los cuatro ítems (3029, 3030, 3032, 3033) una vez y Tibia Tales marca la misión completada. |

El RAR de Alkurius confirmó el AID 4207 y que el frasco quedaba vacío.
La adaptación usa el NPC, los ítems y el diario de Mateuz. El storage
`595764419` conserva el progreso que escribía Padreia. Sus valores son
1 al aceptar, 2 al verter el veneno y 3 al cobrar.

La prueba de Lua simuló una entrega con espacio para solo tres gemas.
Se retiraron las tres antes de responder y un nuevo intento con cuatro
espacios entregó el lote completo. El escenario de Astra reintenta el uso
del veneno si el intento anterior aún mantiene activo el tiempo de espera
entre usos.

Tras cerrar sesión, MariaDB conservó el storage en 3, un vial
vacío y una gema de cada tipo.

Ejecución `511912ef4efb454fad77f448c0309a67`. Mapa Client ID
`b60ae639ec11a4339d12a1fbada6febf118b7b00a3ee9f4932b0e48334b1c91a`.
TSV `166547e3b939858dace6ec47b5c170a7101c4f8fe48e502b2285ec36ce9c863a`.
Escenario `exterminator.lua` del Tester Bot.
