# Wyda — Blood Herb and What a Foolish Quest

## Blood Herb exchange

The target map action `data/scripts/quests/alkurius/green_claw_swamp.lua` handles UID `50032`, item `3634` at `(32769, 31968, 7)` and grants Blood Herb `3734`; it marks `questKV("blood-herb").claimed` only after the item is successfully added. The QA map cache records the same UID/item/position under OTBM metadata hash `ff8a454a8228800c69440eca08805149844acc306ce7aa219d5aa13bc36dad89`.

Wyda then checks the claim, asks for confirmation, adds Witchesbroom `3211` before removing one Blood Herb `3734`, and marks the exchange as completed. This matches the classic optional exchange and prevents repeat reward. Alkuriuis used source items 2798 (Blood Herb) and 2324 (Broom) and later added a random Torn Teddy `13774` branch. The Torn Teddy / Bored Mini World Change feature is post-8.60 (Update 9.40), so it is absent from the target's classic exchange.

## What a Foolish Quest cookie handoff

The Wyda cookie branch requires mission 10 (`Questline == 31`), limits delivery to once, consumes one Exploding Cookie, and applies the expected fire damage. The target catalog identifies item `130` as Exploding Cookie. The 8.60 wiki lists Wyda among the cookie recipients and marks the `Allow Cookies?` achievement as added in 8.60.

## Server item IDs versus map-conversion IDs

There is no confirmed NPC reward-ID discrepancy. Alkuriuis names source item `8111` **Exploding Cookie**; Mateuz names server item `130` **exploding cookie**, which is what the NPC handler consumes. The `8111 -> 3598` entry in `OTMap.otbm.item-ids.tsv` is applied only while loading OTBM map nodes (`resolveMapItemId` in `src/iomap.cpp`); it converts a legacy map item ID to a Mateuz map item ID. It does not translate NPC script item references. Mateuz item `3598` is the ordinary cookie, so the TSV row must not be used to infer the NPC hand-in ID or changed as part of this dialogue migration.

## Status

**Static script/action review complete for these two Wyda segments; runtime still pending.** Verify the tree action and position on the matching OTBM, no-space retry, blood-herb consumption, exact broom, no second exchange, cookie stage/one-time count, fire damage and quest counter in Astra. The rest of What a Foolish Quest is outside this NPC slice.

## References

- [Blood Herb Quest, historical 8.0 guide](https://tibia-wiki.com/8.0/en/quests/Blood_Herb_Quest)
- [What a Foolish Quest 8.60](https://tibia-wiki.com/8.60/en/quests/What_a_Foolish_Quest)
- [Allow Cookies? achievement, added in 8.60](https://tibia-wiki.com/8.60/en/Achievements/Allow_Cookies)
- [Tibia official 2012 content fix for Wyda's cookie delivery](https://www.tibia.com/news/?id=1991&subtopic=newsarchive)
- [Bored Mini World Change, Update 9.40](https://tibia.gg/en/wiki/bored-mini-world-change)
