# The Queen of the Banshees · Hidden Seal

La palanca UID 50002 en `32266,31863,11` retira el muro mágico 2128 que cubre la escalera en `32266,31860,11`. El pick abre el piso AID 101 en `32266,31892,12`. La llama UID 50004 en `32278,31903,13` lleva al jugador a `32266,31849,15`, guarda `Storage.Quest.U7_2.TheQueenOfTheBanshees.FirstSeal` y crea dos Ghosts y un Demon Skeleton. El portal de la cámara devuelve al jugador a `32275,31905,13`. Si el personaje ya tiene el sello, la llama lo devuelve a la casilla desde la que entró. [Código del sello](../../data/scripts/quests/alkurius/banshees_hidden.lua) · [Acción del pick](../../data/scripts/lib/register_actions.lua) · [Guía de 8.60](https://tibia-wiki.com/8.60/en/quests/The_Queen_of_the_Banshees_Quest)

El 25 de noviembre de 2026 Astra confirmó 38 pasos, entre ellos cinco transiciones, con dos knights de QA de nivel 120. El log del servidor registró las tres invocaciones de la primera visita. Después de cerrar sesión, MariaDB conservó `FirstSeal = 1` para el scout que cruzó la llama. El scout de control, que empezó en la cámara, quedó sin el sello. La autocuración con `exura ico` funcionó durante el combate y el segundo scout se curó con una poción fuerte con cero maná. [Plan, evidencia y hashes](https://github.com/Javiieer/Tester-Bot-TFS-1.8/blob/codex/qa-transiciones/assets/qa/banshees-hidden.md)

- La ejecución final de Astra fue `f94152f105334117afd83d86a6f51fe4`.
- El OTBM de QA fue `b60ae639ec11a4339d12a1fbada6febf118b7b00a3ee9f4932b0e48334b1c91a` y su TSV fue `edf1a12eb4be35b31effea25617e87d5e1c434be94122495ff4889fe5d811e4e`.
- Las casillas recorridas coinciden con el OTBM publicado en `b8a6f554ab9740865c9024855d9810533185287d`. El mapa conserva su formato Client ID.

La prueba de Hidden cubrió desde la palanca hasta el retorno y el intento de reentrada. El acceso a los premios tras el beso de la Reina requiere validar los demás sellos. [Auditoría de Banshees](banshees-astra.md)
