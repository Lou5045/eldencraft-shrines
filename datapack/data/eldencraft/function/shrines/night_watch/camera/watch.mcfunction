effect give @s minecraft:resistance 2 4 true
execute store result score #slot ec.nw run data get entity @s SelectedItemSlot
execute if score #slot ec.nw matches 0..5 unless score #slot ec.nw = @s ec.nw.slot run function eldencraft:shrines/night_watch/camera/switch
scoreboard players operation @s ec.nw.slot = #slot ec.nw
execute if score #cam ec.nw matches 1 run title @s actionbar [{"text": "CAM 1  SOUTH HALL", "color": "green", "bold": true}, {"text": "   |   Keys 1 to 6 switch   |   Sneak to leave", "color": "gray", "bold": false}]
execute if score #cam ec.nw matches 2 run title @s actionbar [{"text": "CAM 2  NORTH HALL", "color": "green", "bold": true}, {"text": "   |   Keys 1 to 6 switch   |   Sneak to leave", "color": "gray", "bold": false}]
execute if score #cam ec.nw matches 3 run title @s actionbar [{"text": "CAM 3  CLOSET", "color": "green", "bold": true}, {"text": "   |   Keys 1 to 6 switch   |   Sneak to leave", "color": "gray", "bold": false}]
execute if score #cam ec.nw matches 4 run title @s actionbar [{"text": "CAM 4  STAGE", "color": "green", "bold": true}, {"text": "   |   Keys 1 to 6 switch   |   Sneak to leave", "color": "gray", "bold": false}]
execute if score #cam ec.nw matches 5 run title @s actionbar [{"text": "CAM 5  PARTY ROOM", "color": "green", "bold": true}, {"text": "   |   Keys 1 to 6 switch   |   Sneak to leave", "color": "gray", "bold": false}]
execute if score #cam ec.nw matches 6 run title @s actionbar [{"text": "CAM 6  BACK ROOM", "color": "green", "bold": true}, {"text": "   |   Keys 1 to 6 switch   |   Sneak to leave", "color": "gray", "bold": false}]
