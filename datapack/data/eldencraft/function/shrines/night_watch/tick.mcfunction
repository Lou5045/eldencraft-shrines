# Runs as the shrine marker, 20 times a second, only while someone is inside
# #state: 0 waiting, 1 night, 2 power out, 3 caught
execute if score #button ec.nw matches 0 if block ~3 ~1 ~-1 #minecraft:buttons[powered=true] run function eldencraft:shrines/night_watch/camera/button
execute store success score #button ec.nw if block ~3 ~1 ~-1 #minecraft:buttons[powered=true]
execute as @a[tag=ec.nw.viewer,distance=..64] run function eldencraft:shrines/night_watch/camera/tick
execute as @a[scores={ec.nw.static=1..},distance=..64] run function eldencraft:shrines/night_watch/static/tick
# The players were moved out of the building: end the night even if someone else is still inside
execute if score #state ec.nw matches 1..2 unless entity @a[tag=ec.nw.playing,distance=..34] run function eldencraft:shrines/night_watch/night/nobody_left
execute if score #state ec.nw matches 0 run function eldencraft:shrines/night_watch/prompt/tick
execute if score #state ec.nw matches 1 run function eldencraft:shrines/night_watch/door/check
execute if score #state ec.nw matches 1 run function eldencraft:shrines/night_watch/light/check
execute if score #state ec.nw matches 1..2 run function eldencraft:shrines/night_watch/night/tick
execute if score #state ec.nw matches 3 run function eldencraft:shrines/night_watch/jumpscare/tick
