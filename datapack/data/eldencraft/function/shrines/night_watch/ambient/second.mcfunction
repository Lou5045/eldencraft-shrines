# Once a second during a night. A cave sound every 35 to 80 seconds
execute if score #quiet ec.nw matches 1.. run scoreboard players remove #quiet ec.nw 1
scoreboard players remove #cave ec.nw 1
execute if score #cave ec.nw matches ..0 if score #quiet ec.nw matches 0 run function eldencraft:shrines/night_watch/ambient/cave
