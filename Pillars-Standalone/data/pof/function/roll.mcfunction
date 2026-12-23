execute store result score #roll pof_roll run random value 1..8
execute if score #roll pof_roll matches 1 run give @s bread 8
execute if score #roll pof_roll matches 2 run give @s iron_ingot 12
execute if score #roll pof_roll matches 3 run give @s bow 1
execute if score #roll pof_roll matches 4 run give @s arrow 16
execute if score #roll pof_roll matches 5 run give @s golden_apple 1
execute if score #roll pof_roll matches 6 run give @s ender_pearl 2
execute if score #roll pof_roll matches 7 run give @s shield 1
execute if score #roll pof_roll matches 8 run give @s tnt 2
tellraw @s {"text":"Lucky loot received!","color":"gold"}
