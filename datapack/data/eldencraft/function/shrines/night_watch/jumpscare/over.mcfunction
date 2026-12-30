title @a[tag=ec.nw.playing,distance=..64] times 0 50 15
title @a[tag=ec.nw.playing,distance=..64] title {"text":"It got in","color":"dark_red"}
execute if score #hour ec.nw matches 0 run title @a[tag=ec.nw.playing,distance=..64] subtitle {"text":"You lasted until 12 AM","color":"gray"}
execute if score #hour ec.nw matches 1 run title @a[tag=ec.nw.playing,distance=..64] subtitle {"text":"You lasted until 1 AM","color":"gray"}
execute if score #hour ec.nw matches 2 run title @a[tag=ec.nw.playing,distance=..64] subtitle {"text":"You lasted until 2 AM","color":"gray"}
execute if score #hour ec.nw matches 3 run title @a[tag=ec.nw.playing,distance=..64] subtitle {"text":"You lasted until 3 AM","color":"gray"}
execute if score #hour ec.nw matches 4 run title @a[tag=ec.nw.playing,distance=..64] subtitle {"text":"You lasted until 4 AM","color":"gray"}
execute if score #hour ec.nw matches 5 run title @a[tag=ec.nw.playing,distance=..64] subtitle {"text":"You lasted until 5 AM","color":"gray"}
