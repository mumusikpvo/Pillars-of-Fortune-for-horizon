scoreboard players set #clock pof_timer 0
function pof:roll_all
execute store result score #event pof_roll run random value 1..4
execute if score #event pof_roll matches 1 run function pof:event/speed
execute if score #event pof_roll matches 2 run function pof:event/slow
execute if score #event pof_roll matches 3 run function pof:event/glow
execute if score #event pof_roll matches 4 run function pof:event/feast
