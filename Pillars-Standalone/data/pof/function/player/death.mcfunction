scoreboard players remove @s pof_lives 1
tellraw @s {"text":"You lost a life!","color":"red"}
execute if score @s pof_lives matches 1.. run tp @s 0 82 0
execute if score @s pof_lives matches 1.. run gamemode adventure @s
execute if score @s pof_lives matches ..0 run gamemode spectator @s
execute if score @s pof_lives matches ..0 run tellraw @s {"text":"You are eliminated! You are now a spectator.","color":"dark_red"}
