scoreboard players set #spot lookout.var 0
execute if score #spot lookout.var matches 0 positioned ~1 ~-1 ~-6 run function lookout:oven/spot
execute if score #spot lookout.var matches 0 positioned ~8 ~-1 ~-4 run function lookout:oven/spot
execute if score #spot lookout.var matches 0 positioned ~-6 ~-1 ~-4 run function lookout:oven/spot
execute if score #spot lookout.var matches 0 positioned ~1 ~-1 ~-8 run function lookout:oven/spot
execute if score #spot lookout.var matches 0 positioned ~1 ~-1 ~-4 run function lookout:oven/force
