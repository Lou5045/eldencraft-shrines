execute if score @s ec.left matches 1.. on vehicle if entity @s[tag=ec.nw.seat] run kill @s
scoreboard players set @s ec.left 0
ride @s dismount
tag @s remove ec.nw.viewer
tp @s @e[type=minecraft:marker,tag=ec.nw.chair,distance=..64,limit=1,sort=nearest]
title @s actionbar ""
function eldencraft:shrines/night_watch/static/start
