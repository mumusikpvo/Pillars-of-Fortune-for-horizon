execute if score #running pof_roll matches 1 run scoreboard players add #clock pof_timer 1
execute if score #running pof_roll matches 1 if score #clock pof_timer matches 600 run function pof:roll_all
execute if score #running pof_roll matches 1 if score #clock pof_timer matches 600 run scoreboard players set #clock pof_timer 0
