scoreboard players remove #end ec.nw 1
execute if score #end ec.nw matches 70 run playsound minecraft:entity.ravager.step hostile @a[tag=ec.nw.playing,distance=..64] ~-0.5 ~1 ~5 1 0.5
execute if score #end ec.nw matches 45 run playsound minecraft:entity.ravager.step hostile @a[tag=ec.nw.playing,distance=..64] ~-0.5 ~1 ~4 1 0.5
execute if score #end ec.nw matches 20 run playsound minecraft:entity.ravager.step hostile @a[tag=ec.nw.playing,distance=..64] ~-0.5 ~1 ~2 1 0.5
execute if score #end ec.nw matches ..0 run scoreboard players set #how ec.nw 3
execute if score #end ec.nw matches ..0 run function eldencraft:shrines/night_watch/jumpscare/start
