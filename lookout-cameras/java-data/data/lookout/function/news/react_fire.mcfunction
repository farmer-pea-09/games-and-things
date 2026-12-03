execute as @e[type=minecraft:villager,tag=!lookout.guide,tag=!lookout.onfire,distance=..8] if predicate {"type":"minecraft:entity_properties","entity":"this","predicate":{"flags":{"is_on_fire":true}}} run tag @s add lookout.burntalk
execute unless entity @e[type=minecraft:villager,tag=lookout.burntalk,distance=..8] run return 0
data modify storage lookout:news msg set value "Fire. Someone bring water."
data modify storage lookout:news color set value "red"
scoreboard players set #tone lookout.var 1
function lookout:news/react_blurt
tag @e[type=minecraft:villager,tag=lookout.burntalk,distance=..8] add lookout.onfire
tag @e[type=minecraft:villager,tag=lookout.burntalk,distance=..8] remove lookout.burntalk
return 1
