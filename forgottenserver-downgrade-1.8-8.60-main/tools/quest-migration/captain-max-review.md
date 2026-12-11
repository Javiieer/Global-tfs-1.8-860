# Captain Max — Explorer Society transport handoffs (8.60)

## Static status

The quest-dependent sea routes are statically present: Calassa costs 200 gp and requires Explorer Society `CalassaQuest`; Yalahar costs 400 gp and requires The Way to Yalahar. The Mateuz branch uses the matching quest storages and prices. The two NPC positions and all route endpoints are present in the configured QA spawn/map data. However, the source and Mateuz Yalahar endpoints differ by 12 tiles, and no visual inspection or Astra walk has been performed to choose between them. Keep this transport partial until arrival and return are runtime checked.

## Same-instance evidence

Configured map: `C:\ASTRA Global 860\forgottenserver-downgrade-1.8-8.60-main\data\world\OTMap-ClientID.otbm`  
SHA-256: `FF8A454A8228800C69440ECA08805149844ACC306CE7AA219D5AA13BC36DAD89`  
Spawn file: matching server `data/world/OTMap-spawn.xml`.

| Route point | Position | OTBM observation |
| --- | --- | --- |
| Mateuz Yalahar endpoint | `(32804,31270,6)` | Tile exists; item 408, wooden floor |
| Alkuriuis/source Yalahar endpoint | `(32816,31272,6)` | Tile exists; item 486, wooden floor |
| Calassa Captain Max spawn | `(31915,32710,6)` | Spawn XML center `(31914,32710,6)` plus NPC offset `(1,0,0)`; tile exists, item 486 |
| Liberty Bay return / Captain Max spawn | `(32298,32895,6)` | Spawn XML center `(32298,32896,6)` plus offset `(0,-1,0)`; tile exists, item 4971 ventilation grille |

Both `Captain Max Calassa` and `Captain Max` have separate entries in the configured spawn XML. This corrects the earlier inventory note that said only one captain spawn was registered. Tile/item presence is not proof of unobstructed arrival, correct deck/floor, walkable neighboring path, or script runtime binding; Nexa/Astra remains necessary.

## What remains

- Inspect the Yalahar landing area in Nexa and compare the source and Mateuz destination against the actual dock geometry; do not choose by tile existence alone.
- In Astra, verify Calassa gate/prerequisite, fare, landing, return NPC, and Yalahar gate/prerequisite, fare, landing and route back.
- Confirm the two distinct NPC script bindings load for the XML names `Captain Max Calassa` and `Captain Max`.

No code or map was changed during this map reconciliation. Static only; not tested in Astra.
