execute as @a[tag=ec.nw.viewer,distance=..64] run function eldencraft:shrines/night_watch/camera/exit
execute as @a[scores={ec.nw.static=1..},distance=..64] run title @s reset
scoreboard players set @a[scores={ec.nw.static=1..},distance=..64] ec.nw.static 0
