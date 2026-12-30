execute if entity @s[tag=ec.nw.south] run playsound minecraft:entity.zombie.attack_iron_door hostile @a ~-0.5 ~1 ~4 0.8 0.6
execute if entity @s[tag=ec.nw.north] run playsound minecraft:entity.zombie.attack_iron_door hostile @a ~-0.5 ~1 ~-4 0.8 0.6
scoreboard players set @s ec.nw.spot 0
function eldencraft:shrines/night_watch/monster/place
