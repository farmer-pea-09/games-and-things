scoreboard players set #shop lookout.var 0
execute if score #shop lookout.var matches 0 positioned ~46 ~-1 ~-28 run function lookout:shop/try
execute if score #shop lookout.var matches 0 positioned ~-48 ~-1 ~26 run function lookout:shop/try
execute if score #shop lookout.var matches 0 positioned ~24 ~-1 ~46 run function lookout:shop/try
execute if score #shop lookout.var matches 0 positioned ~-22 ~-1 ~-48 run function lookout:shop/try
execute if score #shop lookout.var matches 0 positioned ~52 ~-1 ~12 run function lookout:shop/build
