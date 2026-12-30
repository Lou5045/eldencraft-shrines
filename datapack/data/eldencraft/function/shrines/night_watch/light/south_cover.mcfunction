# Puts the blackboards back with their drawings
setblock ~2 ~2 ~5 minecraft:air
execute positioned ~2 ~1 ~4 run function eldencraft:shrines/night_watch/light/board with storage eldencraft:night_watch boards.south_0
execute positioned ~3 ~1 ~4 run function eldencraft:shrines/night_watch/light/board with storage eldencraft:night_watch boards.south_1
execute positioned ~2 ~2 ~4 run function eldencraft:shrines/night_watch/light/board with storage eldencraft:night_watch boards.south_2
execute positioned ~3 ~2 ~4 run function eldencraft:shrines/night_watch/light/board with storage eldencraft:night_watch boards.south_3
execute unless block ~2 ~1 ~4 supplementaries:blackboard run setblock ~2 ~1 ~4 supplementaries:blackboard[facing=north]
execute unless block ~3 ~1 ~4 supplementaries:blackboard run setblock ~3 ~1 ~4 supplementaries:blackboard[facing=north]
execute unless block ~2 ~2 ~4 supplementaries:blackboard run setblock ~2 ~2 ~4 supplementaries:blackboard[facing=north]
execute unless block ~3 ~2 ~4 supplementaries:blackboard run setblock ~3 ~2 ~4 supplementaries:blackboard[facing=north]
