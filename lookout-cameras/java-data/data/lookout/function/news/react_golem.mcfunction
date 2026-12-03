execute unless entity @e[type=minecraft:iron_golem,nbt={HurtTime:10s},distance=..10] run return 0
data modify storage lookout:news msg set value "The iron guard has noticed you."
data modify storage lookout:news color set value "red"
scoreboard players set #tone lookout.var 1
function lookout:news/react_blurt
return 1
