<p align="center">
  <img src="docs/assets/tfs-1.8-official-banner.png" alt="TFS 1.8 Downgrade — Protocol 8.60" width="100%" />
</p>

<div align="center">

[![Discord](https://img.shields.io/discord/1498442075442516120.svg?style=flat-square&logo=discord&label=Discord&color=5865F2)](https://discord.gg/9ne5TZapd)
[![CI](https://github.com/Mateuzkl/forgottenserver-downgrade-1.8-8.60/actions/workflows/build.yml/badge.svg)](https://github.com/Mateuzkl/forgottenserver-downgrade-1.8-8.60/actions/workflows/build.yml)
![Repository size](https://img.shields.io/github/repo-size/Mateuzkl/forgottenserver-downgrade-1.8-8.60?style=flat-square)
[![License](https://img.shields.io/github/license/Mateuzkl/forgottenserver-downgrade-1.8-8.60.svg?style=flat-square)](https://github.com/Mateuzkl/forgottenserver-downgrade-1.8-8.60/blob/main/LICENSE)
[![Commits](https://img.shields.io/badge/commits-1000%2B-6a0dad?style=flat-square)](https://github.com/Mateuzkl/forgottenserver-downgrade-1.8-8.60/commits)
[![Wiki](https://img.shields.io/badge/docs-wiki-8b5cf6?style=flat-square&logo=wikipedia&logoColor=white)](https://github.com/Mateuzkl/forgottenserver-downgrade-1.8-8.60/wiki)

<br />

![Engine](https://img.shields.io/badge/ENGINE-TFS%201.8-7c3aed?style=for-the-badge)
![Protocol](https://img.shields.io/badge/PROTOCOL-8.60-f97316?style=for-the-badge)
![C++](https://img.shields.io/badge/C++-23-00599C?style=for-the-badge&logo=cplusplus&logoColor=white)
![Lua](https://img.shields.io/badge/Lua-5.5-2C2D72?style=for-the-badge&logo=lua&logoColor=white)
![MariaDB](https://img.shields.io/badge/MariaDB-003545?style=for-the-badge&logo=mariadb&logoColor=white)
![Ubuntu](https://img.shields.io/badge/Ubuntu-22.04%20%7C%2024.04%20%7C%2026.04-E95420?style=for-the-badge&logo=ubuntu&logoColor=white)
![Debian](https://img.shields.io/badge/Debian-11%20%7C%2012%20%7C%2013-A81D33?style=for-the-badge&logo=debian&logoColor=white)
![Windows](https://img.shields.io/badge/Windows-vcpkg-0078D4?style=for-the-badge&logo=windows&logoColor=white)

<br />
<br />

**TFS 1.8 Downgrade** brings the classic Tibia **8.60** protocol to a modern, optimized server engine, with native ClientID support and a large set of custom systems.

Developed and maintained by [Mateuzkl](https://github.com/Mateuzkl), based on [Nekiro's TFS 1.5 Downgrades](https://github.com/nekiro/TFS-1.5-Downgrades) and forked from [MillhioreBT's downgrade](https://github.com/MillhioreBT/forgottenserver-downgrade).

[Discord Community](https://discord.gg/9ne5TZapd) · [Full Wiki](https://github.com/Mateuzkl/forgottenserver-downgrade-1.8-8.60/wiki) · [Issues](https://github.com/Mateuzkl/forgottenserver-downgrade-1.8-8.60/issues)

</div>

---

## Repository Guide

This repository combines the Mateuz TFS 1.8 engine with a separately tracked, ongoing Global 8.60 content migration. Use this index to find the right material quickly:

| Category | What it covers | Start here |
|---|---|---|
| **Server engine** | TFS 1.8 core, protocol 8.60, build and runtime configuration | [Compilation](#compilation), [`config.lua.dist`](config.lua.dist) |
| **NPC and quest migration** | Alkuriuis candidate review, classic scope decisions, Mateuz adaptations and outstanding evidence | [Global 8.60 Content Migration](#global-860-content-migration) |
| **Client setup** | Client feature compatibility and configuration | [Client Configuration](#client-configuration) |
| **Map editor** | ClientID-compatible mapping workflow | [Map Editor](#map-editor) |
| **Contributing** | Focused fixes, reproducible reports and pull requests | [Contributing](#contributing) |

> **Project boundary:** the engine is the Mateuz TFS 1.8 / 8.60 base. The Global map and its datapack content are a separate integration layer; a script being present in a source datapack does not make it part of this server until it is reviewed and adapted.

# 🚨 IMPORTANT — CLEAN BASE / CONTENT NOT INCLUDED 🚨

![Clean Base](https://img.shields.io/badge/BASE-CLEAN%20ENGINE-red?style=for-the-badge)
![Content](https://img.shields.io/badge/GLOBAL%20CONTENT-NOT%20INCLUDED-red?style=for-the-badge)

> ## ⚠️ PLEASE READ BEFORE USING THIS PROJECT
>
> This repository is a **clean TFS 1.8-based server engine for protocol 8.60**. It is **not** a complete Global/Canary/Crystal datapack and it is **not intended to ship every quest, hunting area, boss, mechanic, script, map, or gameplay system from newer Tibia versions**.
>
> The project provides the **server core, protocol support, ClientID-native item/map compatibility, optional engine features, libraries, and selected systems**. Content that belongs to a specific datapack or world must be added separately.
>
> If you want to use content from **Crystal Server, Canary, Global maps, custom datapacks, Baiak, or another project**, you are responsible for **porting and adapting that content to this TFS base**. This may include maps, quests, monsters, NPCs, actions, movements, events, bosses, hunting areas, mechanics, scripts, configuration, and any related database changes.
>
> This is the same general concept as starting from a clean **TFS 1.4.2, Nekiro downgrade, or other engine-focused distribution**: the engine is the foundation, while the final datapack and game content are built or ported by the server owner.
>
> **Enabling an optional feature in `config.lua` does not automatically import the complete official content associated with that feature.** A feature flag enables the server-side support that exists in this project; any missing world content, quest logic, NPCs, monsters, maps, assets, or supplementary scripts still need to be ported separately when required.
>
> **In short:** if you want a full Crystal/Canary/Global experience, **port the required content to this TFS base**. The goal of this repository is to provide a clean, modern, extensible 8.60 foundation—not a prebuilt full global datapack.

---

## Highlights

| Area | Features |
|---|---|
| Core | TFS 1.8 engine, protocol 8.60, C++23, Lua 5.5, MariaDB, optimized decay |
| Maps | ClientID-native maps and items |
| Clients | OTCv8, Mehah, CipSoft, and custom client options |
| Tooling | Automatic Ubuntu/Debian/WSL build and Windows support through vcpkg |

---

## Map Editor

Use the ClientID-compatible map editor for this source:

**[Download NexaMap Editor](https://github.com/Mateuzkl/NexaMap-Editor)**

---

## Global 8.60 Content Migration

This repository also tracks an ongoing, evidence-based adaptation of classic Global 8.60 NPC behavior to the Mateuz TFS 1.8 datapack. Alkuriuis is a **comparison source**, not a drop-in dependency: every candidate is checked for historical scope, the target Mateuz implementation and item/storage differences before a change is made.

<div align="center">

![Migration scope](https://img.shields.io/badge/MIGRATION-NPCs%20%26%20Missions-7f1d1d?style=for-the-badge)
![Historical target](https://img.shields.io/badge/HISTORICAL%20TARGET-Tibia%208.60-c08457?style=for-the-badge)
![Runtime evidence](https://img.shields.io/badge/QA-Astra%20evidence%20tracked-334155?style=for-the-badge)

</div>

The migration is organized around **behavior and evidence**, not just script filenames. A single NPC can provide several independent interactions; each interaction should be tracked separately when its requirements, rewards or completion state differ.

### Content categories

| Category | Review focus |
|---|---|
| **Progression and tutorial missions** | Ordered dialogue, level or item requirements, mission stages, storage writes, item handoffs, retry behavior and whether the NPC gates access to another area |
| **City and faction missions** | Historical availability, prerequisites across NPCs, task counters, turn-ins, reputation or access flags, and completion persistence |
| **Quest rewards and containers** | Chest or object action, exact 8.60 item IDs and quantities, one-time claim rules, capacity handling, and map/action-ID dependency |
| **Travel and access NPCs** | 8.60 destination, fare, route requirements, teleport position and the matching map exit or return path |
| **Shops, exchanges and item services** | Classic stock, buy/sell behavior, item-ID mapping, payment or barter consumption, and rejected/insufficient-item dialogue |
| **Healing, blessings and other services** | Service cost, eligibility and effect; keep these distinct from mission completion |
| **Ambient dialogue and world flavor** | Preserve relevant classic dialogue without inventing quest state or rewards |
| **Custom or post-8.60 candidates** | Record the source and reason for exclusion; do not migrate later mechanics into the 8.60 target |

### Migration workflow

| Stage | Work performed | Evidence recorded |
|---|---|---|
| **1. Inventory** | Find candidate NPC scripts and their spawn names in the source pack; identify the corresponding Mateuz file and map spawn. | Candidate and migration-status CSV rows |
| **2. Historical scope** | Check whether the interaction existed by 8.60; separate classic behavior from Alkuriuis additions. | Versioned reference, dated source or an explicit unresolved note |
| **3. Static adaptation** | Port dialogue/state flow to Mateuz APIs; verify storage keys, item IDs, consumption order, reward delivery and failure paths. | Code review notes and changed-file references |
| **4. Map dependency review** | Check required NPC spawns, chests, doors, levers, teleports, coordinates and reachable route against the paired map/export. | Map or TSV identity/hash and coordinates; keep map edits backed up |
| **5. Runtime QA** | Run the relevant path in Astra with test characters and record the setup, dialogue, result and persistence after relog where applicable. | Reproducible QA log, screenshots or server/client logs |
| **6. Close or defer** | Mark complete only when all required behavior has evidence; list missing map work, uncertain history or manual checks as pending. | Review-log conclusion and next action |

**Status labels are interaction-specific.** If one NPC has a verified shop and an untested mission, the shop may be complete while the mission remains partial.

### Review status

- **Implemented, static review** means the Mateuz code was adapted and inspected for state transitions, item IDs, consumption, rewards and failure paths. It does not prove that the NPC appears, the route is reachable or that the flow works in game.
- **Partial / needs evidence** means at least one required step, map dependency or runtime result remains unresolved. The status CSV and review log should name the exact gap.
- **Astra verified** is reserved for a recorded in-client run with the relevant character, prerequisites, dialogue, map interaction, reward and persistence checked. Compilation or Lua syntax alone never qualifies.
- **Out of scope** means the candidate is custom, duplicated, absent from the map or newer than the 8.60 cutoff; the reason should be recorded so it is not accidentally reintroduced.

An interaction is only **functionally concluded** when its historical scope is established, its map/NPC dependency is present, the successful and rejected paths behave correctly, required items are consumed exactly once, rewards can be claimed under the intended capacity/repeat rules, and persistent progress survives relog where applicable. If any of these checks is untested, keep the status open and state what remains.

### Migration records

- **How to read this project:** [`tools/quest-migration/README.md`](tools/quest-migration/README.md) — audit workflow, files and evidence conventions.
- **Candidate inventory:** [`npc-script-candidates.csv`](tools/quest-migration/initial-audit/npc-script-candidates.csv) — source NPC scripts and discovered relationships.
- **Migration status:** [`npc-migration-status.csv`](tools/quest-migration/initial-audit/npc-migration-status.csv) — source, Mateuz counterpart, classification and next evidence needed.
- **Historical exclusions:** [`fuera-de-version.csv`](tools/quest-migration/initial-audit/fuera-de-version.csv) — candidates excluded from the 8.60 scope and their recorded reason.
- **Review log:** [`npc-review-log.md`](tools/quest-migration/npc-review-log.md) — dated findings, changes, references and open QA items.
- **Quest dossiers:** [`tools/quest-migration/`](tools/quest-migration/) — focused reviews for NPC chains and individual missions.

Use the inventory to locate candidates, the status CSV to see the Mateuz counterpart and next evidence needed, and the review log or dossier for reasoning and historical references. The records track migration work; they do not imply that every listed NPC or quest is complete.

### Scope and QA rules

- Keep the target at **Tibia 8.60** and adapt code to **Mateuz TFS 1.8** APIs, storages and item IDs.
- Do not copy Alkuriuis custom systems or post-8.60 mechanics into the classic datapack.
- Verify requirements, successful and rejected dialogue paths, exact consumption/reward, full-capacity retry behavior, repeat rules and relog persistence.
- Keep **static review**, **Astra runtime evidence**, and **map-editor work** distinct in reports. A server-side adaptation does not establish that the map has the required chest, lever, door or route.
- Back up the map before any authorized map mutation; keep map commits separate from server-script commits when practical.

---

## Optional Systems

Optional systems are listed in `config.lua.dist` and controlled individually in `config.lua`. Set a system to `true` to enable it or `false` to disable it, choosing only the features that fit your server.

- For a classic 8.60 experience, keep most optional systems set to `false`.
- For a modern or 15.x-inspired experience, set the systems you want to `true`.
- You can freely mix `true` and `false` to create your own feature set. The server protocol remains 8.60.

Most optional systems are disabled by default so new installations start with behavior closer to classic 8.60.

<details>
<summary><strong>View optional systems and config keys</strong></summary>

| System | Config key |
|---|---|
| Forge | `forgeSystemEnabled` |
| Imbuements | `imbuementSystemEnabled` |
| Monk Vocation | `monkVocationEnabled` |
| Familiars | `familiarSystemEnabled` |
| Wheel of Destiny | `wheelSystemEnabled` |
| Bestiary | `bestiarySystemEnabled` |
| Market | `marketSystemEnabled` |
| Prey | `preySystemEnabled` |
| Battle Pass | `battlePassSystemEnabled` |
| Weapon Proficiency | `weaponProficiencySystemEnabled` |
| Augments | `augmentSystemEnabled` |
| Monster Levels | `monsterLevelEnabled` |
| Monster Factions | `monsterFactionSystem` |
| Character Bazaar | `characterBazaarEnabled` |
| Task Hunting / Task Board | `taskHuntingSystemEnabled` |
| Bounty Tasks | `bountyTasksEnabled` |
| Weekly Tasks | `weeklyTasksEnabled` |
| Soulpit | `soulpitSystemEnabled` |
| Soulseals | `soulsealsSystemEnabled` |

Choose `true` or `false` for each key in `config.lua`. Bounty and Weekly Tasks require Task Hunting; Soulseals require Weekly Tasks or another configured source.

</details>

### NPC System

Two ready-to-use NPC systems are included. Select one with the `npcSystem` key in `config.lua`:

| Value | NPC system |
|---|---|
| `"tfs"` | Default. Uses the standard TFS Lua/RevScript NPC libraries and NPCs from `data/npc/lua`. |
| `"crystal"` | Uses the included Crystal Server 15.25 Lua/RevScript NPC libraries and NPC pack. |

The default configuration is:

```lua
npcSystem = "tfs"
```

To use the Crystal Server NPCs, change only this value and restart the server:

```lua
npcSystem = "crystal"
```

Both Lua/RevScript NPC backends and their folders are already configured. An unknown value automatically falls back to `"tfs"`.

---

## Compilation

### Linux / WSL — Ubuntu & Debian

Supported distributions:

- **Ubuntu:** 22.04, 24.04, 26.04
- **Debian:** 11 (Bullseye), 12 (Bookworm), 13 (Trixie)

Run:

```bash
chmod +x build.sh
./build.sh
```

The build script automatically detects the supported Linux distribution and version, installs the required dependencies, and builds the server in Release mode. The same workflow can be used on native Linux or WSL.

After the build finishes:

```bash
./tfs
```

### Windows

Use the latest version of [vcpkg](https://github.com/microsoft/vcpkg):

```powershell
git clone https://github.com/microsoft/vcpkg.git
cd vcpkg
.\bootstrap-vcpkg.bat
.\vcpkg.exe integrate install
```

| Visual Studio | Platform toolset |
|---|---|
| Visual Studio 2026 | `v145` (project default) |
| Visual Studio 2022 | `v143` (retarget the project before building) |

Open `vc18/theforgottenserver.sln`, select `Release` and `x64`, then build the solution. Dependencies declared in `vcpkg.json` are downloaded automatically on the first build.

---

## Client Configuration

Read the full client setup guide before changing feature flags:

- English: [`docs/client-configuration.md`](docs/client-configuration.md)
- PT-BR: [`docs/client-configuration.pt-BR.md`](docs/client-configuration.pt-BR.md)

## Available Clients

Choose the client that matches the experience and feature set you want. They all target protocol 8.60, but use different engines and visual styles.

### OTClient-based

| Client | Description |
|---|---|
| [Astra Client 8.6](https://github.com/Mateuzkl/AstraClient) | OTCv8 client based on OTAcademy with a layout inspired by the CIP 15.x appearance |
| [Otcv8--Classic-8.6](https://github.com/Mateuzkl/Otcv8--Classic-8.6) | OTCv8 Classic using the original CIP 8.60 appearance |
| [OTC-Fonticak](https://github.com/soyfabi/OTC-Fonticak) | Alternative client based on a Mehah fork |

### CipSoft and custom clients

| Client | Description |
|---|---|
| [Client 8.60 + DLL Mount](https://github.com/Mateuzkl/Client-cip-8.60-with-DLL-Mount) | Classic CipSoft 8.60 client with mount support through a modified DLL |
| [Forgotten Client (Alpha 1.0)](https://github.com/Mateuzkl/The-Forgotten-Client) | Future custom client currently under development |

> CIP 15.x in the Astra description refers only to its visual layout. The server and every client listed here continue to use protocol 8.60.

---

## Contributing

The base is stable and actively maintained. Bug reports and pull requests are welcome.

When opening an issue, include:

- Clear description
- Steps to reproduce
- Relevant logs, crash output or Valgrind output

Pull requests should stay focused and change only what is necessary.

---

## Community & Support

Join the Discord to discuss ideas, report bugs, share systems, keep the 8.60 ecosystem alive and follow project updates:

**[Join the Discord Community](https://discord.gg/GxTm7DyXVe)**

If this project helps you, donations are appreciated and help support continued development.

```text
PIX key: f8761afe-5581-417d-afc8-08cac410a1b0
```

<p align="center">
  <img src="https://capsule-render.vercel.app/api?type=waving&color=0:8b5cf6,50:5b1fa8,100:0d0221&height=140&section=footer&text=Made%20with%20%F0%9F%92%9C%20by%20Mateuzkl&fontSize=18&fontColor=ffffff&fontAlignY=65" alt="Made by Mateuzkl" />
</p>
