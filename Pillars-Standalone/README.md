# Pillars of Fortune — Standalone Horizon 26.3

A clean-room standalone datapack prototype. It does not depend on Pillars 2, its map, or the old JKPOF function tree.

## Current prototype features
- Dedicated arena with a central spawn platform and eight raised pillars.
- Automatic start command.
- Random loot table delivered to each active player.
- A new round every 600 ticks (30 seconds).
- Random round events: speed, slow, glow, or bonus food.
- Stop command.

## Install
Copy the `Pillars-Standalone` folder into the test world `datapacks` folder, or use the ZIP artifact from Actions. Run `/reload`.

## Start and stop
- `/function pof:start`
- `/function pof:stop`

**Important:** test in a new empty world. The start function clears and rebuilds an area around coordinates 0,0. Do not run it in a world with builds there.

## Compatibility notes
Horizon supports datapack functions and function tags. This pack uses `/loot` with a namespaced loot table for random rewards. It is a prototype and still needs an in-game test on the exact Elyhorizon 26.3 build. Elimination/lives, join/leave handling, countdown UI and persistent lobby settings are not implemented yet.
