# Horizon content-mod bridge

This folder is the Horizon-side bridge for the custom **Pillars of Fortune** loot system.

Horizon does not apply custom loot tables from ordinary world datapacks yet. It does load loot tables and tags from content mods, so this bridge copies the datapack custom `jkpof` loot tables and item tags into the content-mod layout without changing their JSON logic.

## Generate the content data

From the repository root, run PowerShell:

```powershell
powershell -ExecutionPolicy Bypass -File .\tools\Build-Horizon-ContentMod.ps1
```

This copies every JSON file from `datapacks/jkpof/data/jkpof/loot_table/` and `datapacks/jkpof/data/jkpof/tags/item/` into this mod.

## Test it in Horizon

For a development launch, add this to Horizon Game arguments, replacing the path with the actual repository folder:

```text
--dev-mod "C:\path\to\Pillars-of-Fortune-for-horizon\horizon-content-mod"
```

Then launch Horizon and load the Pillars world. Keep the normal datapack installed too: its functions call the same `jkpof:...` loot-table IDs, now supplied by this content mod.

To build a shareable mod, install `cargo-horizon-mod` as described in Horizon documentation, then run:

```powershell
cd .\horizon-content-mod
cargo horizon-mod build
cargo horizon-mod check .\target\horizon-mod\pillars_of_fortune.hmod
```

The output is `target/horizon-mod/pillars_of_fortune.hmod`.

## Scope and known gap

This bridge handles the custom `jkpof` loot tables and the item tags they reference. It does **not** yet port advancement-triggered damage detection. That needs a separate scoreboard/function rewrite, and exact damage-source attribution cannot be preserved by a simple health poll. The compatibility layer should preserve death handling first, then add best-effort damage categories for the events Pillars actually uses.

The content mod must be enabled in Horizon for custom loot calls to work. The datapack by itself is not enough.
