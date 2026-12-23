# Scoreboard-stat replacements for the datapack advancements using_item, used_totem and item_used_on_block.
execute if score @s jkpof.use.clock matches 1.. run function jkpof:state/using_item
execute if score @s jkpof.use.tnt matches 1.. run function jkpof:state/using_item
execute if score @s jkpof.use.fire_charge matches 1.. run function jkpof:state/using_item
execute if score @s jkpof.use.dragon_breath matches 1.. run function jkpof:state/using_item
execute if score @s jkpof.use.blaze_rod matches 1.. run function jkpof:state/using_item
execute if score @s jkpof.use.ender_eye matches 1.. run function jkpof:state/using_item
execute if score @s jkpof.use.glass matches 1.. run function jkpof:state/using_item
execute if score @s jkpof.use.nether_star matches 1.. run function jkpof:state/using_item
execute if score @s jkpof.use.magenta_glazed_terracotta matches 1.. run function jkpof:state/using_item
execute if score @s jkpof.use.paper matches 1.. run function jkpof:state/using_item
execute if score @s jkpof.use.command_block matches 1.. run function jkpof:state/using_item
execute if score @s jkpof.use.dead_bush matches 1.. run function jkpof:state/using_item
execute if score @s jkpof.use.enchanted_book matches 1.. run function jkpof:state/using_item
execute if score @s jkpof.use.totem_of_undying matches 1.. run function jkpof:state/1/hurt/sub/death/live
execute if score @s jkpof.use.ender_eye matches 1.. run function jkpof:state/1/special_item/ender_eye/end_portal_frame
scoreboard players reset @s jkpof.use.clock
scoreboard players reset @s jkpof.use.tnt
scoreboard players reset @s jkpof.use.fire_charge
scoreboard players reset @s jkpof.use.dragon_breath
scoreboard players reset @s jkpof.use.blaze_rod
scoreboard players reset @s jkpof.use.ender_eye
scoreboard players reset @s jkpof.use.glass
scoreboard players reset @s jkpof.use.nether_star
scoreboard players reset @s jkpof.use.magenta_glazed_terracotta
scoreboard players reset @s jkpof.use.paper
scoreboard players reset @s jkpof.use.command_block
scoreboard players reset @s jkpof.use.dead_bush
scoreboard players reset @s jkpof.use.enchanted_book
scoreboard players reset @s jkpof.use.totem_of_undying
