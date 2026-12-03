execute unless entity @e[type=minecraft:marker,tag=lookout.sprout,distance=..4] run tellraw @s {"text":"No planted seed is close enough to water.","color":"gray"}
execute unless entity @e[type=minecraft:marker,tag=lookout.sprout,distance=..4] run return 0
execute as @n[type=minecraft:marker,tag=lookout.sprout,distance=..4] at @s run function lookout:grow/water_one
