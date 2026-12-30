# Each installed shrine is one invisible marker. Its data says which shrine it is and how big it is
execute as @e[type=minecraft:marker,tag=ec.shrine] at @s run function eldencraft:engine/shrine
# A player who was in a shrine and is now nowhere near one: clean them up
execute as @a[tag=ec.playing] at @s unless entity @e[type=minecraft:marker,tag=ec.shrine,distance=..64] run function eldencraft:engine/player_left
