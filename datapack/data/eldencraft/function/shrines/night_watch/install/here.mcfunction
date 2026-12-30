scoreboard players set #found ec.nw 1
# Safe to run again: clears the old parts first
kill @e[tag=ec.nw.part,distance=..64]

# The shrine itself. x y z is the corner of the building, dx dy dz is its size
summon minecraft:marker ~ ~ ~ {Tags:["ec.nw.part","ec.shrine","ec.nw.anchor"],Rotation:[0f,0f],data:{id:"night_watch",x:-5.5d,y:-1.0d,z:-16.5d,dx:35,dy:5,dz:32}}
# Where players return to after the cameras
summon minecraft:marker ~ ~ ~ {Tags:["ec.nw.part","ec.nw.chair"],Rotation:[-90f,5f]}

# Animatronic spots, one per amethyst block. The amethyst is hidden while installed
setblock ~15 ~ ~12 minecraft:air
setblock ~17 ~ ~7 minecraft:air
setblock ~3 ~ ~7 minecraft:air
setblock ~21 ~ ~-12 minecraft:air
setblock ~13 ~ ~-10 minecraft:air
setblock ~3 ~ ~-7 minecraft:air
setblock ~28 ~1 ~-1 minecraft:air
summon minecraft:marker ~28 ~1 ~-1 {Tags:["ec.nw.part","ec.nw.south0"],Rotation:[90f,0f]}
summon minecraft:marker ~15 ~ ~12 {Tags:["ec.nw.part","ec.nw.south1"],Rotation:[-34f,0f]}
summon minecraft:marker ~17 ~ ~7 {Tags:["ec.nw.part","ec.nw.south2"],Rotation:[90f,0f]}
summon minecraft:marker ~3 ~ ~7 {Tags:["ec.nw.part","ec.nw.south3"],Rotation:[180f,0f]}
summon minecraft:marker ~28 ~1 ~1 {Tags:["ec.nw.part","ec.nw.north0"],Rotation:[90f,0f]}
summon minecraft:marker ~21 ~ ~-12 {Tags:["ec.nw.part","ec.nw.north1"],Rotation:[180f,0f]}
summon minecraft:marker ~13 ~ ~-10 {Tags:["ec.nw.part","ec.nw.north2"],Rotation:[180f,0f]}
summon minecraft:marker ~3 ~ ~-7 {Tags:["ec.nw.part","ec.nw.north3"],Rotation:[0f,0f]}

# Cameras, one per glass block. The glass is hidden while installed
setblock ~-4 ~2 ~7 minecraft:air
setblock ~-4 ~3 ~7 minecraft:air
setblock ~-4 ~3 ~-7 minecraft:air
setblock ~13 ~3 ~-11 minecraft:air
setblock ~16 ~2 ~-6 minecraft:air
setblock ~16 ~3 ~-6 minecraft:air
setblock ~17 ~2 ~15 minecraft:air
setblock ~17 ~3 ~15 minecraft:air
setblock ~21 ~2 ~-15 minecraft:air
setblock ~21 ~3 ~-15 minecraft:air
# 1 South hall
summon minecraft:marker ~-4 ~1.53 ~7 {Tags:["ec.nw.part","ec.nw.cam","ec.nw.cam1"],Rotation:[-90f,10f]}
# 2 North hall
summon minecraft:marker ~-4 ~1.53 ~-7 {Tags:["ec.nw.part","ec.nw.cam","ec.nw.cam2"],Rotation:[-90f,10f]}
# 3 Closet
summon minecraft:marker ~13 ~1.53 ~-11 {Tags:["ec.nw.part","ec.nw.cam","ec.nw.cam3"],Rotation:[0f,50f]}
# 4 Stage
summon minecraft:marker ~16 ~1.53 ~-6 {Tags:["ec.nw.part","ec.nw.cam","ec.nw.cam4"],Rotation:[-64f,6f]}
# 5 Party room
summon minecraft:marker ~17 ~1.53 ~15 {Tags:["ec.nw.part","ec.nw.cam","ec.nw.cam5"],Rotation:[146f,24f]}
# 6 Back room
summon minecraft:marker ~21 ~1.53 ~-15 {Tags:["ec.nw.part","ec.nw.cam","ec.nw.cam6"],Rotation:[0f,28f]}

# Clickable area over both blackboards
summon minecraft:interaction ~3 ~1 ~0.5 {Tags:["ec.nw.part","ec.nw.board"],width:2.1f,height:1.05f,response:1b}

# Stand-in animatronics. Swap these two for the real models later
summon minecraft:armor_stand ~28 ~1 ~ {Tags:["ec.nw.part","ec.nw.monster","ec.nw.south"],Invulnerable:1b,NoGravity:1b,NoBasePlate:1b,ShowArms:1b,DisabledSlots:4144959,ArmorItems:[{id:"minecraft:leather_boots",count:1,components:{"minecraft:dyed_color":{rgb:1315860}}},{id:"minecraft:leather_leggings",count:1,components:{"minecraft:dyed_color":{rgb:1315860}}},{id:"minecraft:leather_chestplate",count:1,components:{"minecraft:dyed_color":{rgb:1315860}}},{id:"minecraft:carved_pumpkin",count:1}],Pose:{LeftArm:[-80f,10f,0f],RightArm:[-80f,-10f,0f],Head:[8f,0f,12f]}}
summon minecraft:armor_stand ~28 ~1 ~ {Tags:["ec.nw.part","ec.nw.monster","ec.nw.north"],Invulnerable:1b,NoGravity:1b,NoBasePlate:1b,ShowArms:1b,DisabledSlots:4144959,ArmorItems:[{id:"minecraft:leather_boots",count:1,components:{"minecraft:dyed_color":{rgb:5245200}}},{id:"minecraft:leather_leggings",count:1,components:{"minecraft:dyed_color":{rgb:5245200}}},{id:"minecraft:leather_chestplate",count:1,components:{"minecraft:dyed_color":{rgb:5245200}}},{id:"minecraft:wither_skeleton_skull",count:1}],Pose:{LeftArm:[-80f,10f,0f],RightArm:[-80f,-10f,0f],Head:[8f,0f,12f]}}

function eldencraft:shrines/night_watch/night/reset
tellraw @a[distance=..64] {"text":"Night Watch installed. Click a blackboard to start the night.","color":"gold"}
