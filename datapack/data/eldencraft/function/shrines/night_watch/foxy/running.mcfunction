# Off the platform, left down the hallway, then to the left door. About 4 seconds
scoreboard players add #foxy_time ec.nw 1
execute as @e[type=minecraft:armor_stand,tag=ec.nw.foxy,distance=..64,limit=1] at @s run function eldencraft:shrines/night_watch/foxy/step
execute if score #foxy_time ec.nw matches 86.. run function eldencraft:shrines/night_watch/foxy/arrive
