# Oriental Outfit: first addon at Habdel and Ishina

## Adaptation

Mateuz gated both NPCs' `outfit` dialogue on `Storage.Quest.U7_6.ExplorerSociety.TheOrcPowder >= 35`. Alkuriuis has no such gate, and the Oriental Outfit guide describes starting the addon by speaking to Habdel (male characters) or Ishina (female characters), then accepting their Coral Comb request. Removed only this unrelated Explorer Society prerequisite. The male/female gates remain.

The follow-up remains staged: accepting sets `FirstOrientalAddon = 1` and `OrientalDoor = 1`; asking about the comb and confirming removes one Coral Comb (Mateuz item 5945), sets the stage to 2 and grants addon 1 for that character's outfit. Completed characters cannot repeat the handoff. The scimitar/jewelled belt in the dialogue is the outfit addon, not an extra inventory item; the 8.60 guide lists addon 1 as the reward. The source and Mateuz handlers both implement the male Habdel and female Ishina variants separately.

## Verification status

**Static NPC flow reconciled; Astra pending.** Compare source/target and historical guide confirms the removed gate was not part of this mission. `src/luaplayer.cpp` shows `Player:addOutfitAddon` calls `player->addOutfit(...)` and returns true for a live player, so the prior concern that the stage might advance after a failed addon grant is not supported by this core API; no ordering change is justified. Still verify the sealed Coral Comb room reacts to `OrientalDoor`, the player's sex routes to the correct NPC, exact consumption, granted addon, mission state, failed handoff with no item and repeat prevention.

## Puerta de Calassa: hallazgo de mapa sin confirmar

Mateuz' generic quest-door handler grants access when the door's action ID is a player storage with a non-`-1` value. However, the cached QA map record includes item `1648` with AID `1050` at `(32084, 32776, 11)`, four tiles northwest of the Coral Comb chest record `(32088, 32780, 11)` / UID `27079`. Item `1648` belongs to `LevelDoorTable`; AID `1050` therefore means level 50 in `doors.lua`, not the `OrientalDoor` storage gate.

This is a **map lead, not a confirmed quest bug**: proximity alone does not prove that item `1648` is the sealed door described south of the room. The binary OTBM is absent from this server checkout; the available `cache-mapa.json` is metadata for map SHA-256 `ff8a454a8228800c69440eca08805149844acc306ce7aa219d5aa13bc36dad89`. Inspect the matching map in Nexa/RME at those coordinates and identify the actual south-side door before changing its item/AID. If it is the quest entrance, replace its level-door access with the OrientalDoor storage AID and then validate with a pre-mission and active-mission character.

Source evidence: `data/scripts/actions/others/doors.lua` dispatches item 1648 through `LevelDoorTable` and requires level `AID - actionIds.levelDoor`; `QuestDoorTable` uses a player storage in the AID. The [8.60 guide](https://tibia-wiki.com/8.60/en/quests/Oriental_Outfits_Quest) says the Coral Comb room door should admit players who accepted the mission (or already have the addon). The QA cache cannot establish room geometry, so no map edit was made.

## References

- [Oriental Outfit Quest 8.0 guide](https://tibia-wiki.com/8.0/en/quests/Oriental_Outfits_Quest)
- [Oriental Outfit 8.60 details](https://tibia-wiki.com/8.60/en/Outfits/Oriental)
