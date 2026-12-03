execute as @e[type=minecraft:villager,tag=!lookout.guide,tag=!lookout.saidwet,distance=..8] at @s if block ~ ~ ~ minecraft:water run tag @s add lookout.wettalk
execute if predicate {"type":"minecraft:weather_check","raining":true} as @e[type=minecraft:villager,tag=!lookout.guide,tag=!lookout.saidwet,distance=..8] run tag @s add lookout.wettalk
execute unless entity @e[type=minecraft:villager,tag=lookout.wettalk,distance=..8] run return 0
data modify storage lookout:news msg set value "The rain is soaking my coat."
data modify storage lookout:news color set value "aqua"
scoreboard players set #tone lookout.var 1
function lookout:news/react_blurt
tag @e[type=minecraft:villager,tag=lookout.wettalk,distance=..8] add lookout.saidwet
tag @e[type=minecraft:villager,tag=lookout.wettalk,distance=..8] remove lookout.wettalk
return 1
