scoreboard players add @s ec.nw.static 1
execute if score @s ec.nw.static matches 3 run title @s title {"text":"b","font":"eldencraft:night_watch","color":"white"}
execute if score @s ec.nw.static matches 5 run title @s title {"text":"c","font":"eldencraft:night_watch","color":"white"}
execute if score @s ec.nw.static matches 7.. run function eldencraft:shrines/night_watch/static/end
