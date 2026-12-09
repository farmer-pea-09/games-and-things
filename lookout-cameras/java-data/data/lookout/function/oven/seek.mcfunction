scoreboard players set #oven lookout.var 0
execute if score #oven lookout.var matches 0 positioned ~-24 ~-1 ~-8 run function lookout:oven/try
execute if score #oven lookout.var matches 0 positioned ~-28 ~-1 ~14 run function lookout:oven/try
execute if score #oven lookout.var matches 0 positioned ~26 ~-1 ~-18 run function lookout:oven/try
execute if score #oven lookout.var matches 0 positioned ~-10 ~-1 ~-26 run function lookout:oven/try
execute if score #oven lookout.var matches 0 positioned ~34 ~-1 ~-10 run function lookout:oven/try
execute if score #oven lookout.var matches 0 positioned ~-40 ~-1 ~-6 run function lookout:oven/build
