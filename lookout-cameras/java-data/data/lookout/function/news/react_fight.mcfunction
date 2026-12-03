execute unless entity @e[type=#lookout:threat,tag=!lookout.tamed,nbt={HurtTime:10s},distance=..8] run return 0
data modify storage lookout:news msg set value "Please stop. The old fights still echo here."
data modify storage lookout:news color set value "red"
scoreboard players set #tone lookout.var 1
function lookout:news/react_blurt
return 1
