execute unless entity @e[type=minecraft:villager,tag=!lookout.guide,distance=..24] run return 0
scoreboard players set #door lookout.var 0
function lookout:news/find_door
execute unless score #door lookout.var matches 1.. run return 0
execute as @p[distance=..24,gamemode=!spectator] run function lookout:news/house
