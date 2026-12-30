scoreboard players set #found ec.nw 0
scoreboard players set #row ec.nw 0
execute positioned ~-7 ~-1 ~-5 run function eldencraft:shrines/night_watch/install/row
scoreboard players set #row ec.nw 0
execute if score #found ec.nw matches 0 positioned ~-7 ~ ~-5 run function eldencraft:shrines/night_watch/install/row
scoreboard players set #row ec.nw 0
execute if score #found ec.nw matches 0 positioned ~-7 ~1 ~-5 run function eldencraft:shrines/night_watch/install/row
execute if score #found ec.nw matches 0 run tellraw @s {"text":"Could not find the office. Stand inside it. The build must face the same way as the blueprint, with the blackboards, levers and all three buttons in place.","color":"red"}
