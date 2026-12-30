scoreboard players set #foxy ec.nw 1
scoreboard players set #foxy_time ec.nw 0
scoreboard players set #foxy_seen ec.nw 0
setblock ~16 ~1 ~-8 another_furniture:purple_curtain[facing=north,horizontal=right,open=true,vertical=down]
setblock ~16 ~2 ~-8 another_furniture:purple_curtain[facing=north,horizontal=right,open=true,vertical=up]
setblock ~17 ~1 ~-8 another_furniture:purple_curtain[facing=north,horizontal=middle,open=true,vertical=down]
setblock ~17 ~2 ~-8 another_furniture:purple_curtain[facing=north,horizontal=middle,open=true,vertical=up]
setblock ~18 ~1 ~-8 another_furniture:purple_curtain[facing=north,horizontal=left,open=true,vertical=down]
setblock ~18 ~2 ~-8 another_furniture:purple_curtain[facing=north,horizontal=left,open=true,vertical=up]
playsound minecraft:block.wool.break hostile @a ~17 ~1 ~-8 1 0.5
