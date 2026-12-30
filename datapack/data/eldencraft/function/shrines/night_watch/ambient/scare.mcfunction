# One short sound, from behind the player
scoreboard players operation #quiet ec.nw = #quiet_gap ec.nw
execute store result score #pick ec.nw run random value 1..8
execute if score #pick ec.nw matches 1 as @a[tag=ec.nw.playing,distance=..64] at @s run playsound minecraft:entity.warden.sniff ambient @s ^3 ^ ^-4 0.7 0.6
execute if score #pick ec.nw matches 2 as @a[tag=ec.nw.playing,distance=..64] at @s run playsound minecraft:entity.phantom.ambient ambient @s ^3 ^ ^-4 0.5 0.5
execute if score #pick ec.nw matches 3 as @a[tag=ec.nw.playing,distance=..64] at @s run playsound minecraft:entity.vex.ambient ambient @s ^3 ^ ^-4 0.5 0.5
execute if score #pick ec.nw matches 4 as @a[tag=ec.nw.playing,distance=..64] at @s run playsound minecraft:block.chain.step ambient @s ^3 ^ ^-4 1 0.5
execute if score #pick ec.nw matches 5 as @a[tag=ec.nw.playing,distance=..64] at @s run playsound minecraft:entity.zombie.attack_wooden_door ambient @s ^3 ^ ^-4 0.35 0.5
execute if score #pick ec.nw matches 6 as @a[tag=ec.nw.playing,distance=..64] at @s run playsound minecraft:block.sculk_shrieker.shriek ambient @s ^3 ^ ^-4 0.35 0.6
execute if score #pick ec.nw matches 7 as @a[tag=ec.nw.playing,distance=..64] at @s run playsound minecraft:block.trial_spawner.ambient_ominous ambient @s ^3 ^ ^-4 0.8 0.6
execute if score #pick ec.nw matches 8 as @a[tag=ec.nw.playing,distance=..64] at @s run playsound minecraft:entity.allay.ambient_without_item ambient @s ^3 ^ ^-4 0.6 0.5
