scoreboard players add #end ec.nw 1
execute if score #end ec.nw matches 1 run title @a[tag=ec.nw.playing,distance=..64] title {"text":"j","font":"eldencraft:night_watch","color":"white"}
execute if score #end ec.nw matches 4 run title @a[tag=ec.nw.playing,distance=..64] title {"text":"k","font":"eldencraft:night_watch","color":"white"}
execute if score #end ec.nw matches 7 run title @a[tag=ec.nw.playing,distance=..64] title {"text":"j","font":"eldencraft:night_watch","color":"white"}
execute if score #end ec.nw matches 10 run title @a[tag=ec.nw.playing,distance=..64] title {"text":"k","font":"eldencraft:night_watch","color":"white"}
execute if score #end ec.nw matches 13 run title @a[tag=ec.nw.playing,distance=..64] title {"text":"j","font":"eldencraft:night_watch","color":"white"}
execute if score #end ec.nw matches 16 run title @a[tag=ec.nw.playing,distance=..64] title {"text":"k","font":"eldencraft:night_watch","color":"white"}
execute if score #end ec.nw matches 19 run title @a[tag=ec.nw.playing,distance=..64] title {"text":"j","font":"eldencraft:night_watch","color":"white"}
execute if score #end ec.nw matches 22 run title @a[tag=ec.nw.playing,distance=..64] title {"text":"k","font":"eldencraft:night_watch","color":"white"}
execute if score #end ec.nw matches 25 run function eldencraft:shrines/night_watch/jumpscare/over
execute if score #end ec.nw matches 40.. run function eldencraft:shrines/night_watch/night/reset
