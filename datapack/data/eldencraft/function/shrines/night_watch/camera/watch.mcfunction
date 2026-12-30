effect give @s minecraft:resistance 2 4 true
# Invisible to others while on the cameras. Runs out by itself a second after leaving
effect give @s minecraft:invisibility 1 0 true
function eldencraft:shrines/night_watch/camera/look_limit
execute store result score #slot ec.nw run data get entity @s SelectedItemSlot
execute if score #slot ec.nw matches 0..5 unless score #slot ec.nw = @s ec.nw.slot run function eldencraft:shrines/night_watch/camera/switch
scoreboard players operation @s ec.nw.slot = #slot ec.nw
execute if score #cam ec.nw matches 1 run title @s actionbar [{"text": "CAM 1  NORTH HALL", "color": "green", "bold": true}, {"text": "  |  Keys 1 to 6  |  Sneak to leave  |  ", "color": "gray", "bold": false}, {"nbt": "usage", "storage": "eldencraft:night_watch", "interpret": true}]
execute if score #cam ec.nw matches 2 run title @s actionbar [{"text": "CAM 2  SOUTH HALL", "color": "green", "bold": true}, {"text": "  |  Keys 1 to 6  |  Sneak to leave  |  ", "color": "gray", "bold": false}, {"nbt": "usage", "storage": "eldencraft:night_watch", "interpret": true}]
execute if score #cam ec.nw matches 3 run title @s actionbar [{"text": "CAM 3  CLOSET", "color": "green", "bold": true}, {"text": "  |  Keys 1 to 6  |  Sneak to leave  |  ", "color": "gray", "bold": false}, {"nbt": "usage", "storage": "eldencraft:night_watch", "interpret": true}]
execute if score #cam ec.nw matches 4 run title @s actionbar [{"text": "CAM 4  DINING ROOM", "color": "green", "bold": true}, {"text": "  |  Keys 1 to 6  |  Sneak to leave  |  ", "color": "gray", "bold": false}, {"nbt": "usage", "storage": "eldencraft:night_watch", "interpret": true}]
execute if score #cam ec.nw matches 5 run title @s actionbar [{"text": "CAM 5  CURTAIN", "color": "green", "bold": true}, {"text": "  |  Keys 1 to 6  |  Sneak to leave  |  ", "color": "gray", "bold": false}, {"nbt": "usage", "storage": "eldencraft:night_watch", "interpret": true}]
execute if score #cam ec.nw matches 6 run title @s actionbar [{"text": "CAM 6  BACK ROOM", "color": "green", "bold": true}, {"text": "  |  Keys 1 to 6  |  Sneak to leave  |  ", "color": "gray", "bold": false}, {"nbt": "usage", "storage": "eldencraft:night_watch", "interpret": true}]
