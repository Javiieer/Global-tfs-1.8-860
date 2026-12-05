# Eclesius — Mission 1: A Hat for the Sane

## Migration review

The Mateuz handler uses storage `45215` (`PlayerStorageKeys.scatterbrainedSorcerer`) through four states: assistant accepted (`0`), Mission 1 accepted (`1`), Dark Hat crafted by Irmana (`2`) and delivered/claimed (`3`). It gives the guide's one-time 100 XP when the assistant offer is accepted. Irmana gates the craft to stage 1, requires one Minotaur Leather (5878) and two Bat Wings (5894), and grants Mateuz item 9127 (Hat for Eclesius / Dark). The item is added before the materials are removed, and a full inventory preserves the materials and stage for retry.

The final handoff consumes the Hat for Eclesius before awarding 1,000 gp and 2,000 XP and setting stage 3. This matches the historical 8.60 quest guide. The Alkuriuis script in the supplied archive instead grants 50 Platinum Coins and 10,000 XP on completion, a custom reward that is not retained. Its source NPC lacks the first-time assistant XP, so the guide was used to restore that classic 100 XP at signup, before Mission 1.

## Status

**Static adaptation; Astra pending.** Verify one-time assistant acceptance XP, stage persistence, crafting with/without exact materials, inventory failure/retry, exact Hat item, final consumption, 1,000 gp and 2,000 XP, and no repeat reward. This covers only Mission 1. Five daily tasks and Missions 2-6 are still open and must be separately ported against the 8.60 scope.

## Reference

- [The Scatterbrained Sorcerer Quest, 8.60](https://tibia-wiki.com/8.60/en/quests/The_Scatterbrained_Sorcerer_Quest)
- [Hat for Eclesius (Dark), historical item record](https://tibia.fandom.com/wiki/Hat_for_Eclesius_%28Dark%29)
