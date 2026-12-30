function eldencraft:shrines/night_watch/night/reset
setblock ~28 ~1 ~-1 minecraft:amethyst_block
setblock ~20 ~ ~ minecraft:amethyst_block
setblock ~15 ~ ~12 minecraft:amethyst_block
setblock ~11 ~ ~6 minecraft:amethyst_block
setblock ~3 ~ ~5 minecraft:amethyst_block
setblock ~-1 ~ ~5 minecraft:amethyst_block
setblock ~22 ~ ~-14 minecraft:amethyst_block
setblock ~13 ~ ~-10 minecraft:amethyst_block
setblock ~3 ~ ~-5 minecraft:amethyst_block
setblock ~ ~ ~-5 minecraft:amethyst_block
setblock ~17 ~1 ~-10 minecraft:amethyst_block
setblock ~1 ~3 ~-6 minecraft:glass
setblock ~7 ~3 ~6 minecraft:glass
setblock ~13 ~3 ~-11 minecraft:glass
setblock ~16 ~3 ~-6 minecraft:glass
setblock ~21 ~1 ~-15 minecraft:glass
setblock ~17 ~1 ~-6 minecraft:glass
fill ~-1 ~0 ~-4 ~-1 ~2 ~-4 create:scorchia_pillar[axis=y,east=true]
fill ~0 ~0 ~-4 ~0 ~2 ~-4 create:scorchia_pillar[axis=y,west=true]
fill ~-1 ~0 ~4 ~-1 ~2 ~4 create:scorchia_pillar[axis=y,east=true]
fill ~0 ~0 ~4 ~0 ~2 ~4 create:scorchia_pillar[axis=y,west=true]
kill @e[tag=ec.nw.part,distance=..64]
