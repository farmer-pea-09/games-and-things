execute at @n[type=minecraft:villager,tag=lookout.bandit] rotated ~180 0 run tp @s ~ ~0.5 ~ ~ ~
execute unless entity @e[type=minecraft:villager,tag=lookout.bandit] run kill @s
