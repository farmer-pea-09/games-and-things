data merge entity @s {NoAI:1b}
data remove entity @s Offers
execute at @e[type=minecraft:marker,tag=lookout.spot] if score @n[type=minecraft:marker,tag=lookout.spot,distance=..0.6] lookout.type = @s lookout.type run tp @s ~ ~ ~ 180 0
