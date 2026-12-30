tag @s add ec.nw.viewer
scoreboard players set @s ec.left 0
execute store result score @s ec.nw.slot run data get entity @s SelectedItemSlot
execute unless score #cam ec.nw matches 1..6 run scoreboard players set #cam ec.nw 4
execute if score @s ec.nw.slot matches 0..5 run scoreboard players operation #cam ec.nw = @s ec.nw.slot
execute if score @s ec.nw.slot matches 0..5 run scoreboard players add #cam ec.nw 1
function eldencraft:shrines/night_watch/camera/show
