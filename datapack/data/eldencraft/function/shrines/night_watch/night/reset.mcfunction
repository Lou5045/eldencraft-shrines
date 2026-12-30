# Puts the build back and waits for the next night. Doors stay open so players can walk in
scoreboard players set #state ec.nw 0
function eldencraft:shrines/night_watch/camera/close_all
effect clear @a[tag=ec.nw.playing,distance=..64] minecraft:darkness
tag @a[tag=ec.nw.playing,distance=..64] remove ec.playing
tag @a[distance=..64] remove ec.nw.playing
fill ~-1 ~0 ~-4 ~0 ~2 ~-4 minecraft:air
fill ~-1 ~0 ~4 ~0 ~2 ~4 minecraft:air
scoreboard players set #door_north ec.nw 0
scoreboard players set #door_south ec.nw 0
function eldencraft:shrines/night_watch/door/north_lever_up
function eldencraft:shrines/night_watch/door/south_lever_up
function eldencraft:shrines/night_watch/light/north_off
function eldencraft:shrines/night_watch/light/south_off
scoreboard players set #power ec.nw 1000
scoreboard players set #hour ec.nw 0
scoreboard players set #time ec.nw 0
scoreboard players set #tick ec.nw 20
scoreboard players set @e[type=minecraft:armor_stand,tag=ec.nw.monster,distance=..64] ec.nw.spot 0
scoreboard players set @e[type=minecraft:armor_stand,tag=ec.nw.monster,distance=..64] ec.nw.timer 300
scoreboard players set #song ec.nw 0
scoreboard players set #kitchen ec.nw 0
scoreboard players set #usage_shown ec.nw 0
function eldencraft:shrines/night_watch/foxy/hide
scoreboard players set #quiet ec.nw 0
scoreboard players set #prompt ec.nw 60
function eldencraft:shrines/night_watch/prompt/show
execute as @e[type=minecraft:armor_stand,tag=ec.nw.monster,distance=..64] run function eldencraft:shrines/night_watch/monster/place
bossbar set eldencraft:night_watch players
bossbar set eldencraft:night_watch value 1000
bossbar set eldencraft:night_watch color yellow
bossbar set eldencraft:night_watch name "12 AM  -  Power"
