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

# Global 8.60 · Mateuz TFS 1.8

![Server](https://img.shields.io/badge/server-Mateuz%20TFS%201.8-7c3aed?style=for-the-badge)
![Target](https://img.shields.io/badge/target-Tibia%208.60-f97316?style=for-the-badge)
![Map](https://img.shields.io/badge/map-ClientID-2563eb?style=for-the-badge)

This fork combines the **Mateuz TFS 1.8 engine** with the ongoing adaptation of a classic Global world for protocol 8.60. The engine, datapack, ClientID map, item catalog, client and database must be treated as one compatible build.

Alkurius is used as a **reference source** for candidate scripts, map triggers and NPC behavior. Its custom systems and content outside the 8.60 scope are not copied as canonical gameplay. A quest is called complete only when its 8.60 scope and requirements are established and the relevant mechanics have runtime evidence; code review alone is recorded as static adaptation.

> **Scope:** this is a project fork, not the upstream Mateuz distribution and not a claim that every Global quest or map detail is finished. The audit documents are the source of truth for current coverage and remaining checks.

## Project guide

| Category | What it covers | Main reference |
|---|---|---|
| Engine and build | Mateuz TFS 1.8, protocol 8.60, dependencies and compilation | [Compilation](#compilation) · [Client configuration](#client-configuration) |
| Game content | NPCs, quests, actions, movements, monsters, events and configuration | [`data/`](data/) |
| Quests and historical scope | Candidate inventory, per-city lists, version exclusions and audit findings | [Quest audit](tools/quest-audit/README.md) |
| Runtime QA | Astra scenarios, scout reports, observed outcomes and evidence | [Astra research](tools/quest-research/README.md) |
| World and map | ClientID OTBM, spawns, houses and NexaMap workflow | [`data/world/`](data/world/) · [NexaMap](https://github.com/Mateuzkl/NexaMap-Editor) |
| Client | Astra and other compatible 8.60 clients | [Available clients](#available-clients) |
| Configuration | Optional systems and NPC backend selection | [Optional systems](#optional-systems) |

## Quest migration status and evidence

Quest work is organized by city and evidence level so a script change is not confused with a verified in-game result:

1. **Candidate:** found in a reference datapack or community index; historical version still needs confirmation.
2. **Static review:** NPC dialogue, conditions, storage values, item IDs, consumption, reward and repeat behavior inspected or adapted for Mateuz.
3. **Map checked:** required NPCs, triggers, doors, chests, transitions and exits compared against the project ClientID map.
4. **Astra tested:** a test character exercised the stated scenario on the matching Mateuz server, client and map; the report identifies what was observed.
5. **Complete for 8.60:** historical scope, required stages, reward and return path have sufficient evidence. Any manual or map-dependent gap stays open.

Use these records for the detailed, changing counts rather than copying a stale total into this overview:

- [Coverage audit and open fixes](tools/quest-audit/Auditor%C3%ADa%20de%20cobertura%208.60.md)
- [Quest inventory for 8.60](tools/quest-audit/Inventario%20de%20quests%208.60.md)
- [Quest tracking by city](tools/quest-audit/Quests%20por%20ciudad.md)
- [Edron status](tools/quest-audit/Edron%208.60.md)
- [Astra test reports and procedures](tools/quest-research/README.md)

### 8.60 compatibility rules

- Confirm a quest or mission stage existed by Tibia 8.60 before including it.
- Keep classic NPC dialogue and interactions when the same NPC also has later content; assess each branch separately.
- Adapt to Mateuz APIs, storage conventions and item catalog. Alkurius IDs are references, not target item IDs.
- Record missing map objects and unclear paths as unresolved. Do not claim a wall, door or route is blocked from a missing TSV row or timeout alone.
- Keep static code review, map inspection, automated observations and human Astra confirmation distinct in reports.
- Back up the map before any authorized map edit and record the map hash used for the test.

## Repository layout

| Path | Contents |
|---|---|
| `src/`, `vc18/` | TFS engine and Windows build project |
| `data/scripts/`, `data/npc/` | RevScriptSys actions, movements, events, spells and NPCs |
| `data/world/` | ClientID world map, house data and spawn data |
| `data/items/` | Server item definitions for the matched item catalog |
| `config.lua.dist` | Documented server configuration template |
| `tools/quest-audit/` | Inventory, coverage audit, city tracking and map/source analysis |
| `tools/quest-research/` | Astra plans, scenario reports and supporting evidence |
| `docs/` | Build and client setup documentation |

Keep the server executable, client assets, map and `items.otb` from the same tested project build. A successful compilation does not by itself validate the datapack or map at runtime.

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
