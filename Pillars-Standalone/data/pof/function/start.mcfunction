# WARNING: run only in a NEW, EMPTY test world. The arena is built around world origin.
scoreboard players set #running pof_roll 1
scoreboard players set #clock pof_timer 0
scoreboard players set @a pof_lives 3
scoreboard players set @a pof_deaths_seen 0
scoreboard players set @a pof_deaths 0
scoreboard players set @a pof_joined 1
gamemode adventure @a
effect clear @a
time set day
weather clear
gamerule doImmediateRespawn true
gamerule fallDamage true
fill -24 60 -24 24 110 24 air
fill -24 60 -24 24 60 24 barrier
fill -3 80 -3 3 80 3 gold_block
fill -2 81 -2 2 81 2 sea_lantern
fill -7 61 -1 -5 82 1 iron_block
fill 5 61 -1 7 83 1 iron_block
fill -1 61 -7 1 84 -5 iron_block
fill -1 61 5 1 85 7 iron_block
fill -7 61 -7 -5 83 -5 copper_block
fill 5 61 -7 7 84 -5 copper_block
fill -7 61 5 -5 85 7 copper_block
fill 5 61 5 7 86 7 copper_block
tp @a 0 82 0
gamemode survival @a
execute store result score #starting pof_roll if entity @a[gamemode=!spectator]
title @a title {"text":"PILLARS OF FORTUNE","color":"gold","bold":true}
title @a subtitle {"text":"Standalone Horizon edition","color":"yellow"}
tellraw @a {"text":"Arena ready! Random loot every 30 seconds. You have 3 lives. /function pof:stop to stop.","color":"green"}
function pof:roll_all
