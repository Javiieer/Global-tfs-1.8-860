# What a Foolish Quest — special flask actions

## Static item and selector reconciliation

Source Alkuriuis binds `flask.lua` to special flask `7478`. The NPC gives that same empty flask at Questline 2 and 25, then issues it again after accepting the Stalker Blood at Questline 26 so the player can collect Quara ink. Mateuz item `110` is the empty **special flask** whose description says Bozo gave it for collecting ingredients. All three Mateuz handoffs had used item `135`, whose catalog description says intensified poison against vermin; they are corrected to item `110`.

| Use target | Alkuriuis legacy ID | Mateuz ID | Flask result | Behavior |
|---|---:|---:|---:|---|
| Slime poison gas | 8062 | 2127 | 107 | Smell of a freshly slain slime; 8-second poison outfit |
| Dead Quara Constrictor | 6065 | 6065 | 126 | Quara ink |
| Dead Stalker corpse | 6080 | 111 | 125 | Stalker blood |

The map conversion sidecar explicitly maps `8062 → 2127` and `6080 → 111`; `6065` remains unchanged and both item catalogs name it `dead quara constrictor`. Mateuz item descriptions identify `107` as slime smell and `126` as Quara ink; Bozo checks item `125` as the obtained Stalker blood. These are catalog and sidecar checks, not a claim that every monster corpse is present in the QA map.

The revscript action is registered to Mateuz item `110` and transforms it to the matching contents after use on the three target item IDs. No new stage gate was added because Alkuriuis' action has no Questline check; Bozo controls when the empty flask is issued and when each result is accepted.

## Status

**Static handler/action adaptation complete; Astra pending.** Test with a character at both relevant stages, all three valid targets, an invalid target, flask consumption/transformation, the slime outfit effect and expiration, Bozo turn-in of outputs `107` and `125`, and preservation of the `126` branch for the later contract step. The complete quest remains open.

Reference: [What a Foolish Quest, Tibia Wiki 8.60](https://tibia-wiki.com/8.60/en/quests/What_a_Foolish_Quest).
