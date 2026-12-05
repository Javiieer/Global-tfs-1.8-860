# What a Foolish Quest — Queen Eloise's cat room

## 8.60 mechanics and static port

The 8.60 quest guide says the player uses Queen Eloise's cat basket in Carlin; Kitty appears and attacks, and the Toy Mouse is created on the basket tile to be picked up and shown to Carina. [Historical guide](https://tibia-wiki.com/8.60/en/quests/What_a_Foolish_Quest) · [Kitty reference](https://www.tibiawiki.com.br/index.php?stableid=287134&title=Kitty).

Alkuriuis binds the action to legacy item `7486`, requires What a Foolish Quest `Questline == 19`, prevents repeat use with `CatBasket == 1`, drops legacy Toy Mouse `7487`, plays the cat/effect sequence, and spawns temporary `Kitty`. Mateuz catalog names map these to server item `122` (Cat Basket) and `123` (Toy Mouse). The target action is now registered on server item `122`; it preserves the stage/one-use gate, creates the Toy Mouse on the basket tile, records the storage only after item creation succeeds, plays the effects and removes the temporary creature after 10 seconds.

Mateuz had a normal `Cat` creature but no `Kitty` definition. Added a quest-local `Kitty` creature definition using the classic source profile (75 health, look type 125, non-attackable, hostile, melee up to 40 damage, and temporary use). The legacy `redshimmer` speed effect has no equivalent constant in this TFS 1.8 build; the port uses its registered `CONST_ME_MAGIC_RED` effect. This supports the quest scene without replacing the normal Cat or importing any unrelated Alkuriuis creature systems.

## Evidence and remaining verification

- Source action selector: Alkuriuis `actions.xml`, item `7486`; source action file: `data/actions/scripts/quest/Tibia/what a foolish/catbasket.lua`.
- Mateuz selectors: `data/items/items.xml` names server IDs `122` Cat Basket and `123` Toy Mouse.
- Read-only scan of the QA installation map `C:\ASTRA Global 860\forgottenserver-downgrade-1.8-8.60-main\data\world\OTMap-ClientID.otbm` (SHA256 `FF8A454A8228800C69440ECA08805149844ACC306CE7AA219D5AA13BC36DAD89`) found raw item `122` at `32311,31744,9`, with no AID/UID. This is a map observation only; the binary is not tracked in this repository checkout.
- The action and creature are statically ported and their selector matches the scanned OTBM; **Astra not executed**. Verify one-time use, Toy Mouse on the ground, Kitty appearance/attack/duration, map collision, pickup, Carina handoff, and Bozo Mission 07 report. Also ensure the TFS startup loads the new Lua monster module and no duplicate Kitty type is registered.

## Status

**Static implementation and selector-to-map match complete; runtime pending.** This does not close Mission 07 or What a Foolish Quest.
