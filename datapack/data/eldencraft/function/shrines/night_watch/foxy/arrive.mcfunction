scoreboard players set #foxy_time ec.nw 0
execute if score #door_north ec.nw matches 1 run scoreboard players set #foxy ec.nw 3
execute if score #door_north ec.nw matches 1 run scoreboard players operation #power ec.nw -= #foxy_cost ec.nw
execute if score #door_north ec.nw matches 1 as @a[tag=ec.nw.playing,distance=..64] at @s run playsound minecraft:block.beacon.deactivate master @s ~ ~ ~ 0.5 1.6
execute if score #door_north ec.nw matches 0 run scoreboard players set #how ec.nw 4
execute if score #door_north ec.nw matches 0 run function eldencraft:shrines/night_watch/jumpscare/start
