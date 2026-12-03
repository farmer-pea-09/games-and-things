execute if score #beddone lookout.var matches 1.. run return 0
execute if entity @e[type=minecraft:marker,tag=lookout.home,distance=..1.2] run scoreboard players set #beddone lookout.var 1
execute if entity @e[type=minecraft:marker,tag=lookout.seenbed,distance=..1.2] run scoreboard players set #beddone lookout.var 1
execute if entity @e[type=minecraft:marker,tag=lookout.pending,distance=..1.2] run scoreboard players set #beddone lookout.var 1
execute if score #beddone lookout.var matches 1.. run return 0
scoreboard players set #beddone lookout.var 1
function lookout:news/bed_new
