# Carina — What a Foolish Quest, Mission 07

## Static comparison

Compared Alkuriuis `npc/scripts/Carina.lua`, Mateuz `data/npc/crystalserver/shops/mixed/carina.lua`, Mateuz item catalog and [What a Foolish Quest 8.60](https://tibia-wiki.com/8.60/en/quests/What_a_Foolish_Quest). The classic step is to show Carina the Toy Mouse and confirm the dialogue after retrieving it from Queen Eloise's cat room.

| Check | Alkuriuis source | Mateuz target | Result |
|---|---|---|---|
| Toy Mouse item | `7487` | `123` (`toy mouse`) | Name matched in both item catalogs |
| Dialogue | `mouse` → yes/no | `mouse` → yes/no | Same branch structure and scare response |
| Consumption | Removes one Toy Mouse on yes | Removes one Toy Mouse on yes | Same; failed item check does not set state |
| Quest state | Sets `ScaredCarina=1` | Sets `Storage.Quest.U8_1.WhatAFoolishQuest.ScaredCarina=1` | Same one-way completion flag |
| Stage gate | No Questline/Mission7 condition in source | No Questline/Mission7 condition in target | Preserved; the 8.60 guide describes this as Mission 07's step but does not establish a server-side stage lock |
| Reward | No item reward; report back to Bozo | No item reward; report back to Bozo | Matches |

The adjacent Precious Necklace sale/exchange belongs to Carina's trade dialogue, not this quest review. It is not certified by this comparison.

## Status

**Static NPC handoff review complete; Astra pending.** Verify with a normal character that no mouse leaves state unchanged, `hi` / `mouse` / `yes` consumes exactly one mouse and sets the storage, `no` preserves the item, a second attempt cannot reset the flag, and Bozo advances Mission 07 only after the scare. The full What a Foolish Quest remains open until every recipient/action and its final reward are validated.
