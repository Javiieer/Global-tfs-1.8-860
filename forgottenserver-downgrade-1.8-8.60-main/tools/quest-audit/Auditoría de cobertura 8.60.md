# Auditoría de quests de Global 8.60

**28 de noviembre de 2026.** El servidor del escritorio contiene el código y el mapa de las quests verificadas. De las **206 fichas de seguimiento**, **70** tienen evidencia de la mecánica principal en Astra (**34,0 %**) y **136** quedan por cerrar. Esta auditoría confirmó **ocho fichas que requieren cambios** y examinó **siete con implementación o pruebas parciales**. Las otras **121** todavía requieren comprobar su estado en Mateuz antes de decidir cuánto hay que fabricar.

## Conteo reconciliado

| Alcance | Con evidencia de la mecánica principal |
| --- | ---: |
| Rookgaard, lista base del proyecto | 19 de 19 |
| Carlin y alrededores, lista base | 12 de 12 |
| Venore y accesos inmediatos | 12 de 12 |
| Plains of Havoc y Outlaw Camp | 3 de 9 |
| Edron y sus cuevas | 23 de 23 |
| Jakundaf Desert, Panpipe | 1 |
| **Total de fichas distintas con evidencia** | **70** |

Las 203 filas del inventario incluyen 202 entradas del índice comunitario de 8.60 y Student Book. Rat, Torch y The Beginning se añaden desde el seguimiento de Rookgaard. El cruce normalizó nombres y eliminó el doble conteo de cadenas compartidas, submisiones, rutas y recompensas. El conteo limitado al índice queda en **66 de 202 con evidencia**. El Excel contiene 206 filas de seguimiento y conserva estados anteriores, como Bear Room en «Parcial». Usar esta auditoría y las fichas regionales para el estado vigente. [Índice de 8.60](https://tibia-wiki.com/8.60/en/quests) · [Inventario](Inventario%20de%20quests%208.60.md) · [Seguimiento por ciudad](Quests%20por%20ciudad.md) · [Edron](Edron%208.60.md)

Las 136 pendientes corresponden a dos fichas de la antigua sección «Parcial», 47 de «Referenciada» y 87 de «Por localizar», después de aplicar los cierres regionales. Las secciones antiguas describen cuánta información existía cuando se elaboraron. En esta auditoría, «por localizar» indica que hace falta cotejar NPC, mapa o mecánica antes de estimar implementación.

## Ocho fichas con corrección identificada

| Quest | Evidencia | Trabajo pendiente |
| --- | --- | --- |
| Draconia | Astra abrió la puerta AID 3001 en `32814,31597,7` sin llave. El OTBM conserva el esqueleto UID 19911 con la llave 3001. [QA de Hellgate y Draconia](../quest-research/ab-dendriel.md) | Restaurar el bloqueo de la puerta y probar la cadena de llaves, los premios y las salidas. |
| Killing in the Name of… | Grizzly Adams está en el mapa. Su script llama a rutinas de tareas sin definición localizada. El OTBM actual carece del UID y AID 3230 que usa el disparador de referencia de The Snapper. [Ficha de Crocodiles](../quest-research/cocodrilos.md) | Adaptar en Mateuz la inscripción, el evento de bajas, la entrega y el acceso por permiso al jefe. Empezar por Crocodiles y contabilizar la cadena una sola vez. |
| The Isle of Evil | El arranque había rechazado `Rapanaioboat` y `Rapanaioisleofevil` porque las claves `Game.createNpcType` no coincidían con los nombres del spawn. Ahora cada variante registra su alias exacto y conserva el nombre visible Rapanaio; el NPC del barco también tiene la secuencia de ocho confirmaciones antes de cambiar Questline 7→8. Es una corrección estática, aún no una validación de arranque ni de ruta. [Recorrido 8.60](https://tibia-wiki.com/8.60/en/quests/The_Isle_of_Evil_Quest) | Validar en Astra el spawn, los ocho yes, cancelación/reintento, tiles de salida/llegada, los jefes y el regreso. |
| The Shattered Isles | El arranque rechazó `Jack Fate Goroma`. `Jack Fate (Goroma)` ya contiene la entrega de madera y el permiso de viaje. [Recorrido 8.60](https://tibia-wiki.com/8.60/en/quests/The_Shattered_Isles_Quest) | Enlazar el NPC del naufragio y verificar reparación, vuelta y viaje posterior. |
| Blood Brothers | El arranque rechazó `A Wandering Soul` y `Harlow Vengoth`. La guía exige a A Wandering Soul para cargar el cristal. Mateuz registra `Harlow (Vengoth)` para el regreso. [Recorrido 8.60](https://tibia-wiki.com/8.60/en/quests/Blood_Brothers_Quest) | Completar la interacción del cristal y enlazar el transporte de vuelta. |
| The Explorer Society | El arranque rechazó `Captain Max Calassa`. `Captain Max (Calassa)` ya contiene el diálogo de retorno a Liberty Bay. [Recorrido 8.60](https://tibia-wiki.com/8.60/en/quests/The_Explorer_Society_Quest) | Enlazar el retorno de Calassa y verificar ida, recuperación del diario y entrega a Berenice. |
| The Ice Islands | El arranque rechazó las variantes de Buddel en Helheim y Raider Camp, entre otras. Los nombres registrados por Mateuz incluyen el destino entre paréntesis. [Recorrido 8.60](https://tibia-wiki.com/8.60/en/quests/The_Ice_Islands) | Enlazar los NPC de retorno y probar las rutas requeridas por Hjaern y Lurik. |
| The New Frontier | El arranque rechazó `ChrakNPC` y `zurakarena`. La misión 9 requiere a Chrak para autorizar y acreditar el combate. Mateuz tiene scripts para Chrak y `Zurak (Arena)`. [Recorrido 8.60](https://tibia-wiki.com/8.60/en/quests/The_New_Frontier_Quest) | Enlazar los NPC, verificar el traslado a Chazorai, el permiso, las rondas en pareja y el cierre. |

Se detectaron **53 nombres distintos de NPC** que el servidor no pudo cargar. Los ocho casos de arriba tienen un requisito o una mecánica identificados. Otros nombres pueden corresponder a alias, contenido posterior o spawns ajenos a una quest. El auditor también marcó 27 NPC activos cuyas definiciones hacen referencia a storages posteriores a 8.60. Revisar el diálogo y sus requisitos por rama antes de decidir una exclusión. La variante de NPC existente en Mateuz debe conservar sus reglas clásicas.

## Siete fichas para terminar de comprobar

| Quest | Siguiente comprobación |
| --- | --- |
| Citizen Outfits on Rook | Norma ya tiene el canje del sombrero y Amber el de la mochila con espera de dos horas. Probar materiales, ambos canjes y persistencia en Astra. [Guía 8.60](https://tibia-wiki.com/8.60/en/quests/Citizen_Outfits_Quest_on_Rook) |
| Druid Outfits on Rook | Tom ya tiene el canje de 50 Bear Paws y 50 Wolf Paws. Probar la conversación, el consumo y el complemento. [Guía 8.60](https://tibia-wiki.com/8.60/en/quests/Druid_Outfits_Quest_on_Rook) |
| The Desert Dungeon | La palanca está registrada en Mateuz. Probar con cuatro vocaciones, ofrendas válidas y faltantes, cobro y salida. [Ficha](../quest-research/desert-y-persistencia.md) |
| Triangle Tower | Recorrer acceso, palanca, premio y regreso sin traslado de QA. [Ficha](../quest-research/pasajes-clasicos.md) |
| The Outlaw Camp | Los premios y varios tramos tienen prueba. Completar el traslado del barril por la torre y la variante de dos anillos. [QA](https://github.com/Javiieer/Tester-Bot-TFS-1.8/blob/301201a/assets/qa/venore-outlaw-barrel.md) |
| Isle of the Mists | El portal de druids, las esmeraldas y el regreso pasaron. Identificar el contenedor original del libro negro y cotejar la fuente histórica. [QA](https://github.com/Javiieer/Tester-Bot-TFS-1.8/blob/301201a/assets/qa/venore-isle-of-the-mists.md) |
| Iron Helmet | La mochila y el retorno pasaron. El objeto está en el mapa con la carta sellada sin texto. Falta confirmar el contenido histórico antes de restaurarlo. [QA](https://github.com/Javiieer/Tester-Bot-TFS-1.8/blob/301201a/assets/qa/venore-iron-helmet.md) |

**Spike Sword Quest** del índice es el cadáver de la cueva de Fire Devils cerca de Triangle Tower. Sigue entre las 121 por clasificar. **Sword of Fury** es el misterio de la isla de Rookgaard y queda en su ficha de investigación. [Spike Sword Quest de 8.60](https://tibia-wiki.com/8.60/en/quests/Spike_Sword_Quest) · [Plan de Sword of Fury](Quests%20por%20ciudad.md#rookgaard--plan-de-sword-of-fury)

## Verificación técnica y límites

- Servidor del escritorio en `38439d4`, que integra `eaf0671`. El proceso `tfs.exe` de esa carpeta estaba en línea en 7471 y 7472. `rookgaardOnly = true` impide que un personaje salga por el Oráculo durante la beta. Las pruebas del continente corresponden a la instancia aislada. [Cierre publicado de Edron](https://github.com/Javiieer/Global-tfs-1.8-860/commit/eaf06715db11aa5926d7050a73d7077c131a0eff)
- El ejecutable, el OTBM, su TSV de IDs, `items.otb` y los XML de casas y spawns coincidieron por SHA-256 con la instancia aislada. Mapa `deaa6d9`, SHA-256 `66144023701bba9661625ff3d5f84d71a7b46383a9458e52f33dc19088f367d6`. [Revisión del mapa](https://github.com/Javiieer/Global-tfs-1.8-860-map/commit/deaa6d94100314e13950cf528f9cf29372da0b18)
- La DLL de Lua del servidor compiló 2 430 archivos de scripts, NPC y librerías sin errores de sintaxis. Los 34 Lua de `data/scripts/quests/alkurius` están presentes en ambas instalaciones. El único cambio de texto fue una línea vacía final en Ornamented Shield. Los 1 094 Lua de NPC y las 44 librerías comparadas coinciden. QA añade sondas propias y usa otro script de guardado del servidor.
- El auditor leyó todo el OTBM. Encontró 2 382 objetos con AID o UID y cero UID duplicados. Se cotejaron, entre otros, UID 64135 de Student Book, 2208 de Annihilator, 2007 de Behemoth, 2005 y 2212 de Demon Helmet, 9224 de Power Bolts y 19911 de Draconia. Los **82 grupos candidatos** de Alkurius son un cruce de disparadores, separado del conteo de 206 fichas. El auditor detecta registros literales. Las tablas de Lua y los NPC se cotejan con sus scripts y pruebas.
- Tester Bot `301201a`. Su registro final de Edron conserva 41 ejecuciones `PASS` con el hash del mapa actual y 18 intentos fallidos de esa ronda. Se conservan ambos resultados para interpretar cada tramo. Elemental Spheres usó cadáveres preparados en QA y reposición de suministros tras una interrupción. Combat Knife y Pick tienen prueba de entrega o canje con un tramo asistido por teletransporte. El porcentaje mide la mecánica principal documentada. [Registro final de Edron](https://github.com/Javiieer/Tester-Bot-TFS-1.8/blob/301201a/assets/qa/edron-final.evidence.json) · [Alcance de los recorridos](https://github.com/Javiieer/Tester-Bot-TFS-1.8/blob/301201a/assets/qa/edron-final.md)

La comprobación de jugabilidad se basó en las sesiones registradas de Astra. La auditoría en vivo consultó el proceso y su registro de arranque.
