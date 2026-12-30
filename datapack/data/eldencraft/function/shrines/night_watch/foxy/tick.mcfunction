# #foxy: 0 behind the closed curtain, 1 curtain open, 2 running, 3 knocking
scoreboard players set #watching ec.nw 0
execute if score #cam ec.nw matches 6 if entity @a[tag=ec.nw.viewer,distance=..64] run scoreboard players set #watching ec.nw 1
scoreboard players operation #foxy_now ec.nw = #foxy ec.nw
execute if score #foxy_now ec.nw matches 0 run function eldencraft:shrines/night_watch/foxy/hidden
execute if score #foxy_now ec.nw matches 1 run function eldencraft:shrines/night_watch/foxy/peeking
execute if score #foxy_now ec.nw matches 2 run function eldencraft:shrines/night_watch/foxy/running
execute if score #foxy_now ec.nw matches 3 run function eldencraft:shrines/night_watch/foxy/knocking
