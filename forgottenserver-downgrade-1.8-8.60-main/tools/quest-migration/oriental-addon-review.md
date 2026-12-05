# Oriental Outfit: first addon at Habdel and Ishina

## Adaptation

Mateuz gated both NPCs' `outfit` dialogue on `Storage.Quest.U7_6.ExplorerSociety.TheOrcPowder >= 35`. Alkuriuis has no such gate, and the Oriental Outfit guide describes starting the addon by speaking to Habdel (male characters) or Ishina (female characters), then accepting their Coral Comb request. Removed only this unrelated Explorer Society prerequisite. The male/female gates remain.

The follow-up remains staged: accepting sets `FirstOrientalAddon = 1` and `OrientalDoor = 1`; asking about the comb and confirming removes one Coral Comb (Mateuz item 5945), sets the stage to 2 and grants addon 1 for that character's outfit. Completed characters cannot repeat the handoff. This review did not alter those mechanics.

## Verification status

**Static change complete; Astra pending.** Compare source/target and historical guide confirms the removed gate was not part of this mission. Still verify the sealed Coral Comb room reacts to `OrientalDoor`, the player's sex routes to the correct NPC, exact consumption, granted addon, mission state, failed handoff with no item and repeat prevention. The current source mutates addon state before checking that `addOutfitAddon` actually succeeds; runtime or core API behavior should be checked before changing that reward ordering.

## References

- [Oriental Outfit Quest 8.0 guide](https://tibia-wiki.com/8.0/en/quests/Oriental_Outfits_Quest)
- [Oriental Outfit 8.60 details](https://tibia-wiki.com/8.60/en/Outfits/Oriental)
