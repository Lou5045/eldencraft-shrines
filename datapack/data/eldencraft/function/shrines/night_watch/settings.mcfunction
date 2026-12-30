# ALL DIFFICULTY NUMBERS LIVE HERE. Runs at the start of every night
# Power used per second. The bar holds 1000
scoreboard players set #cost_base ec.nw 3
scoreboard players set #cost_door ec.nw 4
scoreboard players set #cost_light ec.nw 3
scoreboard players set #cost_camera ec.nw 2
# Seconds in one hour. 6 hours to win
scoreboard players set #hour_length ec.nw 30
# Ticks an animatronic waits at the window before it tries the door. 20 = 1 second
scoreboard players set #patience ec.nw 60
# Ticks before either one can move at the start of a night
scoreboard players set @e[type=minecraft:armor_stand,tag=ec.nw.monster,distance=..64] ec.nw.timer 300
# speed = ticks between chances to move. level = chance out of 20. Both levels go up 1 every hour
scoreboard players set @e[type=minecraft:armor_stand,tag=ec.nw.south,distance=..64] ec.nw.speed 80
scoreboard players set @e[type=minecraft:armor_stand,tag=ec.nw.south,distance=..64] ec.nw.level 11
scoreboard players set @e[type=minecraft:armor_stand,tag=ec.nw.north,distance=..64] ec.nw.speed 100
scoreboard players set @e[type=minecraft:armor_stand,tag=ec.nw.north,distance=..64] ec.nw.level 10
