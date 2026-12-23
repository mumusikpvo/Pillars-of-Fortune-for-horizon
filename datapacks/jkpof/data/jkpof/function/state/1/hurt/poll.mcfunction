# Fallback for datapacks whose custom hurt advancements are not loaded by Horizon.
# Damage type 0 means generic/unknown source; player attackers are recorded when the
# engine exposes the current attacker relation.
scoreboard players set @s jkpof.damage.type.now 0
scoreboard players set @s jkpof.damage.source.now 0
tag @s add jkpof_hurt
tag @s add jkpof_damage_poll
execute on attacker run function jkpof:state/1/hurt/poll/attacker
execute as @a[tag=jkpof_damage_poll] run function jkpof:state/1/hurt/sub/record
execute at @s as @e[type=arrow, distance=..3, sort=nearest, limit=1, tag=!jkpof] run function jkpof:state/1/special_item/spawn_egg/arrow/block
tag @a remove jkpof_damage_poll
