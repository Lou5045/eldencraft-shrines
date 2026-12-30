execute store result score #roll ec.nw run random value 1..100
execute if score #quiet ec.nw matches 0 if score #roll ec.nw <= #scare_chance ec.nw run function eldencraft:shrines/night_watch/ambient/scare
