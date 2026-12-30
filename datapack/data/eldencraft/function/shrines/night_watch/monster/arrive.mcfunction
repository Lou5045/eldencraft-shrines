# At the window. You hear it on that side
scoreboard players operation @s ec.nw.timer = #patience ec.nw
execute if entity @s[tag=ec.nw.south] run playsound minecraft:entity.ravager.step hostile @a[tag=!ec.nw.viewer] ~1 ~1 ~5 1 0.5
execute if entity @s[tag=ec.nw.north] run playsound minecraft:entity.ravager.step hostile @a[tag=!ec.nw.viewer] ~1 ~1 ~-5 1 0.8
execute as @a[tag=ec.nw.viewer,distance=..64] at @s run playsound minecraft:entity.ravager.step hostile @s ~ ~ ~ 0.4 0.6
