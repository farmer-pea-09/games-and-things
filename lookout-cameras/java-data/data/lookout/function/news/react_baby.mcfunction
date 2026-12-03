execute as @e[type=minecraft:villager,tag=!lookout.guide,tag=!lookout.greeted,distance=..6] run function lookout:news/react_baby_one
execute unless entity @e[type=minecraft:villager,tag=lookout.babytalk,distance=..6] run return 0
data modify storage lookout:news msg set value "My feet are small, but I can still follow the lane."
data modify storage lookout:news color set value "aqua"
scoreboard players set #tone lookout.var 0
function lookout:news/react_blurt
tag @e[type=minecraft:villager,tag=lookout.babytalk,distance=..6] add lookout.greeted
tag @e[type=minecraft:villager,tag=lookout.babytalk,distance=..6] remove lookout.babytalk
return 1
