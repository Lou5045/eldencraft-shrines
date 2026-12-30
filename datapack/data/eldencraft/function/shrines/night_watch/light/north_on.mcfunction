# 40 ticks = 2 seconds. Swaps the window blackboards for glass. Their drawings are saved first
scoreboard players set #light_north ec.nw 40
data modify storage eldencraft:night_watch boards.north_0 set from block ~2 ~1 ~-4
data modify storage eldencraft:night_watch boards.north_1 set from block ~3 ~1 ~-4
data modify storage eldencraft:night_watch boards.north_2 set from block ~2 ~2 ~-4
data modify storage eldencraft:night_watch boards.north_3 set from block ~3 ~2 ~-4
data modify storage eldencraft:night_watch boards.north_0.facing set value "south"
data modify storage eldencraft:night_watch boards.north_1.facing set value "south"
data modify storage eldencraft:night_watch boards.north_2.facing set value "south"
data modify storage eldencraft:night_watch boards.north_3.facing set value "south"
fill ~2 ~1 ~-4 ~3 ~2 ~-4 minecraft:glass_pane[east=true,west=true]
setblock ~2 ~2 ~-5 minecraft:light[level=15]
execute as @e[type=minecraft:armor_stand,tag=ec.nw.monster,distance=..64] if entity @s[tag=ec.nw.north] run function eldencraft:shrines/night_watch/monster/count_left
execute as @e[type=minecraft:armor_stand,tag=ec.nw.monster,distance=..64] if entity @s[tag=ec.nw.north] if score #left ec.nw matches 1 run playsound minecraft:entity.enderman.stare hostile @a[tag=ec.nw.playing,distance=..64] ~3 ~1 ~-4 0.6 0.6
