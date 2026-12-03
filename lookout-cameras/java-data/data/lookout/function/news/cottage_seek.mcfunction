scoreboard players set #built lookout.var 0
execute if score #built lookout.var matches 0 positioned ~7 ~ ~ run function lookout:news/cottage_try
execute if score #built lookout.var matches 0 positioned ~-12 ~ ~ run function lookout:news/cottage_try
execute if score #built lookout.var matches 0 positioned ~ ~ ~7 run function lookout:news/cottage_try
execute if score #built lookout.var matches 0 positioned ~ ~ ~-11 run function lookout:news/cottage_try
execute if score #built lookout.var matches 0 positioned ~7 ~ ~7 run function lookout:news/cottage_try
execute if score #built lookout.var matches 0 positioned ~-12 ~ ~7 run function lookout:news/cottage_try
execute if score #built lookout.var matches 0 positioned ~7 ~ ~-11 run function lookout:news/cottage_try
execute if score #built lookout.var matches 0 positioned ~-12 ~ ~-11 run function lookout:news/cottage_try
