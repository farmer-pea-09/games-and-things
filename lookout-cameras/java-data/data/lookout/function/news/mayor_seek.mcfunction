scoreboard players set #built lookout.var 0
execute if score #built lookout.var matches 0 positioned ~22 ~ ~ run function lookout:news/mayor_try
execute if score #built lookout.var matches 0 positioned ~-32 ~ ~ run function lookout:news/mayor_try
execute if score #built lookout.var matches 0 positioned ~ ~ ~22 run function lookout:news/mayor_try
execute if score #built lookout.var matches 0 positioned ~ ~ ~-30 run function lookout:news/mayor_try
execute if score #built lookout.var matches 0 positioned ~16 ~ ~16 run function lookout:news/mayor_try
execute if score #built lookout.var matches 0 positioned ~-30 ~ ~16 run function lookout:news/mayor_try
execute if score #built lookout.var matches 0 positioned ~16 ~ ~-30 run function lookout:news/mayor_try
execute if score #built lookout.var matches 0 positioned ~-30 ~ ~-30 run function lookout:news/mayor_try
