# Elyhorizon 26.3 content-mod bridge

This folder is the Elyhorizon 26.3-side bridge for the custom **Pillars of Fortune** loot system.

Elyhorizon 26.3 does not apply custom loot tables from ordinary world datapacks yet. It does load loot tables and tags from content mods, so this bridge copies the datapack custom `jkpof` loot tables and item tags into the content-mod layout without changing their JSON logic.

## Generate the content data

From the repository root, run PowerShell:

```powershell
powershell -ExecutionPolicy Bypass -File .\tools\Build-Horizon-ContentMod.ps1
```

This copies every JSON file from `datapacks/jkpof/data/jkpof/loot_table/` and `datapacks/jkpof/data/jkpof/tags/item/` into this mod.

## Test it in Elyhorizon

For a development launch, add this to Horizon Game arguments, replacing the path with the actual repository folder:

```text
--dev-mod "C:\path\to\Pillars-of-Fortune-for-horizon\horizon-content-mod"
```

Then launch Elyhorizon and load the Pillars world. Keep the normal datapack installed too: its functions call the same `jkpof:...` loot-table IDs, now supplied by this content mod.

To build a shareable mod, install ``cargo-horizon-mod` from the Elyhorizon source as described in its documentation, then run:

```powershell
cd .\horizon-content-mod
cargo horizon-mod build
cargo horizon-mod check .\target\horizon-mod\pillars_of_fortune.hmod
```

The output is `target/horizon-mod/pillars_of_fortune.hmod`.

## Scope and known gap

The datapack now also has a first advancement fallback: a health-score poll replaces the hurt advancements, item-use statistics replace the `using_item` and `used_totem` triggers, and a nearby-arrow check approximates the arrow-hit callback. These are compatibility approximations, not perfect equivalents: damage categories are generic, attacker attribution depends on Horizon exposing `execute on attacker`, and the ender-eye block-use callback is approximated by its item-use statistic. Totem activation is detected by a decrease in the player's totem inventory count; this can also count a totem moved out of the inventory, so it is not identical to vanilla's used_totem trigger.

The content mod must be enabled in Horizon for custom loot calls to work. The datapack by itself is not enough.
