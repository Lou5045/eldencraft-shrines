# Outside the window. Footsteps on that side. The light shows it
scoreboard players operation @s ec.nw.timer = #wait_window ec.nw
execute if entity @s[tag=ec.nw.south] run playsound minecraft:entity.ravager.step hostile @a[tag=!ec.nw.viewer] ~3 ~1 ~5 1 0.5
execute if entity @s[tag=ec.nw.north] run playsound minecraft:entity.ravager.step hostile @a[tag=!ec.nw.viewer] ~3 ~1 ~-5 1 0.8
execute as @a[tag=ec.nw.viewer,distance=..64] at @s run playsound minecraft:entity.ravager.step hostile @s ~ ~ ~ 0.4 0.6
