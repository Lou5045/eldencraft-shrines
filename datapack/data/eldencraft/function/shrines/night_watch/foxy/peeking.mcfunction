# Watch it for a moment and it goes back. Keep ignoring it and it runs
execute if score #watching ec.nw matches 0 run scoreboard players add #foxy_time ec.nw 1
execute if score #watching ec.nw matches 0 run scoreboard players set #foxy_seen ec.nw 0
execute if score #watching ec.nw matches 1 run scoreboard players add #foxy_seen ec.nw 1
execute if score #foxy_seen ec.nw >= #foxy_calm ec.nw as @a[tag=ec.nw.viewer,distance=..64] run function eldencraft:shrines/night_watch/static/start
execute if score #foxy_seen ec.nw >= #foxy_calm ec.nw run function eldencraft:shrines/night_watch/foxy/hide
execute if score #foxy_time ec.nw >= #foxy_run ec.nw run function eldencraft:shrines/night_watch/foxy/start_run
