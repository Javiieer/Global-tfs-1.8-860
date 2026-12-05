# What a Foolish Quest — Xodet's crate exchange

Bozo Questline 7 gives the crate of wine flasks and advances to Questline 8. In Alkuriuis, using it on Xodet's supply crate is restricted to that stage and changes it into the exchanged crate; the next Bozo report accepts the exchanged version. Mateuz catalog IDs reconcile as `117` (crate of wine flasks), `116` (Xodet's daily supply crate) and `118` (swapped crate). The revscript action is registered on 117, checks the target and stage, transforms the used crate to 118 and starts decay as the source action does.

The IDs correspond by item names/descriptions in `data/items/items.xml`; map presence and runtime behavior have not been checked here. **Static action/NPC-item match complete; Astra pending.** Verify target tile, stage rejection, crate transform/decay, and Bozo's Questline 8 report in Astra.
