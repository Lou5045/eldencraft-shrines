scoreboard players set #found ec.nw 1
# Safe to run again: clears the old parts first
kill @e[tag=ec.nw.part,distance=..64]

# The shrine itself. x y z is the corner of the building, dx dy dz is its size
summon minecraft:marker ~ ~ ~ {Tags:["ec.nw.part","ec.shrine","ec.nw.anchor"],Rotation:[0f,0f],data:{id:"night_watch",x:-5.5d,y:-1.0d,z:-16.5d,dx:35,dy:5,dz:32}}
# Where players return to after the cameras
summon minecraft:marker ~ ~ ~ {Tags:["ec.nw.part","ec.nw.chair"],Rotation:[-90f,5f]}

# Animatronic spots, one per amethyst block. The amethyst is hidden while installed
setblock ~28 ~1 ~-1 minecraft:air
setblock ~20 ~ ~ minecraft:air
setblock ~15 ~ ~12 minecraft:air
setblock ~11 ~ ~6 minecraft:air
setblock ~3 ~ ~5 minecraft:air
setblock ~-1 ~ ~5 minecraft:air
setblock ~22 ~ ~-14 minecraft:air
setblock ~13 ~ ~-10 minecraft:air
setblock ~3 ~ ~-5 minecraft:air
setblock ~ ~ ~-5 minecraft:air
setblock ~17 ~1 ~-10 minecraft:air
summon minecraft:marker ~28 ~1 ~-1 {Tags:["ec.nw.part","ec.nw.south0"],Rotation:[113f,0f]}
summon minecraft:marker ~20 ~ ~ {Tags:["ec.nw.part","ec.nw.south1"],Rotation:[146f,0f]}
summon minecraft:marker ~15 ~ ~12 {Tags:["ec.nw.part","ec.nw.south2"],Rotation:[180f,0f]}
summon minecraft:marker ~11 ~ ~6 {Tags:["ec.nw.part","ec.nw.south3"],Rotation:[90f,0f]}
summon minecraft:marker ~3 ~ ~5 {Tags:["ec.nw.part","ec.nw.south4"],Rotation:[180f,0f]}
summon minecraft:marker ~-1 ~ ~5 {Tags:["ec.nw.part","ec.nw.south5"],Rotation:[180f,0f]}
summon minecraft:marker ~28 ~1 ~1 {Tags:["ec.nw.part","ec.nw.north0"],Rotation:[113f,0f]}
summon minecraft:marker ~22 ~ ~-14 {Tags:["ec.nw.part","ec.nw.north1"],Rotation:[135f,0f]}
summon minecraft:marker ~13 ~ ~-10 {Tags:["ec.nw.part","ec.nw.north2"],Rotation:[180f,0f]}
summon minecraft:marker ~3 ~ ~-5 {Tags:["ec.nw.part","ec.nw.north3"],Rotation:[0f,0f]}
summon minecraft:marker ~ ~ ~-5 {Tags:["ec.nw.part","ec.nw.north4"],Rotation:[0f,0f]}
# Behind the curtain
summon minecraft:marker ~17 ~1 ~-10 {Tags:["ec.nw.part","ec.nw.foxy_home"],Rotation:[0f,0f]}

# Cameras, one per glass block. The glass is hidden while installed
setblock ~1 ~3 ~-6 minecraft:air
setblock ~7 ~3 ~6 minecraft:air
setblock ~13 ~3 ~-11 minecraft:air
setblock ~16 ~3 ~-6 minecraft:air
setblock ~21 ~1 ~-15 minecraft:air
setblock ~17 ~1 ~-6 minecraft:air
# 1 North hall
summon minecraft:marker ~1 ~1.53 ~-6 {Tags:["ec.nw.part","ec.nw.cam","ec.nw.cam1"],Rotation:[-84f,22f]}
# 2 South hall
summon minecraft:marker ~7 ~1.53 ~6 {Tags:["ec.nw.part","ec.nw.cam","ec.nw.cam2"],Rotation:[-90f,16f]}
# 3 Closet
summon minecraft:marker ~13 ~1.53 ~-11 {Tags:["ec.nw.part","ec.nw.cam","ec.nw.cam3"],Rotation:[0f,50f]}
# 4 Dining room
summon minecraft:marker ~16 ~1.53 ~-6 {Tags:["ec.nw.part","ec.nw.cam","ec.nw.cam4"],Rotation:[-64f,5f]}
# 5 Curtain
summon minecraft:marker ~17 ~-0.12 ~-6 {Tags:["ec.nw.part","ec.nw.cam","ec.nw.cam5"],Rotation:[180f,-8f]}
# 6 Back room
summon minecraft:marker ~21 ~-0.12 ~-15 {Tags:["ec.nw.part","ec.nw.cam","ec.nw.cam6"],Rotation:[-45f,2f]}

# Stand-in animatronics. Swap these three for the real models later
summon minecraft:armor_stand ~28 ~1 ~ {Tags:["ec.nw.part","ec.nw.monster","ec.nw.south"],Invulnerable:1b,NoGravity:1b,NoBasePlate:1b,ShowArms:1b,DisabledSlots:4144959,ArmorItems:[{id:"minecraft:leather_boots",count:1,components:{"minecraft:dyed_color":{rgb:1315860}}},{id:"minecraft:leather_leggings",count:1,components:{"minecraft:dyed_color":{rgb:1315860}}},{id:"minecraft:leather_chestplate",count:1,components:{"minecraft:dyed_color":{rgb:1315860}}},{id:"minecraft:carved_pumpkin",count:1}],Pose:{LeftArm:[-80f,10f,0f],RightArm:[-80f,-10f,0f],Head:[8f,0f,12f]}}
summon minecraft:armor_stand ~28 ~1 ~ {Tags:["ec.nw.part","ec.nw.monster","ec.nw.north"],Invulnerable:1b,NoGravity:1b,NoBasePlate:1b,ShowArms:1b,DisabledSlots:4144959,ArmorItems:[{id:"minecraft:leather_boots",count:1,components:{"minecraft:dyed_color":{rgb:5245200}}},{id:"minecraft:leather_leggings",count:1,components:{"minecraft:dyed_color":{rgb:5245200}}},{id:"minecraft:leather_chestplate",count:1,components:{"minecraft:dyed_color":{rgb:5245200}}},{id:"minecraft:wither_skeleton_skull",count:1}],Pose:{LeftArm:[-80f,10f,0f],RightArm:[-80f,-10f,0f],Head:[8f,0f,12f]}}
summon minecraft:armor_stand ~17 ~1 ~-10 {Tags:["ec.nw.part","ec.nw.foxy"],Invulnerable:1b,NoGravity:1b,NoBasePlate:1b,ShowArms:1b,DisabledSlots:4144959,ArmorItems:[{id:"minecraft:leather_boots",count:1,components:{"minecraft:dyed_color":{rgb:8396800}}},{id:"minecraft:leather_leggings",count:1,components:{"minecraft:dyed_color":{rgb:8396800}}},{id:"minecraft:leather_chestplate",count:1,components:{"minecraft:dyed_color":{rgb:8396800}}},{id:"minecraft:piglin_head",count:1}],Pose:{LeftArm:[-80f,10f,0f],RightArm:[-80f,-10f,0f],Head:[8f,0f,12f]}}
scoreboard players set @e[type=minecraft:armor_stand,tag=ec.nw.south,distance=..64] ec.nw.last 5
scoreboard players set @e[type=minecraft:armor_stand,tag=ec.nw.north,distance=..64] ec.nw.last 4

# Label over the camera button. Hidden during a night
summon minecraft:text_display ~2.6 ~1.85 ~-1 {Tags:["ec.nw.part","ec.nw.prompt"],billboard:"center",text:'{"text":"PRESS TO START","color":"gold"}',transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[0.5f,0.5f,0.5f],right_rotation:[0f,0f,0f,1f]}}

scoreboard players set #button ec.nw 0
function eldencraft:shrines/night_watch/night/reset
tellraw @a[distance=..64] {"text":"Night Watch installed. Press the button beside the blackboards to start the night.","color":"gold"}
