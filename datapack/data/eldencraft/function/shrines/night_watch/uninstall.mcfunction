# Stand near the shrine and run this. Removes every game part and puts the amethyst, glass and doors back
execute as @a[tag=ec.nw.viewer] run function eldencraft:shrines/night_watch/player_left
execute at @e[type=minecraft:marker,tag=ec.nw.anchor,distance=..64,limit=1,sort=nearest] run function eldencraft:shrines/night_watch/uninstall/here
