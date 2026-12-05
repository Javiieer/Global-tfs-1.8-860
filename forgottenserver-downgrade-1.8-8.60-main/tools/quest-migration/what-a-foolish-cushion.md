# What a Foolish Quest — Queen Eloise's throne

## Static migration

Bozo's Questline 16 gives the Mateuz Whoopee Cushion (item 121) and advances to Questline 17. The next Bozo handoff requires the `WhoopeeCushion` storage. Alkuriuis' cushion action uses the cushion on the throne action ID 4202, requires Questline 17, rejects a second use, consumes the cushion, and records that storage. The Mateuz action follows those gates and registers item 121.

The QA map sidecar lists action ID 4202 on item 5916 at `(32312, 31754, 7)`. This confirms a matching selector is present in the inspected map export; it does not establish the tile's runtime behavior or that this is the current production map.

## Verification

**Static action/quest/map-selector match complete; Astra pending.** In Astra, test the correct stage, wrong stage, wrong target, one-time consumption, storage update, and Bozo's stage 17 report. Confirm Queen Eloise's throne is the tile carrying AID 4202 in the active map.
