# The button beside the blackboards. Waiting: starts the night. Night: opens the cameras for whoever pressed it
execute if score #state ec.nw matches 1 positioned ~3 ~1 ~-1 run tag @a[tag=ec.nw.playing,tag=!ec.nw.viewer,distance=..7,limit=1,sort=nearest] add ec.nw.pressed
execute as @a[tag=ec.nw.pressed,distance=..64] run function eldencraft:shrines/night_watch/camera/request
execute if score #state ec.nw matches 0 run function eldencraft:shrines/night_watch/night/begin
tag @a[tag=ec.nw.pressed] remove ec.nw.pressed
