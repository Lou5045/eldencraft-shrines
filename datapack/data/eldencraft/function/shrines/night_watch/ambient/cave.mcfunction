execute store result score #cave ec.nw run random value 35..80
scoreboard players operation #quiet ec.nw = #quiet_gap ec.nw
execute as @a[tag=ec.nw.playing,distance=..64] at @s run playsound minecraft:ambient.cave ambient @s ~ ~ ~ 0.7 0.9
