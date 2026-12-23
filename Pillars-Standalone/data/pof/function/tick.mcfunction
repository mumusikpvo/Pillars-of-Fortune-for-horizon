execute if score #running pof_roll matches 1 run scoreboard players add #clock pof_timer 1
execute if score #running pof_roll matches 1 if score #clock pof_timer matches 600 run function pof:round
execute as @a if score @s pof_deaths > @s pof_deaths_seen run function pof:player/death
execute as @a run scoreboard players operation @s pof_deaths_seen = @s pof_deaths
