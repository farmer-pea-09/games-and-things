execute if score @s lookout.news matches 1.. run return 0
execute unless entity @e[type=minecraft:villager,tag=!lookout.guide,distance=..8] run return 0
return 1
