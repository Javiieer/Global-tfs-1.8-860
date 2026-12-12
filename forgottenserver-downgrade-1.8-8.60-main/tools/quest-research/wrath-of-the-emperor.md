# Wrath of the Emperor — NPC mission review

**Historical scope:** Tibia 8.60 (the quest was introduced in update 8.60).
**Current result:** static fix applied for the two Zlak kill objectives.
**Astra status:** not verified; the live QA runtime is still out of sync with this checkout and the tester profile's port/build gates.

## Evidence and adaptation

Tibia-Wiki's 8.60 walkthrough specifies four Lizard Magistratus for Mission 06 and six Lizard Nobles for Mission 07. The existing Zlak dialogue already requests those numbers, but the Mission 06 report branch incorrectly required five. No script in this checkout incremented either mission storage when these monsters died, so neither objective could finish through normal play.

The server now registers a login event that attaches a kill event to each player. During Questline 23 it increments Mission06 only for Lizard Magistratus, capped at 4. During Questline 24 it increments Mission07 only for Lizard Noble, capped at 6. Kills outside the corresponding mission do not count. Zlak's Mission 06 hand-in threshold now matches four.

The current worktree's spawn file contains 5 Magistratus and 8 Noble spawn records, with computed creature positions in x=33061–33084, y=31167–31209, z=3–5. They cluster in Razachai as the walkthrough describes. `OTMap-spawn.xml` has unrelated local modifications, so these counts and bounds are provisional until that diff is reviewed; they are not an in-game route proof.

## Validation status

- Static source review: **pass** — target names, mission gates, counters, caps, and Zlak report thresholds agree.
- Historical scope: **pass** — the quest is documented as introduced in 8.60 and the two kill counts match the 8.60 walkthrough.
- Server startup / Lua runtime: **not run**.
- Astra gameplay: **not run**. Astra currently reports a lost connection. The active lab listens on 7171/7172 while the bot profile expects 7571/7572; runtime quest data hashes also differ from this checkout. Do not use this runtime to mark the mission complete.
- Quest Log: still missing a Wrath of the Emperor entry in `data/XML/quests.xml`; add the full 12-mission log only after reconciling every stage storage against the NPC/action scripts. The two kill counters are not yet visible in the Quest Log.

## Manual QA checklist after runtime synchronization

1. Start Mission 06 with Zlak; kill four Magistratus and confirm the counter stops at 4.
2. Report to Zlak at 4; verify Mission 07 starts at 0 and the dialogue advances.
3. Kill six Nobles; confirm the counter stops at 6, then report to Zlak.
4. Kill either target outside its active mission and confirm no counter changes.
5. Verify the sequence survives relog and that kills credited to party members follow 8.60 behavior.

## References

- [Tibia-Wiki 8.60 — Wrath of the Emperor Quest](https://tibia-wiki.com/8.60/en/quests/Wrath_of_the_Emperor_Quest)
- [TibiaGG — Wrath of the Emperor history and mission walkthrough](https://tibia.gg/en/wiki/wrath-of-the-emperor)
