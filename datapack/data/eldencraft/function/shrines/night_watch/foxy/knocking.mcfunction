# The door was closed: three knocks, then it leaves
scoreboard players add #foxy_time ec.nw 1
execute if score #foxy_time ec.nw matches 1 run playsound minecraft:entity.zombie.attack_iron_door hostile @a ~-0.5 ~1 ~-4 0.9 0.8
execute if score #foxy_time ec.nw matches 9 run playsound minecraft:entity.zombie.attack_iron_door hostile @a ~-0.5 ~1 ~-4 0.9 0.8
execute if score #foxy_time ec.nw matches 17 run playsound minecraft:entity.zombie.attack_iron_door hostile @a ~-0.5 ~1 ~-4 0.9 0.7
execute if score #foxy_time ec.nw matches 30.. run function eldencraft:shrines/night_watch/foxy/hide
