execute unless entity @e[type=minecraft:tnt,distance=..8] unless entity @e[type=minecraft:creeper,nbt={ignited:1b},distance=..8] run return 0
data modify storage lookout:news msg set value "The blast threw the blocks around."
data modify storage lookout:news color set value "red"
scoreboard players set #tone lookout.var 1
function lookout:news/react_blurt
return 1
