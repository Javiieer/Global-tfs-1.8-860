# Isle of Evil / Rapanaio and Scutty (8.50; cutoff 8.60)

## Status

**Partial static adaptation; not runtime verified.** Mateuz has Rapanaio NPC handoffs for missions 1–5, Scutty's worm minigame, the eight-confirmation departure to the Isle and the existing return-service NPC binding, plus King Tibianus's final card exchange. Nail-bait fishing, Mortimer/map recovery, island arrival/reward progression, boss corpses, and full return quest integration remain incomplete. Do not label the quest complete.

## Historical scope and required behavior

The 8.60 snapshot identifies the quest as Update 8.50, level 35, with eight quest-log missions. Scutty's mechanic requires using the Worm Punisher on the red crucible to transform it into a Heated Worm Punisher for ten seconds, then using the hot tool on six Carrion Worms. Hitting an ordinary/drilling worm requires a 500 gp penalty and restarting the task. Mission 6 is an eight-confirmation dialogue on the underwater boat; Mission 7 covers the Isle route, six bosses, ordered corpse rewards, the Fan Club Membership Card handoff to Rapanaio, and the final King Tibianus reward (6,666 experience, Fan Doll, King Tibianus Fan achievement).

Reference: [The Isle of Evil Quest 8.60](https://tibia-wiki.com/8.60/en/quests/The_Isle_of_Evil_Quest), especially lines 31, 249–294, and 353–448 in the captured page.

## Mateuz static review

- `data/npc/crystalserver/quests/rapanaio.lua` implements level-35 signup, item handoffs for the Mechanical Fish, ten rum vials, fruit juice, Machine Crate, and Nautical Map. It stops at stage 7; no eight-yes departure sequence or completed island stages are implemented there.
- `data/npc/crystalserver/services/scutty.lua` gates the request behind Rapanaio stage 5, awards Worm Punisher and Machine Crate, checks free capacity before the crate, and now collects the 500 gp restart fee after a wrong hit. New action scripts heat the tool on the mapped red crucible, count six Carrion Worms, reset the task on a drilling-worm hit, and grant `Worm Whacker`.
- `data/npc/crystalserver/travel/rapanaio_boat.lua` now binds the exact map spawn key `Rapanaioboat` while keeping the displayed name Rapanaio. At quest stage 7 it implements the eight consecutive `yes` confirmations; a successful final teleport to the existing service destination `(32668,31457,6)` advances the questline to stage 8.
- `data/npc/crystalserver/services/rapanaio_isle_of_evil.lua` now binds the exact map spawn key `Rapanaioisleofevil`, keeps the displayed name Rapanaio, and retains its Kazordoon return travel to `(32699,31993,14)`. The route is not proof that the tile is walkable or reachable in runtime.
- `data/npc/crystalserver/quests/king_tibianus.lua` exchanges the Fan Club Membership Card (9391) for the doll (9389), 6,666 experience and achievement once, with capacity checked before consuming the card.
- No static adaptation in this review copies the Alkuriuis hardcoded storage shortcut or its incomplete worm action.

## Configured QA map evidence

Map: `C:\ASTRA Global 860\forgottenserver-downgrade-1.8-8.60-main\data\world\OTMap-ClientID.otbm`  
SHA-256: `FF8A454A8228800C69440ECA08805149844ACC306CE7AA219D5AA13BC36DAD89`  
Spawn file: matching server `data/world/OTMap-spawn.xml`.

Read-only scan of the configured OTBM found the Mateuz crucible and six wormhole positions:

| Item | Position | Catalog meaning |
| ---: | --- | --- |
| 9244 | (32569, 31931, 12) | Crucible; timed transform to 9242 |
| 9243 | (32580, 31925, 12) | Crucible; timed transform to 9242 |
| 9242 | (32581, 31941, 12) | Crucible; timed transform to 9243 |

The same OTBM scan found six temporary worm-hole tiles in the kennel, currently in their stone-pile state: `9194` at `(32574,31929,12)`, `(32577,31931,12)`, `(32579,31933,12)`, `(32585,31931,12)`, `(32578,31936,12)` and `9195` at `(32576,31935,12)`. Item definitions confirm their decay cycles to the drilling/carrion worm-hole items `9196`/`9197`. The action handler is limited to these six positions so unrelated worms elsewhere cannot advance the quest.

Spawn XML places Scutty at `(32575, 31912, 12)` (relative to spawn center `(32575, 31913, 12)`). The spawn file contains no `Carrion Worm`, `Drillworm`, or `Drilling Worm` creature entries in the kennel. The six OTBM worm-hole tiles above form a plausible source for the temporary worm objects through the item decay cycles defined in `items.xml`; Astra must confirm that these cycles run and that the hole objects can be targeted as expected. This is not evidence of a missing room or blocked route.

The Mortimer spawn group is centered at `(32500,31627,6)` and its entry declares offset `(1,0,7)`. In the currently used `Spawns::loadFromXml` path, TFS adds the NPC's x/y offsets but uses the group z, ignoring the child z attribute; there is no companion `OTMap-npc.xml` file. The effective position under this loader is therefore `(32501,31627,6)`, while the map spawn entry declares z=7. Confirm the NPC floor against the running world before testing reachability. The spawn XML also lists `Rapanaioisleofevil` at `(32667,31454,6)`, Rapanaio at `(32683,31987,14)`, and Rapanaioboat at `(32700,31992,14)`. The two variant scripts now register those exact names as their type keys and set the visible NPC name to Rapanaio. Runtime spawn, accessibility, teleport tile and complete submerged route remain unverified.

A read-only OTBM scan of the configured QA map found the Nautical Map reward container at `(32576,31572,10)`: item `2473` (Box), UID `11933`, with nested item `9308` (Nautical Map). This is static map evidence from OTBM SHA-256 `FF8A454A8228800C69440ECA08805149844ACC306CE7AA219D5AA13BC36DAD89`; it does not prove the live action registration, successful claim, one-time behavior, capacity handling, or NPC handoff in Astra. The two nearby untagged item `2472` nodes at `(32489,31621,7)` and `(32490,31621,7)` are separate and remain unidentified.

The Mateuz chest table now binds UID `11933` to the confirmed Box and transfers the existing nested item `9308` to the player, using the one-time claim storage `PlayerStorageKeys.isleOfEvilNauticalMapChest` (`100169`). It verifies the nested item ID/count, uses `player:addItemEx` without dropping to the map, and saves the claim only on successful delivery, so the OTBM reward is not duplicated by a separately created item. `quest_reward_common.lua` also creates a reward container only when one is configured, which supports direct item rewards. Static code adaptation only; claim-once, full-capacity retry, and Rapanaio turn-in behavior remain unverified in Astra.

The item scanner was run in read-only mode against that OTBM and returned the crucibles above. It did not edit the map. No Astra session, server build, chest-content traversal, or player route was performed for this review.

## Remaining work before completion

1. Verify both NPC variant bindings, the level-gated entrance and boat route in the same QA instance. Verify all eight confirmations, cancellation/retry, stage 7→8 and the landing/return tiles.
2. Confirm kennel bounds from the map and compare its actual monster roster with the active spawn XML; do not invent spawn coordinates.
3. Static code now ports the ten-second heat, six Carrion Worm counter, wrong-worm 500 gp/restart penalty and `Worm Whacker` award with separate storages. Verify each branch and the item decay timing in Astra.
4. Verify Mortimer's map chest and exact map selector/contents; the eight-confirmation dialogue is now implemented but still requires Astra validation.
5. Reconcile all six boss corpses, their unique 8.60 items and ordering; finish Rapanaio's card stage and preserve King Tibianus's capacity-safe one-time reward.
6. Validate dialogue, item consumption, storages, repeat/failure paths and the full route in Astra before marking any mission complete.

## Result

This document records static code review and read-only map/spawn evidence only. The Scutty worm minigame, boat confirmation flow and variant name bindings are implemented statically; none is runtime verified. Isle of Evil remains incomplete pending fishing, Mortimer/map recovery, boss rewards/progression, return verification and full Astra validation.

### Mechanical fishing: confirmed mechanics; current QA-map fishing target not found

The 8.60 quest guide confirms that Mission 1 uses the Mechanical Fishing Rod with Nails in Yalahar's sewers; unsuccessful attempts may consume Nails, and the electric-eel mishap deals 35 energy damage and changes the player to a Skeleton outfit briefly. The live fishing action in this Mateuz checkout registers only ordinary rod 3483, uses Worms, and returns ordinary fish; it has no handler for Mechanical Fishing Rod 9306. The extracted Alkuriuis `other/tools/fish2.lua` is not a safe canonical replacement: it applies mechanical-fish output to a broad list of water IDs, consumes Nails only after its normal catch roll, and omits the documented eel effect.

I scanned the configured QA OTBM read-only (SHA-256 above) for the water item IDs accepted by `data/scripts/actions/tools/fishing.lua` (4597–4614, 622, 629–634, 7236, 9582) in the Yalahar bounds around the documented sewer entrances (x=32720..33030, y=31100..31480, underground z=8..14). Result: zero candidate water tiles in that area; the observed matching shallow-water objects there were on surface floor z=7. Near the cited depot sewer entrance/floor route, the OTBM scan sees only five non-water item nodes and no fishable water. This is evidence about the current QA map snapshot, not proof that every sewer in every map is absent.

I have not registered a rod action that would let players catch Mechanical Fish in arbitrary water, nor added/guessed map tiles. The fishing step stays open until Nexa review finds the actual sewer water tiles or the map is corrected from verified 8.60 geometry; then bind the mechanic to those confirmed tiles and validate nail consumption, catch, shock, and repeat attempts in Astra. References: [The Isle of Evil Quest 8.60](https://tibia-wiki.com/8.60/en/quests/The_Isle_of_Evil_Quest), [TibiaGG guide](https://tibia.gg/en/wiki/the-isle-of-evil).
