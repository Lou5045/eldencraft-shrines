scoreboard players set @s ec.nw.static 0
execute unless entity @s[tag=ec.nw.viewer] run title @s reset
execute if entity @s[tag=ec.nw.viewer] run title @s times 0 72000 0
execute if entity @s[tag=ec.nw.viewer] run title @s title {"text":"o","font":"eldencraft:night_watch","color":"white"}
