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

## Full 8.60 NPC-chain inventory — migration still open

The guide labels this as five daily tasks plus six missions. The source archive contains only `forgottenserver86/data/npc/scripts/Eclesius.lua`; that file only handles the Dark Hat handoff and does not implement the other missions or daily tasks. Treat it as a dialogue clue, not a complete source implementation. The target Mateuz NPC currently contains the assistant signup and M1/M2 handoffs; the action file covers M2 item transformations. This is a static inventory, not a claim that the chain is complete or runtime-tested.

| 8.60 flow | Relevant NPCs / mechanics | Historical outcome | Migration status |
|---|---|---|---|
| Five repeatable daily tasks | Eclesius; sweep, crystal-ball polish, fish, attic bats (protect the white cat), prevent apocalypse/demon cage | Task-specific dialogue and rewards; daily availability | Not ported/reconciled. Inspect task tiles/items and exact cooldown/rewards before implementation. |
| Mission 1 — A Hat for the Sane | Eclesius → Irmana → Eclesius; Dark Hat | 1,000 gp + 2,000 XP at handoff; assistant signup separately gives 100 XP | Static NPC/action adaptation present; Astra pending. |
| Mission 2 — Walking on Clouds | Eclesius; Sandals → named sandals → cauldron → fresh Skunk corpse → fragrance | 500 gp + 2,000 XP | Static NPC/action/map adaptation present; Astra pending. |
| Mission 3 — Love Potion / Dwelves | Eclesius → Amarie/Grodrik → questionnaire → two love potions → three-lever encounter | 750 gp + 2,500 XP | Partial static adaptation: recruitment, item handoffs, eight-question survey with three documented randomized shared answers, common-answer turn-in, two retry-safe potion deliveries and post-potion `both` report/Matchmaker award are implemented. Remaining answer variants, potion-use validation, parchment/map selectors, encounter and final reward remain open. |
| Mission 4 — Books of Many Colours | Eclesius; six book-colour answers and six optional hints | 1,000 XP; a failed solution can be retried immediately | Static NPC quiz now stores per-player question progress, offers randomized hints, preserves the current question after an incorrect colour, and grants 1,000 XP once after `yes`. Physical book positions/colours and the client route are not checked; Astra pending. |
| Mission 5 — A Drink to Remember | Eclesius → Frodo → Xodet → Eclesius; recover Xodet's First Wand and receive the Formula for a Memory Potion | 500 gp + 1,000 XP | Static NPC handoffs and inventory-safe wand/formula exchange adapted; map chest selector and Astra remain pending. |
| Mission 6 — The Unhappy Frog | Eclesius → Queen Eloise → Bunny Bonecrusher → frog/counterspell/release plan → Eclesius; later frog at Alatar Lake | 750 gp + 2,000 XP for final reported completion | Not ported; source archive has no implementation. Requires costume, item checks, frog dialogue/actions, and map-route reconciliation. |

Do not activate or claim missing flows based on this inventory alone. The guide confirms scope and historical behavior; it does not establish that the installed Mateuz map has every corresponding NPC, object, lever, creature or route. Keep all runtime states “unverified” until Astra records normal-player evidence.

### Mission 5 static adaptation checkpoint (2026-12-11)

The 8.60 guide defines this sequence: accept Eclesius's request; ask Frodo `eclesius` → `last night` → `talked`; ask Xodet `eclesius` → `potion` → `formula` → `eclesius` → `chit chat` → `magician` → `eclesius`; report Xodet to Eclesius and accept the wand search; present Xodet's First Wand; return with the Formula for a Memory Potion. The final reward is 500 gp and 1,000 XP. Added sequential, per-player dialogue trail storages 45222 and 45223, stage gates 17–20 in the existing Eclesius questline storage 45215, the Frodo trail, and Xodet's wand-for-formula exchange using Mateuz IDs 9187 and 9188. The formula is delivered with `addItemEx(..., false)` before the wand is consumed; capacity failure preserves the wand for retry. Eclesius consumes the formula only after the player confirms the handoff, then grants the reward once and advances to stage 20.

The data-pack spawn XML places Thais Frodo at `(32355,32209,7)` and Xodet at `(32399,32222,7)` after applying local offsets. A read-only OTBM scan flagged a chest-like node near Xodet's basement route, but it has not been visually identified or connected to the historical wand. No chest selector/action was added, and no map file was changed. Thus the NPC dialogue and item handoffs are a **static adaptation only**; the wand chest, sewer route, quest log, item names/appearance in Astra, persistence, capacity retry and one-time reward still require runtime verification.

Reference: [The Scatterbrained Sorcerer Quest, snapshot 8.60, Mission 5](https://tibia-wiki.com/8.60/en/quests/The_Scatterbrained_Sorcerer_Quest) (steps 1–6).

### Mission 3 map/NPC reconciliation checkpoint (2026-12-05)

The active server configuration selects `OTMap-ClientID`. Its adjacent `OTMap-spawn.xml` contains the quest NPCs at Eclesius `(32291,32292,7)`, Amarie `(32693,31658,12)`, and Grodrik `(32636,31881,18)` after applying each spawn's local offset to its center. This confirms that the three dialog endpoints exist in the configured spawn set; it does not establish that their mission dialogue is implemented or that the encounter can be reached.

The live workspace contains multiple map copies, so evidence must name the exact file. As of 2026-12-11, the server `config.lua` selects `OTMap-ClientID`; that server copy `C:\ASTRA Global 860\forgottenserver-downgrade-1.8-8.60-main\data\world\OTMap-ClientID.otbm` is 98,183,271 bytes with SHA-256 `ff8a454a8228800c69440eca08805149844acc306ce7aa219d5aa13bc36dad89`. This matches the source hash in the committed map-audit cache. The pre-edit backup map is a distinct 98,077,262-byte file with SHA-256 `E28ACA8065B44D8910C9FB20790D2EF5B54590C1AB2CD1985A576967A3DBFC4A`; the classic-copy map is 98,166,950 bytes with SHA-256 `771B763C9DA67EF26B9D819457A02EF858542EF7436CE15EC06636206A3C17C3`. Do not transfer selector findings between these copies without hash reconciliation.

A read-only OTBM scan of the configured server copy found the upstairs library candidate drawer at `(32284,32291,6)`, item ID `2433`, AID `0`, UID `0`. Its serialized item node contains only the drawer ID and no embedded parchment child. A second drawer at `(32286,32289,8)` is on another floor. This does not prove what NexaMap renders or how TFS treats the drawer at runtime; it does establish that no quest selector is encoded on the candidate drawer in this OTBM. Do not register a global drawer action or edit a map copy until the correct drawer and desired selector are confirmed in NexaMap. The questionnaire parchment, three levers, portal, summoned creatures and return route remain unverified in this map.

Reference for all rows: [The Scatterbrained Sorcerer Quest, Tibia-Wiki 8.60](https://tibia-wiki.com/8.60/en/quests/The_Scatterbrained_Sorcerer_Quest), especially the task, Mission 3–6, reward and retry sections.

### Mission 3 checkpoint — Eclesius and Amarie (static, 2026-12-11)

The 8.60 guide places Mission 3 after Walking on Clouds, requires recruiting an elf and a dwarf of opposite gender, and specifies Amarie's conversation order: `study` → `yes` → `milkbugs` → `care` → `dream` → `book` → `poetry` → `yes` → `yes` → `love` → `dating` → `yes`. The final response grants Amarie's Favourite Book. The supplied Alkuriuis `Amarie.lua` is ambient dialogue only, so this behavior was implemented from the historical guide rather than copied from that stub.

Mateuz now offers Mission 3 when the existing Scatterbrained Sorcerer stage is 9 and sets it to 10 on acceptance. Amarie's ordered conversation uses storage `45216` (`PlayerStorageKeys.scatterbrainedSorcererAmarie`) and grants Mateuz item `9143` (Amarie's favourite book). Grodrik's ordered conversation uses storage `45217` and requires seven mugs containing `FLUID_BEER`; the item `2880` is Mateuz's mug container. The seventh beer is consumed only when the player reaches the matching dialogue step. His final handoff grants Mateuz item `9142` (Grodrik's favourite axe). Both NPC rewards are inserted before their terminal storage is recorded; lack of capacity leaves the last confirmation retryable. Eclesius accepts and consumes both personal items only after both NPC sub-states are complete, then leaves the main quest at state 11 for questionnaire follow-up. No final Mission 3 reward is granted in this partial implementation.

**Status: partial static adaptation; no Astra validation.** The randomized questionnaire/common-answer state, potion delivery, three-lever encounter, completion reward and full repeat behavior remain unimplemented or unverified. The current OTBM/spawn entries establish only spawn declarations, not the corresponding lever tiles or traversal route. Do not mark Mission 3 complete.

### Mission 3 follow-up — questionnaire gate and opinion branch

The current 8.60 guide shows that both answers to Eclesius's “could they get along?” prompt proceed to the questionnaire. Mateuz previously advanced only on `no`; `yes` left the player at stage 10 and did not consume the two registered personal items. The dialogue now accepts either answer, checks both participant stages and both exact item IDs, then consumes the book and axe and advances to the questionnaire stage. If an item is missing, progress is left retryable.

The guide also states that Amarie's and Grodrik's questionnaire answers, and the matching answer, vary by player. Its displayed chocolate/yellow answers are examples, not a complete answer table. Do not hardcode one shared answer or treat a single example as the full 8.60 mechanic. The NPC handlers previously remained gated on main stage 10 after Eclesius moved to stage 11; the implementation below corrects that gate and records all eight answers per player.

**Status at this checkpoint:** the earlier turn corrected Eclesius's yes/no transition only. See the follow-up below for the later partial survey and potion adaptation. Parchment selector, lever scene, final reward, complete answer pool and Astra remain open. No item/map IDs or destinations were guessed.

### Mission 3 follow-up — questionnaire and potion handoffs (static)

Added three per-player storages for the selected common answer and Amarie/Grodrik question masks. Each NPC accepts the eight prompts in any order, records each prompt once, and reports completion only after all eight bits are set. A random common answer is selected once per character from three pairs corroborated in historical transcripts: `blue eyes`, `chocolate`, or `yellow`. The NPC responses are adjusted for the selected pair; the other answers follow the documented canonical transcript. Eclesius checks both completed masks and their participant stages before accepting the matching phrase. Invalid guesses keep Mission 3 at the questionnaire stage.

After a correct answer, Eclesius can issue two Mateuz Love Potions (item 9173). Both are inserted before stage 13 is saved; if either cannot fit, any newly inserted dose is removed and the player can retry. Amarie only consumes one when offered as milkbug milk, and Grodrik only consumes one when offered as beer. Their individual stage markers prevent repeat use on either NPC. This currently stops after both NPC reactions; the return report, travel/three-lever encounter and 750 gp / 2,500 XP completion reward are not yet implemented.

The three modeled common answers are a supported subset, not the full random pool. Historical pages also report other shared answers, so the selector must be expanded from verified transcripts before claiming full 8.60 variant parity. This is static code/reference work only: no Astra run, build, map edit, parchment selector or lever/portal binding was performed. References: [TibiaWiki 8.60 quest guide](https://tibia-wiki.com/8.60/en/quests/The_Scatterbrained_Sorcerer_Quest) and [TibiaWiki transcript variants](https://www.tibiawiki.com.br/The_Scatterbrained_Sorcerer_Quest).

### Mission 4 — Books of Many Colours (static NPC adaptation)

Added the six question titles and 8.60 answer sequence (`light blue`, `light green`, `brown`, `red`, `dark blue`, `dark green`) using per-player storage `45221`. Eclesius offers a randomly selected clue while the quiz is active. A wrong answer leaves the player on the same question, so it can be retried immediately; after the sixth answer, `yes` grants 1,000 experience once and stores mission stage 16. Corrected the first clue to the 8.60 guide's “counter spells” wording rather than the ambiguous “counting spells” translation in another transcript.

**Status:** static NPC code/reference adaptation only. No map selectors or tile positions were changed. The configured OTBM's visible library books, dialogue load, hint/question flow, persistence after relog, retry, reward and one-time completion still need inspection and Astra validation. Mission 5, Mission 6 and the five daily tasks remain unported.

Reference: [The Scatterbrained Sorcerer Quest — 8.60](https://tibia-wiki.com/8.60/en/quests/The_Scatterbrained_Sorcerer_Quest), which lists the six colours, clue set, immediate retry and 1,000 XP reward.

### Mission 3 map-selector audit — bounded active QA map scan

Verified the active QA server config at `C:\ASTRA Global 860\forgottenserver-downgrade-1.8-8.60-main\config.lua` selects `OTMap-ClientID`; its OTBM SHA-256 is `FF8A454A8228800C69440ECA08805149844ACC306CE7AA219D5AA13BC36DAD89`. A read-only `tester_bot.otbm.map_tags` scan of bounds `x=32278..32308, y=32275..32310, z=7..12` visited 3,605 item nodes. It found no ordinary lever IDs `2772/2773` and no portal node with a source or destination in those bounds. The only tagged item there was `6258` at `(32288,32292,7)`, AID `1000`, UID `0`.

This is bounded map evidence only. It does not prove that the encounter is absent elsewhere, nor identify the intended lever/portal tiles. The configured QA OTBM was not edited. The library drawer evidence remains `(32284,32291,6)`, item `2433`, without AID/UID or embedded parchment. Keep the void encounter, NPC report, Matchmaker award timing, exit and 750 gp / 2,500 XP final completion open until the relevant scene tiles are located and checked. The 8.60 source gives the encounter order (left lever, right lever, middle lever) and the final reward; no Astra/build validation has been performed.

Map evidence source: `C:\ASTRA Global 860\forgottenserver-downgrade-1.8-8.60-main\data\world\OTMap-ClientID.otbm` (not tracked in this migration checkout). Historical reference: [The Scatterbrained Sorcerer Quest, 8.60](https://tibia-wiki.com/8.60/en/quests/The_Scatterbrained_Sorcerer_Quest).
