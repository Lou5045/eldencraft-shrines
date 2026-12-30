# Runs as a player who died, teleported or was sent away in the middle of a night
ride @s[tag=ec.nw.viewer] dismount
title @s[tag=ec.nw.viewer] reset
scoreboard players set @s ec.nw.static 0
scoreboard players set @s ec.left 0
tag @s remove ec.nw.viewer
tag @s remove ec.nw.playing
bossbar set eldencraft:night_watch players @a[tag=ec.nw.playing]
