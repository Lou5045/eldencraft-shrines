# Runs as the shrine marker. Works out whether anyone is inside, then calls that shrine only
scoreboard players set #inside ec.engine 0
tag @a[distance=..64] remove ec.inside
execute if entity @a[distance=..64] run function eldencraft:engine/bounds with entity @s data
execute if score #inside ec.engine matches 0 if score @s ec.active matches 1 run function eldencraft:engine/leave with entity @s data
execute if score #inside ec.engine matches 0 run scoreboard players set @s ec.active 0
execute if score #inside ec.engine matches 1 unless score @s ec.active matches 1 run function eldencraft:engine/enter with entity @s data
execute if score @s ec.active matches 1 run function eldencraft:engine/run with entity @s data
