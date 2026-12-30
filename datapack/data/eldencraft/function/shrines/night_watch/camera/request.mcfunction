# One player on the cameras at a time
execute unless entity @a[tag=ec.nw.viewer] run function eldencraft:shrines/night_watch/camera/open
execute if entity @a[tag=ec.nw.viewer] unless entity @s[tag=ec.nw.viewer] run title @s actionbar {"text":"Someone is already on the cameras","color":"red"}
