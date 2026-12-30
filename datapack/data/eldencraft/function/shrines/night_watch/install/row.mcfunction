scoreboard players set #col ec.nw 0
function eldencraft:shrines/night_watch/install/cell
scoreboard players add #row ec.nw 1
execute if score #found ec.nw matches 0 if score #row ec.nw matches ..10 positioned ~ ~ ~1 run function eldencraft:shrines/night_watch/install/row
