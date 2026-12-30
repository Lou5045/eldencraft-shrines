# Standing in the doorway. Last chance to close the door
scoreboard players operation @s ec.nw.timer = #wait_door ec.nw
execute if entity @s[tag=ec.nw.south] run playsound minecraft:entity.warden.nearby_closest hostile @a[tag=!ec.nw.viewer] ~-0.5 ~1 ~4 1 0.8
execute if entity @s[tag=ec.nw.north] run playsound minecraft:entity.warden.nearby_closest hostile @a[tag=!ec.nw.viewer] ~-0.5 ~1 ~-4 1 0.8
execute as @a[tag=ec.nw.viewer,distance=..64] at @s run playsound minecraft:entity.warden.nearby_closest hostile @s ~ ~ ~ 0.5 0.8
