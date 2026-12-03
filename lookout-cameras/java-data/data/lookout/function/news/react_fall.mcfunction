execute as @e[type=minecraft:villager,tag=lookout.fell,distance=..24] run function lookout:news/react_fall_clear
execute as @e[type=minecraft:villager,tag=!lookout.guide,tag=!lookout.fell,distance=..8] run function lookout:news/react_fall_one
execute unless entity @e[type=minecraft:villager,tag=lookout.falltalk,distance=..8] run return 0
data modify storage lookout:news msg set value "Who left such a drop there?"
data modify storage lookout:news color set value "gold"
scoreboard players set #tone lookout.var 1
function lookout:news/react_blurt
tag @e[type=minecraft:villager,tag=lookout.falltalk,distance=..8] add lookout.fell
tag @e[type=minecraft:villager,tag=lookout.falltalk,distance=..8] remove lookout.falltalk
return 1
