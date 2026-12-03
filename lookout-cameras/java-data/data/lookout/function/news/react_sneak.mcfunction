execute if entity @s[tag=lookout.snktalk] run return 0
execute unless score @s lookout.snk > @s lookout.snkw run return 0
execute unless predicate {"type":"minecraft:entity_properties","entity":"this","predicate":{"flags":{"is_sneaking":true}}} run return 0
data modify storage lookout:news msg set value "You are walking like a cat."
data modify storage lookout:news color set value "gray"
scoreboard players set #tone lookout.var 0
function lookout:news/react_blurt
tag @s add lookout.snktalk
return 1
