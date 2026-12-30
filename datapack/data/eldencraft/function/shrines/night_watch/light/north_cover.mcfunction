# Puts the blackboards back with their drawings
setblock ~2 ~2 ~-5 minecraft:air
fill ~2 ~1 ~-4 ~3 ~2 ~-4 supplementaries:blackboard[facing=south]
data modify block ~2 ~1 ~-4 values set from storage eldencraft:night_watch boards.north_0.values
data modify block ~2 ~1 ~-4 glow set from storage eldencraft:night_watch boards.north_0.glow
data modify block ~2 ~1 ~-4 waxed set from storage eldencraft:night_watch boards.north_0.waxed
data modify block ~3 ~1 ~-4 values set from storage eldencraft:night_watch boards.north_1.values
data modify block ~3 ~1 ~-4 glow set from storage eldencraft:night_watch boards.north_1.glow
data modify block ~3 ~1 ~-4 waxed set from storage eldencraft:night_watch boards.north_1.waxed
data modify block ~2 ~2 ~-4 values set from storage eldencraft:night_watch boards.north_2.values
data modify block ~2 ~2 ~-4 glow set from storage eldencraft:night_watch boards.north_2.glow
data modify block ~2 ~2 ~-4 waxed set from storage eldencraft:night_watch boards.north_2.waxed
data modify block ~3 ~2 ~-4 values set from storage eldencraft:night_watch boards.north_3.values
data modify block ~3 ~2 ~-4 glow set from storage eldencraft:night_watch boards.north_3.glow
data modify block ~3 ~2 ~-4 waxed set from storage eldencraft:night_watch boards.north_3.waxed
