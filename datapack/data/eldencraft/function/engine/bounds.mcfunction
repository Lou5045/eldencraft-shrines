$execute positioned ~$(x) ~$(y) ~$(z) if entity @a[dx=$(dx),dy=$(dy),dz=$(dz),gamemode=!spectator] run tag @a[dx=$(dx),dy=$(dy),dz=$(dz),gamemode=!spectator] add ec.inside
execute if entity @a[tag=ec.inside,distance=..64] run scoreboard players set #inside ec.engine 1
