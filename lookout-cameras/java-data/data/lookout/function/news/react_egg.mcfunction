execute if entity @s[tag=lookout.eggtalk] run return 0
execute unless items entity @s weapon.mainhand minecraft:egg run return 0
data modify storage lookout:news msg set value "That egg belongs to a chicken, not to us."
data modify storage lookout:news color set value "yellow"
scoreboard players set #tone lookout.var 0
function lookout:news/react_blurt
tag @s add lookout.eggtalk
return 1
