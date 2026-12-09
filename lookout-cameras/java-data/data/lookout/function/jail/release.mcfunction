execute if score @s lookout.cool matches 1.. run return 0
execute unless entity @e[type=minecraft:villager,tag=lookout.inmate,distance=..12] run return 0
scoreboard players set @s lookout.cool 40
execute as @n[type=minecraft:villager,tag=lookout.inmate,distance=..12] run function lookout:jail/letgo
