# Sea of Light — NPC missions and Quest Log Mateuz

## Adaptation

Sea of Light is an 8.54 quest and is in the 8.60 scope. Mateuz already contains the NPC dialogue in `data/npc/crystalserver/quests/spectulus.lua` and `data/npc/crystalserver/shops/buy/shoddy_beggar.lua`, plus the required mine, well, device and Collector actions in `data/scripts/quests/alkurius/edron_sea_of_light.lua`. The missing migration artifact was its Quest Log entry: before this change, `data/XML/quests.xml` had no Sea of Light quest.

Added the three mission rows used by the 8.54 guide:

| Quest Log mission | Mateuz storage | Progress range |
| --- | ---: | ---: |
| Mission 1: The Plans | 1027626553 | 1–4 |
| Mission 2: The Collector | 1027626554 | 1–3 |
| Mission 3: The Mirror Crystal | 1027626555 | 1–4 |

The quest starts at storage `1406570350`, value 1. Those values are computed from `Storage.Quest.U8_54.SeaOfLight.*` using Mateuz `CrystalCompat` hashing. They intentionally differ from the legacy raw storage IDs in the Alkurius quest XML. The NPC code advances the mission storages through these exact ranges and finishes Questline at stage 10.

## Expected NPC flow

1. Spectulus accepts the player and starts Mission 1. The Shoddy Beggar takes two 1-gp payments through the original dialogue and gives the plans; Spectulus consumes the plans and starts a real 30-minute study timer.
2. Spectulus assigns the Lost Mines crystal task. Mining creates the Rare Crystal; reporting it advances Mission 2 and opens the Vega leg.
3. Spectulus gives the carrying device. Offering the Rare Crystal at the pedestal grants access to the Collector; the device stores the Mirror Crystal and is returned to Spectulus. The final dialogue removes the filled device, grants 10 Small Diamonds, 1 Yellow Gem and 1,000 XP, and completes Mission 3.

## Evidence and limits

- **Historical scope:** [Tibia-Wiki 8.60 — Sea of Light Quest](https://tibia-wiki.com/8.60/en/quests/Sea_of_Light_Quest), introduced in 8.54, three missions and nine substeps.
- **Existing runtime record:** [Edron QA report](edron.md#las-cinco-quests-pendientes) records Astra completion of the timed study, mining and return, Vega access, Collector, filled device, portal return and final rewards; MariaDB recorded stage 10, 10 Small Diamonds and 1 Yellow Gem.
- **This change:** Quest Log XML added; XML structure and storage hash mapping are statically verified. Astra was not rerun during this Quest Log change. Recheck the visible three mission rows and their state transitions with a test character before marking this batch fully closed.
- **Out of scope:** post-8.60 NPC content and unrelated CrystalServer systems are not copied into this quest.
