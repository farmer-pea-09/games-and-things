execute if entity @s[tag=!lookout.reactin] run function lookout:news/react_sync
tag @s add lookout.reactin
execute if score @s lookout.news matches 1.. run function lookout:news/react_sync
execute if score @s lookout.news matches 1.. run return 0
execute unless entity @e[type=minecraft:villager,tag=!lookout.guide,distance=..8] run function lookout:news/react_sync
execute unless entity @e[type=minecraft:villager,tag=!lookout.guide,distance=..8] run return 0
function lookout:news/react_scan
function lookout:news/react_sync
