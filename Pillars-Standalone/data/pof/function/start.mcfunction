# Standalone prototype arena. Construction is confined to a 49x49 test zone.
scoreboard players set #running pof_roll 1
scoreboard players set #clock pof_timer 0
scoreboard players set @a pof_lives 3
gamemode adventure @a
effect clear @a
time set day
weather clear
fill -24 79 -24 24 110 24 air
fill -24 79 -24 24 79 24 barrier
# Central safe starting platform
fill -3 89 -3 3 89 3 gold_block
fill -2 90 -2 2 90 2 sea_lantern
# Eight separate pillars around the hub
fill -13 89 -1 -11 89 1 iron_block
fill 11 89 -1 13 89 1 iron_block
fill -1 89 -13 1 89 -11 iron_block
fill -1 89 11 1 89 13 iron_block
fill -13 89 -13 -11 89 -11 copper_block
fill 11 89 -13 13 89 -11 copper_block
fill -13 89 11 -11 89 13 copper_block
fill 11 89 11 13 89 13 copper_block
tp @a 0 91 0
gamemode survival @a
title @a title {"text":"PILLARS OF FORTUNE","color":"gold","bold":true}
title @a subtitle {"text":"Standalone Horizon edition","color":"yellow"}
tellraw @a {"text":"Arena ready. Random loot every 30 seconds. Use /function pof:stop to stop.","color":"green"}
function pof:roll_all
