scoreboard players set #seen ec.nw 0
function eldencraft:shrines/night_watch/monster/check_seen
scoreboard players add @s ec.nw.spot 1
function eldencraft:shrines/night_watch/monster/place
function eldencraft:shrines/night_watch/monster/check_seen
execute if score #seen ec.nw matches 1 as @a[tag=ec.nw.viewer,distance=..64] run function eldencraft:shrines/night_watch/static/start
function eldencraft:shrines/night_watch/monster/count_left
execute if score #left ec.nw matches 2.. at @s run playsound minecraft:entity.iron_golem.step hostile @a ~ ~ ~ 1.5 0.5
execute if score #left ec.nw matches 2.. run function eldencraft:shrines/night_watch/ambient/maybe_scare
execute if score #left ec.nw matches 1 run function eldencraft:shrines/night_watch/monster/at_window
execute if score #left ec.nw matches 0 run function eldencraft:shrines/night_watch/monster/at_door
