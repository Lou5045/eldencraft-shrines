# Is it in a room the viewer is looking at?
execute if entity @s[tag=ec.nw.south] if score @s ec.nw.spot matches 0 if score #cam ec.nw matches 4 run scoreboard players set #seen ec.nw 1
execute if entity @s[tag=ec.nw.south] if score @s ec.nw.spot matches 1 if score #cam ec.nw matches 5 run scoreboard players set #seen ec.nw 1
execute if entity @s[tag=ec.nw.south] if score @s ec.nw.spot matches 2 if score #cam ec.nw matches 1 run scoreboard players set #seen ec.nw 1
execute if entity @s[tag=ec.nw.south] if score @s ec.nw.spot matches 2 if score #cam ec.nw matches 4 run scoreboard players set #seen ec.nw 1
execute if entity @s[tag=ec.nw.south] if score @s ec.nw.spot matches 3 if score #cam ec.nw matches 1 run scoreboard players set #seen ec.nw 1
execute if entity @s[tag=ec.nw.north] if score @s ec.nw.spot matches 0 if score #cam ec.nw matches 4 run scoreboard players set #seen ec.nw 1
execute if entity @s[tag=ec.nw.north] if score @s ec.nw.spot matches 1 if score #cam ec.nw matches 6 run scoreboard players set #seen ec.nw 1
execute if entity @s[tag=ec.nw.north] if score @s ec.nw.spot matches 2 if score #cam ec.nw matches 3 run scoreboard players set #seen ec.nw 1
execute if entity @s[tag=ec.nw.north] if score @s ec.nw.spot matches 3 if score #cam ec.nw matches 2 run scoreboard players set #seen ec.nw 1
execute if entity @s[tag=ec.nw.north] if score @s ec.nw.spot matches 3 if score #cam ec.nw matches 4 run scoreboard players set #seen ec.nw 1
