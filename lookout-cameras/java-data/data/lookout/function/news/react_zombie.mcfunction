execute if entity @s[tag=lookout.zombietalk] run return 0
execute unless entity @e[type=minecraft:zombie,distance=..10] unless entity @e[type=minecraft:husk,distance=..10] unless entity @e[type=minecraft:drowned,distance=..10] unless entity @e[type=minecraft:zombie_villager,distance=..10] run return 0
data modify storage lookout:news msg set value "A zombie is too close to the lane."
data modify storage lookout:news color set value "red"
scoreboard players set #tone lookout.var 1
function lookout:news/react_blurt
tag @s add lookout.zombietalk
return 1
