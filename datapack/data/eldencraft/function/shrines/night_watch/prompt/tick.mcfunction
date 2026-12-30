# No night running: remind everyone inside how to start
scoreboard players remove #prompt ec.nw 1
execute if score #prompt ec.nw matches ..0 run title @a[tag=ec.inside,distance=..64] actionbar {"text":"Press the camera button in the office to start the night","color":"gold"}
execute if score #prompt ec.nw matches ..0 run scoreboard players set #prompt ec.nw 20
