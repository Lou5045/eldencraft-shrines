# Pressing the button gives a short burst of light
execute if score #light_north ec.nw matches 0 if block ~1 ~1 ~-3 minecraft:stone_button[powered=true] run function eldencraft:shrines/night_watch/light/north_on
execute if score #light_north ec.nw matches 1.. run scoreboard players remove #light_north ec.nw 1
execute if score #light_north ec.nw matches 1 run function eldencraft:shrines/night_watch/light/north_off
execute if score #light_south ec.nw matches 0 if block ~1 ~1 ~3 minecraft:stone_button[powered=true] run function eldencraft:shrines/night_watch/light/south_on
execute if score #light_south ec.nw matches 1.. run scoreboard players remove #light_south ec.nw 1
execute if score #light_south ec.nw matches 1 run function eldencraft:shrines/night_watch/light/south_off
