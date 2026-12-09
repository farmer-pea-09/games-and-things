data remove entity @s NoAI
data remove entity @s Offers
execute unless entity @e[type=minecraft:marker,tag=lookout.shop,distance=..20] at @e[type=minecraft:marker,tag=lookout.spot] if score @n[type=minecraft:marker,tag=lookout.spot,distance=..0.6] lookout.type = @s lookout.type run tp @s ~ ~ ~
