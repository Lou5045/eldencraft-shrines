scoreboard players operation #power ec.nw -= #cost_base ec.nw
execute if score #door_north ec.nw matches 1 run scoreboard players operation #power ec.nw -= #cost_door ec.nw
execute if score #door_south ec.nw matches 1 run scoreboard players operation #power ec.nw -= #cost_door ec.nw
execute if score #light_north ec.nw matches 1.. run scoreboard players operation #power ec.nw -= #cost_light ec.nw
execute if score #light_south ec.nw matches 1.. run scoreboard players operation #power ec.nw -= #cost_light ec.nw
execute if entity @a[tag=ec.nw.viewer,distance=..64] run scoreboard players operation #power ec.nw -= #cost_camera ec.nw
execute if score #power ec.nw matches ..200 run bossbar set eldencraft:night_watch color red
execute store result bossbar eldencraft:night_watch value run scoreboard players get #power ec.nw
