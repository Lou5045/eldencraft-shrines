# No camera in the kitchen. You only know something is in there if you hear it
execute unless entity @e[type=minecraft:armor_stand,tag=ec.nw.south,scores={ec.nw.spot=2},distance=..64] run scoreboard players set #kitchen ec.nw 0
execute unless entity @e[type=minecraft:armor_stand,tag=ec.nw.south,scores={ec.nw.spot=2},distance=..64] run scoreboard players set #song ec.nw 0
execute if entity @e[type=minecraft:armor_stand,tag=ec.nw.south,scores={ec.nw.spot=2},distance=..64] run scoreboard players add #kitchen ec.nw 1
execute if score #kitchen ec.nw = #kitchen_wait ec.nw run function eldencraft:shrines/night_watch/kitchen/maybe_play
execute if score #song ec.nw matches 1.. run function eldencraft:shrines/night_watch/kitchen/song
