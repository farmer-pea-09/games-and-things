scoreboard players set #built lookout.var 0
execute if score #built lookout.var matches 0 positioned ~28 ~ ~8 run function lookout:news/orphan_try
execute if score #built lookout.var matches 0 positioned ~-38 ~ ~-6 run function lookout:news/orphan_try
execute if score #built lookout.var matches 0 positioned ~6 ~ ~30 run function lookout:news/orphan_try
execute if score #built lookout.var matches 0 positioned ~-6 ~ ~-36 run function lookout:news/orphan_try
execute if score #built lookout.var matches 0 positioned ~24 ~ ~-28 run function lookout:news/orphan_try
execute if score #built lookout.var matches 0 positioned ~-36 ~ ~22 run function lookout:news/orphan_try
