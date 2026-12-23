# Elyhorizon 26.3 content-mod bridge

This folder is the Elyhorizon 26.3-side bridge for the custom **Pillars of Fortune** loot system.

Elyhorizon 26.3 does not apply custom loot tables from ordinary world datapacks. It does load loot tables and tags from content mods, so this bridge copies the datapack custom `jkpof` loot tables and item tags into the content-mod layout without changing their JSON logic.

## Generate the content data

From the repository root, run PowerShell:

```powershell
powershell -ExecutionPolicy Bypass -File .\tools\Build-Horizon-ContentMod.ps1
```

This copies every JSON file from `datapacks/jkpof/data/jkpof/loot_table/` and `datapacks/jkpof/data/jkpof/tags/item/` into this mod and validates that the copied JSON is parseable.

## Test it in Elyhorizon

For a development launch, add this to Horizon Game arguments, replacing the path with the actual repository folder:

```text
--dev-mod "C:\path\to\Pillars-of-Fortune-for-horizon\horizon-content-mod"
```

Then launch Elyhorizon and load the Pillars world. Keep the normal datapack installed too: its functions call the same `jkpof:...` loot-table IDs, now supplied by this content mod.

## Install the built mod

After a successful build, copy `horizon-content-mod/target/horizon-mod/pillars_of_fortune.hmod` into the `horizon-mods` folder inside the Elyhorizon game directory (the same game folder that contains `options.txt`). If `horizon-mods` does not exist, create it. Keep the Pillars datapack/world files installed as well; the content mod supplies the missing custom loot data, it does not replace the datapack functions.

To build a shareable mod, install the `cargo-horizon-mod` CLI using the command documented by Horizon:

```powershell
cargo install --locked --git https://github.com/horizon-rust/horizon cargo-horizon-mod
cd .\horizon-content-mod
cargo horizon-mod build
cargo horizon-mod check .\target\horizon-mod\pillars_of_fortune.hmod
```

The repository's GitHub Actions workflow performs these steps and uploads the artifact when the workflow succeeds.

## Scope and known gap

The datapack has compatibility fallbacks for several advancement triggers:
- A health-score poll detects damage instead of relying on the per-damage-type hurt advancements.
- Item-use statistics feed the existing `using_item` function and approximate the ender-eye-on-end-portal-frame callback.
- Totem activation is approximated by detecting a decrease in the player's totem inventory count. Moving or dropping a totem can therefore trigger a false extra life.
- A nearby-arrow check approximates the arrow-hit callback.

These are not exact replacements for vanilla advancement events. Damage categories are currently generic, and attacker attribution depends on Horizon exposing `execute on attacker`. These limitations can affect combat attribution, special-item effects, and game balance.

The content mod must be enabled in Horizon for custom loot calls to work. The datapack by itself is not enough. A successful build/check only validates the content-mod package; full gameplay still needs to be tested in Elyhorizon 26.3.
