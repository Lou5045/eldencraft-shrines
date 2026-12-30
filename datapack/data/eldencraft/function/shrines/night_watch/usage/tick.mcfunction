# One bar for just being on, plus one for each door, light and the cameras. More bars = power drains faster
scoreboard players set #usage ec.nw 1
execute if score #door_north ec.nw matches 1 run scoreboard players add #usage ec.nw 1
execute if score #door_south ec.nw matches 1 run scoreboard players add #usage ec.nw 1
execute if score #light_north ec.nw matches 1.. run scoreboard players add #usage ec.nw 1
execute if score #light_south ec.nw matches 1.. run scoreboard players add #usage ec.nw 1
execute if entity @a[tag=ec.nw.viewer,distance=..64] run scoreboard players add #usage ec.nw 1
execute unless score #usage ec.nw = #usage_shown ec.nw run function eldencraft:shrines/night_watch/usage/draw
scoreboard players operation #percent ec.nw = #power ec.nw
scoreboard players operation #percent ec.nw /= #ten ec.nw
title @a[tag=ec.nw.playing,tag=!ec.nw.viewer,distance=..64] actionbar [{"nbt":"usage","storage":"eldencraft:night_watch","interpret":true},{"text":"    Power ","color":"gray"},{"score":{"name":"#percent","objective":"ec.nw"},"color":"white"},{"text":"%","color":"white"}]
