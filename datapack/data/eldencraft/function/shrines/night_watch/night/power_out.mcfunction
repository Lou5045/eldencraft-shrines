# Doors open, everything goes dark, and it comes some time in the next 5 to 13 seconds
scoreboard players set #state ec.nw 2
scoreboard players set #song ec.nw 0
function eldencraft:shrines/night_watch/foxy/hide
function eldencraft:shrines/night_watch/camera/close_all
function eldencraft:shrines/night_watch/door/north_open
function eldencraft:shrines/night_watch/door/south_open
function eldencraft:shrines/night_watch/door/north_lever_up
function eldencraft:shrines/night_watch/door/south_lever_up
function eldencraft:shrines/night_watch/light/north_off
function eldencraft:shrines/night_watch/light/south_off
effect give @a[tag=ec.nw.playing,distance=..64] minecraft:darkness 15 0 true
execute store result score #end ec.nw run random value 100..260
execute as @a[tag=ec.nw.playing,distance=..64] at @s run playsound minecraft:block.beacon.deactivate master @s ~ ~ ~ 1 0.5
title @a[tag=ec.nw.playing,distance=..64] actionbar {"text":"The power is out.","color":"red"}
