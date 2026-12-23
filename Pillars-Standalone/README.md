# Pillars of Fortune — Standalone Horizon 26.3

A clean-room standalone datapack prototype. It does not depend on Pillars 2, its map, or the old JKPOF function tree.

## Included in this prototype
- A compact arena: central spawn pad and eight raised pillars.
- Manual game start and stop functions.
- Random loot table rewards for active players.
- New round every 600 ticks (30 seconds).
- Random round effects: speed, slowness, glowing, or bonus food.
- Three lives per player; the death-count scoreboard removes a life.
- Eliminated players become spectators.
- Basic join handling and a multiplayer winner check.

## Install
Download the ZIP artifact named Pillars-of-Fortune-Horizon-26.3 from the latest successful "Build standalone Pillars of Fortune" Actions run. Extract it into the test world's datapacks folder so that pack.mcmeta is directly inside the extracted datapack folder. Run /reload.

## Start and stop
- /function pof:start
- /function pof:stop

**Important:** use a new empty test world. The start function clears and rebuilds an area around coordinates 0,0. Do not run it in a world containing builds in that area.

## Compatibility and test status
The pack uses datapack functions, function tags, scoreboard commands, /loot with a namespaced loot table, and vanilla commands. GitHub Actions validates JSON and packages the ZIP; it does not launch Elyhorizon or prove that gameplay works. The exact Elyhorizon 26.3 in-game test is still required. This is a first playable prototype, not yet a feature-complete recreation of the original Pillars 2 map.
