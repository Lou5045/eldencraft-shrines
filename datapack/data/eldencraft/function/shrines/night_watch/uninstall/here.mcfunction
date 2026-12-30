function eldencraft:shrines/night_watch/night/reset
setblock ~15 ~ ~12 minecraft:amethyst_block
setblock ~17 ~ ~7 minecraft:amethyst_block
setblock ~3 ~ ~7 minecraft:amethyst_block
setblock ~21 ~ ~-12 minecraft:amethyst_block
setblock ~13 ~ ~-10 minecraft:amethyst_block
setblock ~3 ~ ~-7 minecraft:amethyst_block
setblock ~28 ~1 ~-1 minecraft:amethyst_block
setblock ~-4 ~3 ~7 minecraft:glass
setblock ~-4 ~3 ~-7 minecraft:glass
setblock ~13 ~3 ~-11 minecraft:glass
setblock ~16 ~3 ~-6 minecraft:glass
setblock ~17 ~3 ~15 minecraft:glass
setblock ~21 ~3 ~-15 minecraft:glass
fill ~-1 ~0 ~-4 ~-1 ~2 ~-4 create:scorchia_pillar[axis=y,east=true]
fill ~0 ~0 ~-4 ~0 ~2 ~-4 create:scorchia_pillar[axis=y,west=true]
fill ~-1 ~0 ~4 ~-1 ~2 ~4 create:scorchia_pillar[axis=y,east=true]
fill ~0 ~0 ~4 ~0 ~2 ~4 create:scorchia_pillar[axis=y,west=true]
kill @e[tag=ec.nw.part,distance=..64]
