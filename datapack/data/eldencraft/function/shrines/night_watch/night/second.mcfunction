# Once a second: use power, move the clock
scoreboard players set #tick ec.nw 20
execute if score #state ec.nw matches 1 run function eldencraft:shrines/night_watch/night/use_power
bossbar set eldencraft:night_watch players @a[tag=ec.nw.playing,distance=..64]
execute if score #state ec.nw matches 1 run function eldencraft:shrines/night_watch/ambient/second
scoreboard players add #time ec.nw 1
execute if score #time ec.nw >= #hour_length ec.nw run function eldencraft:shrines/night_watch/night/hour
execute if score #state ec.nw matches 1 if score #power ec.nw matches ..0 run function eldencraft:shrines/night_watch/night/power_out
