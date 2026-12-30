execute if score #foxy_time ec.nw matches 1..10 run tp @s ~ ~ ~0.3 0 0
execute if score #foxy_time ec.nw matches 7 at @s run tp @s ~ ~-1 ~
execute if score #foxy_time ec.nw matches 11..78 run tp @s ~-0.25 ~ ~ 90 0
execute if score #foxy_time ec.nw matches 79..86 run tp @s ~ ~ ~0.25 0 0
scoreboard players operation #beat ec.nw = #foxy_time ec.nw
scoreboard players operation #beat ec.nw %= #four ec.nw
execute if score #beat ec.nw matches 0 at @s run playsound minecraft:entity.iron_golem.step hostile @a ~ ~ ~ 2 1.3
