scoreboard players set @s pof_joined 1
scoreboard players set @s pof_lives 3
scoreboard players operation @s pof_deaths_seen = @s pof_deaths
execute if score #running pof_roll matches 1 run tp @s 0 82 0
execute if score #running pof_roll matches 1 run gamemode adventure @s
execute if score #running pof_roll matches 1 run function pof:roll
