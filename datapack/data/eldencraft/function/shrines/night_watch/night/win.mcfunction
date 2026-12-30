function eldencraft:shrines/night_watch/camera/close_all
title @a[tag=ec.nw.playing,distance=..64] times 5 70 20
title @a[tag=ec.nw.playing,distance=..64] title {"text":"6 AM","color":"gold"}
title @a[tag=ec.nw.playing,distance=..64] subtitle {"text":"You survived the night","color":"yellow"}
execute as @a[tag=ec.nw.playing,distance=..64] at @s run playsound minecraft:ui.toast.challenge_complete master @s ~ ~ ~ 1 1
execute as @a[tag=ec.nw.playing,distance=..64] at @s run function eldencraft:shrines/night_watch/reward
function eldencraft:shrines/night_watch/night/reset
