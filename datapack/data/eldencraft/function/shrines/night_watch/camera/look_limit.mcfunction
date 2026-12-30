# How far the player has turned from the camera's own angle. Too far: snap back to center
execute store result score #yaw ec.nw run data get entity @s Rotation[0]
execute store result score #pitch ec.nw run data get entity @s Rotation[1]
execute at @s store result score #cam_yaw ec.nw run data get entity @e[type=minecraft:marker,tag=ec.nw.cam,distance=..2,limit=1,sort=nearest] Rotation[0]
execute at @s store result score #cam_pitch ec.nw run data get entity @e[type=minecraft:marker,tag=ec.nw.cam,distance=..2,limit=1,sort=nearest] Rotation[1]
scoreboard players operation #yaw ec.nw -= #cam_yaw ec.nw
scoreboard players add #yaw ec.nw 180
scoreboard players operation #yaw ec.nw %= #full_turn ec.nw
scoreboard players remove #yaw ec.nw 180
scoreboard players operation #pitch ec.nw -= #cam_pitch ec.nw
scoreboard players set #too_far ec.nw 0
execute if score #yaw ec.nw > #look_yaw ec.nw run scoreboard players set #too_far ec.nw 1
execute if score #pitch ec.nw > #look_pitch ec.nw run scoreboard players set #too_far ec.nw 1
scoreboard players operation #yaw ec.nw *= #minus ec.nw
scoreboard players operation #pitch ec.nw *= #minus ec.nw
execute if score #yaw ec.nw > #look_yaw ec.nw run scoreboard players set #too_far ec.nw 1
execute if score #pitch ec.nw > #look_pitch ec.nw run scoreboard players set #too_far ec.nw 1
execute if score #too_far ec.nw matches 1 run function eldencraft:shrines/night_watch/camera/recenter
