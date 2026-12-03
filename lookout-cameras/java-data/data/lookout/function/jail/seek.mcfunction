scoreboard players set #built lookout.var 0
execute if score #built lookout.var matches 0 positioned ~34 ~ ~10 run function lookout:jail/try
execute if score #built lookout.var matches 0 positioned ~-42 ~ ~-8 run function lookout:jail/try
execute if score #built lookout.var matches 0 positioned ~10 ~ ~36 run function lookout:jail/try
execute if score #built lookout.var matches 0 positioned ~-10 ~ ~-40 run function lookout:jail/try
execute if score #built lookout.var matches 0 positioned ~30 ~ ~-30 run function lookout:jail/try
execute if score #built lookout.var matches 0 positioned ~-32 ~ ~28 run function lookout:jail/try
