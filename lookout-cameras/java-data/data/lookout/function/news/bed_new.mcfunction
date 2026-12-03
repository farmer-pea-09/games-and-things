scoreboard players set #door lookout.var 0
function lookout:news/find_door
execute if score #door lookout.var matches 1.. if entity @e[type=minecraft:villager,tag=!lookout.guide,distance=..24] run function lookout:news/house
execute if score #door lookout.var matches 1.. if entity @e[type=minecraft:villager,tag=!lookout.guide,distance=..24] run return 0
summon minecraft:marker ~ ~ ~ {Tags:["lookout.pending"]}
scoreboard players set @n[type=minecraft:marker,tag=lookout.pending,distance=..1] lookout.cool 1200
