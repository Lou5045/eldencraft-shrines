# Out of the seat means the player sneaked or logged off
scoreboard players set #riding ec.nw 0
execute on vehicle if entity @s[tag=ec.nw.seat] run scoreboard players set #riding ec.nw 1
execute if score @s ec.left matches 1.. run scoreboard players set #riding ec.nw 0
execute if score #riding ec.nw matches 0 run function eldencraft:shrines/night_watch/camera/exit
execute if entity @s[tag=ec.nw.viewer] run function eldencraft:shrines/night_watch/camera/watch
