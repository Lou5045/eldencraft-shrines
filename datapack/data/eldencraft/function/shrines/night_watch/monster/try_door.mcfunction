# Door closed: it bangs and goes back to the stage. Door open: it gets in
scoreboard players set #closed ec.nw 0
execute if entity @s[tag=ec.nw.south] run scoreboard players operation #closed ec.nw = #door_south ec.nw
execute if entity @s[tag=ec.nw.north] run scoreboard players operation #closed ec.nw = #door_north ec.nw
execute if score #closed ec.nw matches 1 run function eldencraft:shrines/night_watch/monster/blocked
execute if score #closed ec.nw matches 0 if entity @s[tag=ec.nw.north] run scoreboard players set #how ec.nw 1
execute if score #closed ec.nw matches 0 if entity @s[tag=ec.nw.south] run scoreboard players set #how ec.nw 2
execute if score #closed ec.nw matches 0 run function eldencraft:shrines/night_watch/jumpscare/start
