# Eclesius — Mission 1: A Hat for the Sane

## Migration review

The Mateuz handler uses storage `45215` (`PlayerStorageKeys.scatterbrainedSorcerer`) through four states: assistant accepted (`0`), Mission 1 accepted (`1`), Dark Hat crafted by Irmana (`2`) and delivered/claimed (`3`). It gives the guide's one-time 100 XP when the assistant offer is accepted. Irmana gates the craft to stage 1, requires one Minotaur Leather (5878) and two Bat Wings (5894), and grants Mateuz item 9127 (Hat for Eclesius / Dark). The item is added before the materials are removed, and a full inventory preserves the materials and stage for retry.

The final handoff consumes the Hat for Eclesius before awarding 1,000 gp and 2,000 XP and setting stage 3. This matches the historical 8.60 quest guide. The Alkuriuis script in the supplied archive instead grants 50 Platinum Coins and 10,000 XP on completion, a custom reward that is not retained. Its source NPC lacks the first-time assistant XP, so the guide was used to restore that classic 100 XP at signup, before Mission 1.

## Status

**Static adaptation; Astra pending.** Verify one-time assistant acceptance XP, stage persistence, crafting with/without exact materials, inventory failure/retry, exact Hat item, final consumption, 1,000 gp and 2,000 XP, and no repeat reward. Mission 1 and Mission 2 are now adapted statically. Five daily tasks and Missions 3-6 remain open and must be separately ported against the 8.60 scope.

## Reference

- [The Scatterbrained Sorcerer Quest, 8.60](https://tibia-wiki.com/8.60/en/quests/The_Scatterbrained_Sorcerer_Quest)
- [Hat for Eclesius (Dark), historical item record](https://tibia.fandom.com/wiki/Hat_for_Eclesius_%28Dark%29)

## Mission 2 research checkpoint — Walking on Clouds

The active server config selects `OTMap-ClientID`. A read-only scan of that map found the lab's large cauldron at `(32288-32289, 32294-32295, 8)` and the nearby blueberry bush at `(32299, 32286, 7)`. Catalog IDs: Sandals 3551, Eclesius' sandals 9131, the cauldron forms present on those four tiles 2008–2011, Skunk corpse forms 4227–4229/6035, blueberry 3588/bush 3699–3700, bread 3600 and white flower 3656.

Mateuz now advances storage `45215` from Mission 1 completion (3), through Mission 2 acceptance (4), marked sandals (5), cauldron (6), skunk (7), fragrance (8), and one-time handoff/reward (9). `data/scripts/actions/quests/eclesius_sandals.lua` limits the cauldron interaction to the four mapped lab tiles; it accepts the map's blueberry bush and the guide-listed blueberry, bread, cookie, rose and white-flower targets (Mateuz IDs 3588, 3600, 3598, 3658, 3656). The ordinary Sandals are only consumed when the personalized pair can be delivered. The final handoff consumes item 9131 before awarding 500 gp and 2,000 XP. No map file was modified.

**Static code/map adaptation; Astra pending.** Confirm each stage transition, corpse decay variants, each fragrance target, capacity rollback on the handoff, exact reward, repeat prevention and persistence in Astra. The five daily tasks and Missions 3-6 remain open. Static review and map parsing do not establish runtime functionality.

Reference: [The Scatterbrained Sorcerer Quest, 8.60, Mission 2](https://tibia-wiki.com/8.60/en/quests/The_Scatterbrained_Sorcerer_Quest).
