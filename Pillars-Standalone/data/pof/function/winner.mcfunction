scoreboard players set #running pof_roll 0
tellraw @a [{"text":"WINNER: ","color":"gold","bold":true},{"selector":"@a[gamemode=!spectator]"}]
title @a title {"text":"VICTORY!","color":"gold","bold":true}
gamemode spectator @a
