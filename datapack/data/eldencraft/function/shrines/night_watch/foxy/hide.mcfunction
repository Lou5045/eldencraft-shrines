# Back behind the closed curtain
scoreboard players set #foxy ec.nw 0
scoreboard players set #foxy_time ec.nw 0
scoreboard players set #foxy_seen ec.nw 0
tp @e[type=minecraft:armor_stand,tag=ec.nw.foxy,distance=..64,limit=1] @e[type=minecraft:marker,tag=ec.nw.foxy_home,distance=..64,limit=1]
setblock ~16 ~1 ~-8 another_furniture:purple_curtain[facing=north,horizontal=right,open=false,vertical=down]
setblock ~16 ~2 ~-8 another_furniture:purple_curtain[facing=north,horizontal=right,open=false,vertical=up]
setblock ~17 ~1 ~-8 another_furniture:purple_curtain[facing=north,horizontal=middle,open=false,vertical=down]
setblock ~17 ~2 ~-8 another_furniture:purple_curtain[facing=north,horizontal=middle,open=false,vertical=up]
setblock ~18 ~1 ~-8 another_furniture:purple_curtain[facing=north,horizontal=left,open=false,vertical=down]
setblock ~18 ~2 ~-8 another_furniture:purple_curtain[facing=north,horizontal=left,open=false,vertical=up]
