execute store result score #alive pof_roll if entity @a[gamemode=!spectator]
execute if score #alive pof_roll matches 1 run function pof:winner
