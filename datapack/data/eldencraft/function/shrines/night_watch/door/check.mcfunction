# Lever on = door closed
execute if score #door_north ec.nw matches 0 if block ~-2 ~1 ~-3 minecraft:lever[powered=true] run function eldencraft:shrines/night_watch/door/north_close
execute if score #door_north ec.nw matches 1 unless block ~-2 ~1 ~-3 minecraft:lever[powered=true] run function eldencraft:shrines/night_watch/door/north_open
execute if score #door_south ec.nw matches 0 if block ~-2 ~1 ~3 minecraft:lever[powered=true] run function eldencraft:shrines/night_watch/door/south_close
execute if score #door_south ec.nw matches 1 unless block ~-2 ~1 ~3 minecraft:lever[powered=true] run function eldencraft:shrines/night_watch/door/south_open
