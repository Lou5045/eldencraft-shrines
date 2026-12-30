scoreboard players set #foxy_time ec.nw 0
execute if score #door_north ec.nw matches 1 run scoreboard players set #foxy ec.nw 3
execute if score #door_north ec.nw matches 0 run scoreboard players set #how ec.nw 4
execute if score #door_north ec.nw matches 0 run function eldencraft:shrines/night_watch/jumpscare/start
