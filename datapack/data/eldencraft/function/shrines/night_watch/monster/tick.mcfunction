# Runs as each animatronic
scoreboard players remove @s ec.nw.timer 1
execute if score @s ec.nw.timer matches ..0 run function eldencraft:shrines/night_watch/monster/turn
