# If the last damage source was a player with a Pillars player id, retain kill attribution.
execute if score @s jkpof.id matches 1.. run scoreboard players operation @a[tag=jkpof_damage_poll] jkpof.damage.source.now = @s jkpof.id
