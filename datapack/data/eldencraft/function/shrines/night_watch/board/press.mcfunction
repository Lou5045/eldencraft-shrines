# A blackboard was clicked. Waiting: start the night. Night: open the cameras
execute if score #state ec.nw matches 1 on target if entity @s[tag=ec.nw.playing] run function eldencraft:shrines/night_watch/camera/request
execute if score #state ec.nw matches 0 run function eldencraft:shrines/night_watch/night/begin
data remove entity @s interaction
