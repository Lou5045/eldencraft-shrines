# Looking at camera 5 keeps it hidden
scoreboard players add #foxy_time ec.nw 1
execute if score #watching ec.nw matches 1 run scoreboard players set #foxy_time ec.nw 0
execute if score #foxy_time ec.nw >= #foxy_open ec.nw run function eldencraft:shrines/night_watch/foxy/open
