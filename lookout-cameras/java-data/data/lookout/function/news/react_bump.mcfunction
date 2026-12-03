execute if entity @s[tag=lookout.bumptalk] run return 0
execute unless entity @e[type=minecraft:villager,tag=!lookout.guide,distance=..0.8] run return 0
data modify storage lookout:news msg set value "Give me a little room on the path."
data modify storage lookout:news color set value "gold"
scoreboard players set #tone lookout.var 1
function lookout:news/react_blurt
tag @s add lookout.bumptalk
return 1
