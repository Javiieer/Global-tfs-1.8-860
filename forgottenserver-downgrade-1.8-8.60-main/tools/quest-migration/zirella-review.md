# Zirella — Collecting Wood / The Beginning (8.20–8.60)

## Mecánica cotejada

La guía histórica indica que el carro ya tiene otra rama; el jugador usa una Dead Tree para obtener una y la coloca en el carro. El requisito son **dos ramas en total**, no dos entregas del jugador. El diálogo lo resume: “Two branches should be enough”. Referencias: [TibiaGG, The Beginning](https://tibia.gg/en/wiki/the-beginning) (implementada en Update 8.20, con transcripción) y [TibiaWiki Brasil, The Beginning Quest](https://www.tibiawiki.com.br/index.php?stableid=178327&title=The_Beginning_Quest).

La acción Mateuz utiliza IDs 7751 (carro), 7752 (rama) y 7753 (árbol seco), cotejados por nombre en `data/items/items.xml`. Son IDs del catálogo Mateuz, no IDs legacy de Alkuriuis. En la etapa de recolección comprueba que la rama procede del jugador y se usa sobre el carro; la consume y avanza greeting/journal 6→7. El NPC permite reportar y reclamar 50 EXP una vez, y señala el cofre de la pala. No se alteró el mapa.

## Evidencia Astra

El recorrido documentado de The Beginning terminó PASS en Astra con personaje nuevo, nivel 1, vocación 0, inventario vacío, TFS 1.8/protocolo 860 y tasas x1. Para Zirella registró rama del árbol `(32067,32281,7)` al carro `(32060,32270,7)`, regreso a la NPC, 50 EXP y continuidad al cofre de la pala.

- Ejecución: `f100de677c134bf1a965df8092e58cc1`
- Mapa ClientID SHA256: `b60ae639ec11a4339d12a1fbada6febf118b7b00a3ee9f4932b0e48334b1c91a`
- TSV SHA256: `6d0f1f0f304769226c1469f01fc1422761d72baf53944e26c8e43b70f46bdbe8`
- Código probado: commit `ce38981` (`Close the Rookgaard tutorial after full Astra verification`); la acción de leña no ha cambiado después.

**Estado: cotejo estático + recorrido Astra PASS.** El texto NPC se afinó después para explicitar que el carro ya tiene la otra rama; esa frase nueva aún no tiene revisión visual en cliente.
