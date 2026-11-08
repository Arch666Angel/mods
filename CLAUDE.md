# CLAUDE.md

Guidance for Claude when working in this repository.

## What this is

A monorepo of Angel's mods for **Factorio 2.1**. Each top-level folder is one standalone mod, with its own `info.json`, `changelog.txt`, `locale/` and `migrations/`. The mods are written in Lua and hold both prototype (data-stage) code and runtime (control-stage) code. They are developed and tested with and without Bob's mods.

### Mods and dependency order

The core chain loads in this order. A later mod may assume the earlier ones are present:

1. `angelsrefining`: the base. It owns the shared library (`angelsmods.functions`, see below)
2. `angelspetrochem`: requires refining
3. `angelssmelting`: requires refining and petrochem
4. `angelsbioprocessing`: requires refining, petrochem and smelting

Standalone or loosely coupled mods:
- `angelsinfiniteores`
- `angelsaddons-bots`
- `angelsaddons-cab`
- `angelsaddons-mobility` (plus its `angelsaddons-mobility-graphics-*` packs)
- `angelsaddons-storage`

### Deprecated mods: ignore completely

These folders are deprecated:
- `angelsindustries` and `angelsindustriesgraphics`
- `angelsexploration` and `angelsexplorationgraphics`
- `angelsaddons-nilaus`
- `angelsaddons-shred`
- `angelsaddons-liquidrobot`

Don't read, edit, build, test or reference them. Don't use their code as an example of current conventions. Don't keep active mods compatible with them, and don't add new dependencies on them.

- Most of `angelsindustries`' functionality has already been ported to other mods. The rest, along with `angelsexploration`, may be revived later. Until then, treat both as if they weren't in the repo.
- `angelsaddons-liquidrobot` was never finished or released.

Leftover references in active mods (for example `mods["angelsindustries"]` checks or `trigger.ores["platinum"]`, which industries used to enable) are legacy code. Leave them alone unless asked to clean them up.

Graphics packs: each `*graphics` folder (`angelsrefininggraphics`, `angelspetrochemgraphics`, `angelsaddons-mobility-graphics-*` and so on) contains only assets plus an `info.json`. The matching code mod declares it as a `~` dependency, which does not affect load order. Graphics are referenced as `__angelsrefininggraphics__/graphics/...` and similar. Keep code out of the graphics mods.

Dev-only: `angelsdev-unit-test` holds the in-game unit test harness and the Python tooling. It is not shipped to players.

All active mods target `"factorio_version": "2.1"` and are versioned `2.1.x`.

## Layout of a mod

- `settings.lua`: startup and runtime mod settings
- `data.lua` / `data-updates.lua` / `data-final-fixes.lua`: the data stage
- `prototypes/`: prototype definitions, loaded from the data files with `require("prototypes.<path>")`
- `control.lua` and `src/`: runtime scripting, where present
- `migrations/`: save migrations, as `.json` rename files and `.lua` scripts
- `locale/<lang>/*.cfg`: localisation. Every new prototype needs entries here, at minimum in `en`

## Shared conventions

- **Global namespace:** everything shared hangs off the `angelsmods` table. Initialise defensively (`angelsmods.x = angelsmods.x or {}`), because every mod's `data.lua` touches it.
- **Function library**, defined in `angelsrefining/data.lua`:
  - `angelsmods.functions.OV`: overrides for items, recipes and technologies (`prototypes/override-functions.lua`)
  - `angelsmods.functions.RB`: recipe builder and normalisation (`prototypes/recipe-builder.lua`)
  - `angelsmods.functions.TNT`: tips-and-tricks helpers
  - General helpers live in `prototypes/angels-functions.lua`, for example `angelsmods.functions.ore_exists`
  - Resource generation lives in `prototypes/generation/`

  Prefer these helpers to hand-editing `data.raw` when patching recipes or techs from another mod.
- **Triggers:** `angelsmods.trigger.*` (for example `trigger.ores["tin"]` or `trigger.smelting_products`) are feature flags. They are set during `data.lua` and read in later stages. Downstream mods turn on triggers that refining defines. Don't read a trigger before every mod that can set it has run `data.lua`; in practice that means reading triggers in `data-updates.lua` or `data-final-fixes.lua`.
- **Optional mods:** gate on `mods["bobplates"]` and similar names, and check that a prototype exists before touching it. Many Bob's prototypes are prefixed with `bob-` in 2.x, for example `bob-tin-ore`.
- **Prototype creation stage:** new prototypes should be created in `data.lua`. `PrototypeCreation.ps1`, run from the repo root in PowerShell, lists the prototypes created in `data-updates` or `data-final-fixes`. Use it to find strays.

## Factorio 2.1 API notes

- `mining-drill` no longer accepts top-level `base_picture` / `base_render_layer`. Use `graphics_set` (with `working_visualisations`) instead.
- Lua gotcha: prototype names containing `-` must be indexed with brackets (`data.raw.recipe["ore-crusher"]`), never dot notation. This applies especially inside `recipe-builder.lua`.

## Formatting

- **Line endings: CRLF.** Git is configured to convert line endings to CRLF, so every file in the working tree uses CRLF. Write new and edited files with CRLF, and never convert an existing file to LF. If a tool writes LF, convert the file back before finishing (for example `unix2dos`, or `sed -i 's/\r\?$/\r/'`).
- StyLua, using `stylua.toml`: 2-space indent, spaces only.
- A GitHub Action (`.github/workflows/stylua.yml`) runs StyLua on every push to `master` and `dev`, then commits the result as "Format Code". Run `stylua .` locally before committing to avoid noisy diffs.

## Changelogs and versioning

- Each mod has a `changelog.txt` in Factorio's changelog format.
- Leave `Version: ?` and `Date: ?` in a new changelog entry. The build script fills them in from `info.json` and today's date.
- Bump `version` in the mod's own `info.json` when changing it. If a dependency now needs a newer version, update the minimum versions in the dependent mods' `info.json` files too.

## Building

- `build_angelmods.bat` (Windows) runs `angelsdev-unit-test/python/mod_builder.py --factoriodir=%APPDATA%\Factorio`.
- `build_angelmods.sh [dir-glob]` (bash) zips each mod as `<name>_<version>.zip`. It excludes `.git`, the README and similar files, and fills in changelog placeholders.
- `build_bobmods.bat` downloads Bob's mods with `mod_downloader.py`.
- Built `*.zip`, `*.dat` and `mod-list.json` are gitignored.

## Testing

Automated in-game tests are run by `angelsdev-unit-test`:

- `run_unit_tests.bat` / `run_unit_tests_PWJ.bat` call `python unit_test_controller.py` with these options:
  - `-f` / `--factoriodir`: user data dir
  - `-i` / `--installdir`: game install
  - `-m` / `--mod-directory`: mods folder
  - `-l`: log to file in `angelsdev-unit-test/log/`, which is gitignored

  `run_unit_tests_PWJ.bat` is a personal, gitignored copy with local paths.
- For each configuration in `python/unit_test_configuration.py`, the runner:
  1. enables that configuration's mod list and settings
  2. launches Factorio
  3. runs the Lua tests on tick 60
  4. prints `angelsdev-unit-test:`-prefixed lines that the Python side parses

  Afterwards it restores the original mod list and settings.
- The `__main__` entry point runs with `updateMods=False`, so it does not rebuild the mods. Build first if you changed code.
- Adding a test:
  1. Create `unit-tests/unit-test-NNN.lua`, returning a zero-argument function (see `unit-test-001.lua`).
  2. Add it to the list in `unit-tests.lua`.
  3. Make the function return `test_successful` (`true`), `test_failed` (`nil`, a mod problem) or `test_invalid` (`false`, a bug in the test itself, which stops the run).
  4. Report details with `unit_test_functions.print_msg`.
- `Config_Testing_Regime.txt` lists the manual test matrix:
  - Special Vanilla
  - Vanilla+Bobs without bobplates
  - Angel-Bobs
  - individual Bob's settings

  Changes to shared functions or triggers should hold up across all of these. The file still lists Industries and Exploration configurations. Skip those, since both mods are deprecated.

## Working notes

- Removing or adding Angel's mods mid-save breaks things. Every rename needs a migration in the owning mod's `migrations/`.
- Don't edit files inside the graphics mods unless the change is purely to assets.
- `.gitignore` excludes `.vscode/`, `.idea/`, build artifacts (`*.zip`, `*.dat`, `mod-list.json`), `__pycache__/`, and `angelsdev-unit-test/log/`. `run_unit_tests_PWJ.bat` is also ignored — it's a personal, machine-specific copy of `run_unit_tests.bat`.
