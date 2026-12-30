# ALL THE NUMBERS TO TUNE LIVE HERE. Runs at the start of every night. 20 ticks = 1 second

# Power used per second. The bar holds 1000
scoreboard players set #cost_base ec.nw 3
scoreboard players set #cost_door ec.nw 4
scoreboard players set #cost_light ec.nw 3
scoreboard players set #cost_camera ec.nw 2

# Seconds in one hour. 6 hours to win
scoreboard players set #hour_length ec.nw 30

# How long nothing moves at the start, how long they stand at the window, and how long they stand at the open door
scoreboard players set @e[type=minecraft:armor_stand,tag=ec.nw.monster,distance=..64] ec.nw.timer 300
scoreboard players set #wait_window ec.nw 80
scoreboard players set #wait_door ec.nw 80

# speed = shortest time in a spot. level = chance out of 20 to move on after that. Levels go up 1 every hour
scoreboard players set @e[type=minecraft:armor_stand,tag=ec.nw.south,distance=..64] ec.nw.speed 160
scoreboard players set @e[type=minecraft:armor_stand,tag=ec.nw.south,distance=..64] ec.nw.level 12
scoreboard players set @e[type=minecraft:armor_stand,tag=ec.nw.north,distance=..64] ec.nw.speed 190
scoreboard players set @e[type=minecraft:armor_stand,tag=ec.nw.north,distance=..64] ec.nw.level 11

# The curtain, in ticks. foxy_open = not watched for this long and the curtain opens
# foxy_run = still not watched for this much longer and it runs. foxy_calm = how long to watch an open curtain to close it
scoreboard players set #foxy_open ec.nw 320
scoreboard players set #foxy_run ec.nw 200
scoreboard players set #foxy_calm ec.nw 30
# Power he takes when he knocks on a closed door. 100 = 10%
scoreboard players set #foxy_cost ec.nw 100

# Camera look limit in degrees from center
scoreboard players set #look_yaw ec.nw 35
scoreboard players set #look_pitch ec.nw 20

# Kitchen: ticks inside before the music might play, and the chance out of 100
scoreboard players set #kitchen_wait ec.nw 80
scoreboard players set #kitchen_chance ec.nw 50

# Chance out of 100 that a move comes with a creepy sound. Quiet = least seconds between any two scary sounds
scoreboard players set #scare_chance ec.nw 25
scoreboard players set #quiet_gap ec.nw 12
