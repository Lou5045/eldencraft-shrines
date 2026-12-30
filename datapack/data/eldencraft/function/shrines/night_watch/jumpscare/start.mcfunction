scoreboard players set #state ec.nw 3
scoreboard players set #song ec.nw 0
scoreboard players set #end ec.nw 0
function eldencraft:shrines/night_watch/camera/close_all
effect clear @a[tag=ec.nw.playing,distance=..64] minecraft:darkness
title @a[tag=ec.nw.playing,distance=..64] actionbar ""
title @a[tag=ec.nw.playing,distance=..64] times 0 10 0
execute as @a[tag=ec.nw.playing,distance=..64] at @s run playsound minecraft:entity.ravager.roar master @s ~ ~ ~ 1 0.6
execute as @a[tag=ec.nw.playing,distance=..64] at @s run playsound minecraft:entity.ghast.scream master @s ~ ~ ~ 1 0.5
