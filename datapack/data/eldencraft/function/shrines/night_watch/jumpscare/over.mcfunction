title @a[tag=ec.nw.playing,distance=..64] times 0 50 15
title @a[tag=ec.nw.playing,distance=..64] title {"text":"It got in","color":"dark_red"}
execute if score #how ec.nw matches 1 run tellraw @a[tag=ec.nw.playing,distance=..64] {"text":"You lost: the left door was open. Press the camera button to try again.","color":"red"}
execute if score #how ec.nw matches 2 run tellraw @a[tag=ec.nw.playing,distance=..64] {"text":"You lost: the right door was open. Press the camera button to try again.","color":"red"}
execute if score #how ec.nw matches 4 run tellraw @a[tag=ec.nw.playing,distance=..64] {"text":"You lost: it ran down the left hallway. Check camera 5 often to keep it behind the curtain, or close the left door when you hear it running.","color":"red"}
execute if score #how ec.nw matches 3 run tellraw @a[tag=ec.nw.playing,distance=..64] {"text":"You lost: the power ran out. Press the camera button to try again.","color":"red"}
execute if score #hour ec.nw matches 0 run title @a[tag=ec.nw.playing,distance=..64] subtitle {"text":"You lasted until 12 AM","color":"gray"}
execute if score #hour ec.nw matches 1 run title @a[tag=ec.nw.playing,distance=..64] subtitle {"text":"You lasted until 1 AM","color":"gray"}
execute if score #hour ec.nw matches 2 run title @a[tag=ec.nw.playing,distance=..64] subtitle {"text":"You lasted until 2 AM","color":"gray"}
execute if score #hour ec.nw matches 3 run title @a[tag=ec.nw.playing,distance=..64] subtitle {"text":"You lasted until 3 AM","color":"gray"}
execute if score #hour ec.nw matches 4 run title @a[tag=ec.nw.playing,distance=..64] subtitle {"text":"You lasted until 4 AM","color":"gray"}
execute if score #hour ec.nw matches 5 run title @a[tag=ec.nw.playing,distance=..64] subtitle {"text":"You lasted until 5 AM","color":"gray"}
