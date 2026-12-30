# Moves left until the door. 1 = at the window, 0 = at the door
scoreboard players operation #left ec.nw = @s ec.nw.last
scoreboard players operation #left ec.nw -= @s ec.nw.spot
