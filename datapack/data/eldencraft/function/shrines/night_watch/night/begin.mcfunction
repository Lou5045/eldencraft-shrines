function eldencraft:shrines/night_watch/night/reset
function eldencraft:shrines/night_watch/settings
# Everyone standing in the office plays
execute positioned ~-4.5 ~ ~-3.5 run tag @a[dx=7,dy=2,dz=6,gamemode=!spectator] add ec.nw.playing
# Everyone else inside the building is brought to the office and plays too
tp @a[tag=ec.inside,tag=!ec.nw.playing,gamemode=!spectator,distance=..64] @e[type=minecraft:marker,tag=ec.nw.chair,distance=..64,limit=1,sort=nearest]
tag @a[tag=ec.inside,gamemode=!spectator,distance=..64] add ec.nw.playing
tag @a[tag=ec.nw.playing,distance=..64] add ec.playing
scoreboard players set #state ec.nw 1
function eldencraft:shrines/night_watch/prompt/hide
function eldencraft:shrines/night_watch/door/north_open
function eldencraft:shrines/night_watch/door/south_open
execute store result score #cave ec.nw run random value 25..50
title @a[tag=ec.nw.playing,distance=..64] times 10 50 20
title @a[tag=ec.nw.playing,distance=..64] title {"text":"12 AM","color":"gold"}
title @a[tag=ec.nw.playing,distance=..64] subtitle {"text":"Survive until 6 AM","color":"gray"}
execute as @a[tag=ec.nw.playing,distance=..64] at @s run playsound minecraft:block.bell.use master @s ~ ~ ~ 1 0.6
