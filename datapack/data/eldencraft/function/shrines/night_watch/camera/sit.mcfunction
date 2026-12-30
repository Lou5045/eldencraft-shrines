# Runs at the camera marker. The hidden seat is what makes sneak work as the exit
execute unless entity @e[type=minecraft:item_display,tag=ec.nw.seat,distance=..1] run summon minecraft:item_display ~ ~0.6 ~ {Tags:["ec.nw.part","ec.nw.seat"]}
tp @s @e[type=minecraft:marker,tag=ec.nw.cam,distance=..1,limit=1,sort=nearest]
ride @s mount @e[type=minecraft:item_display,tag=ec.nw.seat,distance=..1,limit=1,sort=nearest]
