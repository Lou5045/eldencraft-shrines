function eldencraft:shrines/night_watch/monster/count_left
scoreboard players operation #was ec.nw = #left ec.nw
scoreboard players operation @s ec.nw.timer = @s ec.nw.speed
execute store result score #roll ec.nw run random value 1..20
execute if score #was ec.nw matches 2.. if score #roll ec.nw <= @s ec.nw.level run function eldencraft:shrines/night_watch/monster/advance
execute if score #was ec.nw matches 1 run function eldencraft:shrines/night_watch/monster/advance
execute if score #was ec.nw matches 0 run function eldencraft:shrines/night_watch/monster/try_door
