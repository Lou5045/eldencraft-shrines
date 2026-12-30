# The barrier is invisible. It keeps players in the office during the night
scoreboard players set #door_north ec.nw 0
fill ~-1 ~0 ~-4 ~0 ~2 ~-4 minecraft:barrier
playsound minecraft:block.iron_door.open block @a ~-0.5 ~1 ~-4 1 0.7
