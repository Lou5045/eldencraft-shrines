# 40 ticks = 2 seconds. Clears the black blocks outside the window so you can see the hall
scoreboard players set #light_north ec.nw 40
fill ~2 ~1 ~-5 ~3 ~2 ~-5 minecraft:light[level=15]
execute as @e[type=minecraft:armor_stand,tag=ec.nw.monster,distance=..64] if entity @s[tag=ec.nw.north] if score @s ec.nw.spot matches 3 run playsound minecraft:entity.enderman.stare hostile @a[tag=ec.nw.playing,distance=..64] ~3 ~1 ~-4 0.6 0.6
