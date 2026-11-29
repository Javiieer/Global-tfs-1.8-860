# The Queen of the Banshees · True Path Seal

La cuadrícula del piso 14 tiene diez baldosas seguras AID 50014 y quince incorrectas AID 50015. Las seguras muestran un destello verde. Las incorrectas devuelven al jugador a `32185,31939,14`. El evento de la quest se ejecuta antes que la regla genérica de nivel para estas baldosas. [Código del sello](../../data/scripts/quests/alkurius/banshees_true_path.lua) · [Guía de 8.60](https://tibia-wiki.com/8.60/en/quests/The_Queen_of_the_Banshees_Quest)

La llama UID 50012 en `32192,31938,14` lleva al jugador a `32268,31856,15` y guarda el `FifthSeal` que lee la Reina. El portal `32267,31858,15` lo devuelve al inicio. Si el jugador ya reclamó el sello, la llama también lo devuelve al inicio. [Diálogo de la Reina](../../data/npc/crystalserver/quests/the_queen_of_the_banshees.lua)

La ejecución `5b35bfecce5340c6ac08e8501b151cac` del 26 de noviembre de 2026 confirmó 44 pasos y seis transiciones con dos scouts de nivel 120. Astra registró dos rechazos por pisar una baldosa incorrecta, el recorrido de las diez seguras, la llama, el retorno y el rechazo de una segunda reclamación. MariaDB conservó `FifthSeal = 1` solo para el scout que cruzó la llama. [Plan, evidencia y hashes](https://github.com/Javiieer/Tester-Bot-TFS-1.8/blob/codex/qa-transiciones/assets/qa/banshees-true-path.md)
