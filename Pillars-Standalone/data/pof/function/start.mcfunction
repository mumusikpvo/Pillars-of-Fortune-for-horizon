# WARNING: run only in a NEW, EMPTY test world. The arena is built around world origin.
scoreboard players set #running pof_roll 1
scoreboard players set #clock pof_timer 0
scoreboard players set @a pof_lives 3
gamemode adventure @a
effect clear @a
time set day
weather clear
gamerule doImmediateRespawn true
gamerule fallDamage true
fill -24 60 -24 24 110 24 air
fill -24 60 -24 24 60 24 barrier
# Central spawn platform
fill -3 80 -3 3 80 3 gold_block
fill -2 81 -2 2 81 2 sea_lantern
# Eight raised pillars with solid stems
fill -13 61 -1 -11 82 1 iron_block
fill 11 61 -1 13 84 1 iron_block
fill -1 61 -13 1 86 -11 iron_block
fill -1 61 11 1 88 13 iron_block
fill -13 61 -13 -11 83 -11 copper_block
fill 11 61 -13 13 85 -11 copper_block
fill -13 61 11 -11 87 13 copper_block
fill 11 61 11 13 89 13 copper_block
tp @a 0 82 0
gamemode survival @a
title @a title {"text":"PILLARS OF FORTUNE","color":"gold","bold":true}
title @a subtitle {"text":"Standalone Horizon edition","color":"yellow"}
tellraw @a {"text":"Arena ready! Random loot every 30 seconds. /function pof:stop to stop.","color":"green"}
function pof:roll_all
