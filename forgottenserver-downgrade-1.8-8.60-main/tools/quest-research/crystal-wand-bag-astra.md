# Crystal Wand · Bolsa y pergamino de Twinkiller

La guía de 8.60 describe el segundo premio como una bolsa con el
Silver Rune Emblem y un documento de Twinkiller. La biblioteca
de Demona identifica el documento como un pergamino de Ferumbras
y lo sitúa en el cofre de la quest. La referencia de versiones
anteriores a los emblemas también describe una bolsa con pergamino
y la runa Sudden Death. [Guía 8.60](https://tibia-wiki.com/8.60/en/quests/Crystal_Wand_Quest) · [Ficha del pergamino](https://www.tibiawiki.com.br/wiki/Twinkiller_Rune_(Book)) · [Referencia previa a 8.60](https://aelindor.com/wiki/quests/crystal-wand-quest)

Un catálogo de 2009 enumera una runa de seis cargas junto con la
varita. El archivo de referencia `(8.6) Tibia Global Full com Questlog`
también contiene esa runa. La ficha del emblema plata fecha su
introducción en 8.6. Por tanto, la bolsa y el pergamino se documentan
antes del emblema y el emblema es la variante empleada para 8.60.
La reconstrucción se apoya en el conjunto de guías y catálogos.
[Catálogo de 2009](https://itibia.wordpress.com/quest/) · [Ficha del emblema](https://www.tibiawiki.com.br/wiki/Silver_Rune_Emblem_(Sudden_Death))

| Cofre en Mateuz | Recompensa |
| --- | --- |
| UID 9144 en `32479,31611,15` | Crystal Wand, Client ID 3068. |
| UID 9143 en `32481,31611,15` | Bolsa 2853 con un emblema 11609 y un pergamino 2819, de tipo Parchment (A). |

Las coordenadas reflejan el reparto del OTBM de Mateuz. La referencia
en inglés sitúa el pergamino en el cofre izquierdo. En Mateuz se
agrupó con el emblema en su cofre actual y se conservó el registro de
cobro del UID 9143. Se clona el emblema existente y se empaqueta al
entregarlo. El pergamino usa una redacción propia en inglés sobre el
encargo de Ferumbras a Gelunidas. [Ubicación en la guía](https://tibia.fandom.com/wiki/Twinkiller_Rune_(Book))

[Planes y evidencia de Astra](https://github.com/Javiieer/Tester-Bot-TFS-1.8/blob/codex/qa-transiciones/assets/qa/crystal-wand-bag.md)

## Prueba en QA

En Astra, la ejecución `e486458ff73d4bc8b64464c216d6eaeb` aprobó
los 11 pasos. La bolsa contenía un emblema y un pergamino. Se leyó
el texto dentro del cliente. Los dos cofres rechazaron el segundo
cobro y el cofre de la bolsa rechazó al scout de nivel 59.

Tras reiniciar la instancia, MariaDB conservó los dos cobros, la
varita y la bolsa con un emblema y un pergamino con texto. En la
ejecución `34ce6ac0615e42debb7e2608936d4983`, el scout con un cobro
anterior en el UID 9143 recibió el rechazo al intentar reclamar
la bolsa.
