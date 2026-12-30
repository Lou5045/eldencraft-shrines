execute if block ~3 ~1 ~ supplementaries:blackboard if block ~3 ~1 ~1 supplementaries:blackboard if block ~-2 ~1 ~-3 minecraft:lever if block ~-2 ~1 ~3 minecraft:lever if block ~1 ~1 ~-3 #minecraft:buttons if block ~1 ~1 ~3 #minecraft:buttons if block ~3 ~1 ~-1 #minecraft:buttons run function eldencraft:shrines/night_watch/install/here
scoreboard players add #col ec.nw 1
execute if score #found ec.nw matches 0 if score #col ec.nw matches ..14 positioned ~1 ~ ~ run function eldencraft:shrines/night_watch/install/cell
