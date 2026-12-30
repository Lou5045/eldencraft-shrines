# Spots are markers placed on the amethyst blocks. 0 is the stage, 3 is the office window
execute if entity @s[tag=ec.nw.south] if score @s ec.nw.spot matches 0 run tp @s @e[type=minecraft:marker,tag=ec.nw.south0,distance=..64,limit=1]
execute if entity @s[tag=ec.nw.south] if score @s ec.nw.spot matches 1 run tp @s @e[type=minecraft:marker,tag=ec.nw.south1,distance=..64,limit=1]
execute if entity @s[tag=ec.nw.south] if score @s ec.nw.spot matches 2 run tp @s @e[type=minecraft:marker,tag=ec.nw.south2,distance=..64,limit=1]
execute if entity @s[tag=ec.nw.south] if score @s ec.nw.spot matches 3 run tp @s @e[type=minecraft:marker,tag=ec.nw.south3,distance=..64,limit=1]
execute if entity @s[tag=ec.nw.north] if score @s ec.nw.spot matches 0 run tp @s @e[type=minecraft:marker,tag=ec.nw.north0,distance=..64,limit=1]
execute if entity @s[tag=ec.nw.north] if score @s ec.nw.spot matches 1 run tp @s @e[type=minecraft:marker,tag=ec.nw.north1,distance=..64,limit=1]
execute if entity @s[tag=ec.nw.north] if score @s ec.nw.spot matches 2 run tp @s @e[type=minecraft:marker,tag=ec.nw.north2,distance=..64,limit=1]
execute if entity @s[tag=ec.nw.north] if score @s ec.nw.spot matches 3 run tp @s @e[type=minecraft:marker,tag=ec.nw.north3,distance=..64,limit=1]
