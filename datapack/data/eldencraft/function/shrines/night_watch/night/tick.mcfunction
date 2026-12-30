scoreboard players remove #tick ec.nw 1
execute if score #tick ec.nw matches ..0 run function eldencraft:shrines/night_watch/night/second
execute if score #state ec.nw matches 1 as @e[type=minecraft:armor_stand,tag=ec.nw.monster,distance=..64] if score #state ec.nw matches 1 run function eldencraft:shrines/night_watch/monster/tick
execute if score #state ec.nw matches 2 run function eldencraft:shrines/night_watch/night/dark
execute if score #state ec.nw matches 1 run function eldencraft:shrines/night_watch/kitchen/tick
execute if score #state ec.nw matches 1 run function eldencraft:shrines/night_watch/usage/tick
execute if score #state ec.nw matches 1 run function eldencraft:shrines/night_watch/foxy/tick
