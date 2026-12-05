# Captain Haba — The Hunt for the Sea Serpent

## Scope and historical fit

The 8.60 quest index dates this quest to Update 8.20. The NPC's first mission asks for four sequential deliveries of five items each: Fish, Northern Pike, Green Perch, then Rainbow Trout. Each hand-in is requested with `bait`; the first quest segment does not finish the sea hunt itself.

Historical reference: [The Hunt for the Sea Serpent Quest (8.60)](https://tibia-wiki.com/8.60/en/quests/The_Hunt_for_the_Sea_Serpent_Quest).

## Static comparison: Alkuriuis → Mateuz

| Stage | Mateuz item | Required | Successful transition | Insufficient-item response |
|---|---|---:|---|---|
| 1 | Fish, item 3578 | 5 | `FishForASerpent` 1 → 2 | “Bring me 5 fish.” |
| 2 | Northern Pike, item 3580 | 5 | 2 → 3 | “Bring me 5 northern pike.” |
| 3 | Green Perch, item 7159 | 5 | 3 → 4 | “Bring me 5 green perch.” |
| 4 | Rainbow Trout, item 7158 | 5 | 4 → 5 | “Bring me 5 rainbow trout.” |

Item names and IDs were checked against Mateuz `data/items/items.xml`; the Alkuriuis 8.60 source uses the same names and corresponding legacy IDs 2667, 2669, 7159 and 7158. Failed hand-ins do not remove items or advance storage. The Mateuz NPC previously stayed silent on failed removals; it now gives the source-equivalent prompt for the current fish.

The Mateuz hand-in script is `data/npc/crystalserver/travel/captain_haba.lua`. The companion open-sea dialogue is `data/npc/crystalserver/travel/captain_haba_open_sea.lua`; its instruction quiz has separate topics and is already statically corrected so tutorial answers do not enter the live navigation branch.

## Still incomplete / evidence limits

- The sea-hunt actions (bait/crane, lookout/telescope, direction selection, discovery and cave access) are not proven complete by the two NPC scripts alone. The searched Mateuz script tree contains no corresponding map-action handlers that set the required direction/discovery progression.
- The NPC handlers use `QuestLine` states 1 and 2 for different open-sea/cave greetings. The current ship-travel branch only initializes `QuestLine` to 1; no matching setter for state 2 was located in the searched script tree.
- Mateuz's hunt teleport target `(31942, 31047, 6)` differs from the Alkuriuis NPC source `(31947, 31045, 6)`. The correct landing tile and route must be checked against the active OTBM and in Astra before changing it.
- No Astra interaction, map validation, or runtime test was performed for this review. This is a static NPC hand-in adaptation only, not a completed quest.

## Status

**Partial — NPC bait hand-ins statically reconciled; full quest and Astra validation pending.**
