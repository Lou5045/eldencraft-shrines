scoreboard players set #time ec.nw 0
scoreboard players add #hour ec.nw 1
scoreboard players add @e[type=minecraft:armor_stand,tag=ec.nw.monster,distance=..64] ec.nw.level 1
execute if score #hour ec.nw matches 1 run bossbar set eldencraft:night_watch name "1 AM  -  Power"
execute if score #hour ec.nw matches 2 run bossbar set eldencraft:night_watch name "2 AM  -  Power"
execute if score #hour ec.nw matches 3 run bossbar set eldencraft:night_watch name "3 AM  -  Power"
execute if score #hour ec.nw matches 4 run bossbar set eldencraft:night_watch name "4 AM  -  Power"
execute if score #hour ec.nw matches 5 run bossbar set eldencraft:night_watch name "5 AM  -  Power"
execute as @a[tag=ec.nw.playing,distance=..64] at @s run playsound minecraft:block.bell.use master @s ~ ~ ~ 0.4 0.8
execute if score #hour ec.nw matches 6.. run function eldencraft:shrines/night_watch/night/win
