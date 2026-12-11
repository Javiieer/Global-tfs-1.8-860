# To Blind the Enemy / Eroth (8.60)

## Historical scope and source relationship

The snapshot guide lists To Blind the Enemy as Update 8.1, so it is in the 8.60 scope. The Alkuriuis Eroth candidate script contains spell teaching but no quest dialogue; the quest handler is already present in Mateuz at `data/npc/crystalserver/quests/eroth.lua`. This is a Mateuz quest repair based on the historical guide, not a claim that Alkuriuis supplied the quest implementation.

## NPC handoffs reviewed

- Start: Eroth asks whether the player will help; answering `yes` gives the Mirror (Mateuz item 3463) and starts Questline 1. The mirror must fit before the storage advances.
- Finish: after the crystal-ball action and the four required loot storages, Eroth gives one Elven Amulet (3082) and 10 Platinum Coins (3035). Both rewards must fit before Questline 3 is recorded.
- Catalog names verified in `data/items/items.xml`: `3463` Mirror, `3082` Elven Amulet, `3035` Platinum Coin.

The handler now creates rewards with map dropping disabled. If the mirror cannot be delivered, the player remains at the confirmation topic and can retry. If either final reward cannot be delivered, any already-created amulet is removed, the quest storage remains at 2, and the player can retry after making room.

## Validation state

Static adaptation only. No Astra validation was run. Verify full-inventory retry for the mirror and final rewards, the required action storages from the crystal-ball route, reward quantities, and the completed-state dialogue in Astra. The current candidate inventory does not list Eroth as an NPC with a quest branch in Alkuriuis; keep that provenance distinction when reconciling the 384 candidates.

Reference: [To Blind the Enemy, 8.60 snapshot](https://tibia-wiki.com/8.60/en/quests/To_Blind_the_Enemy_Quest); [8.60 quest list confirming Elven Amulet and Platinum Coin](https://tibia-wiki.com/8.60/cs/quests).
