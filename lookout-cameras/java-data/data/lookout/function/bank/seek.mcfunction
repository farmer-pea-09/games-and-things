scoreboard players set #bank lookout.var 0
execute if score #bank lookout.var matches 0 positioned ~16 ~-1 ~ run function lookout:bank/try
execute if score #bank lookout.var matches 0 positioned ~-18 ~-1 ~ run function lookout:bank/try
execute if score #bank lookout.var matches 0 positioned ~ ~-1 ~18 run function lookout:bank/try
execute if score #bank lookout.var matches 0 positioned ~ ~-1 ~-20 run function lookout:bank/try
execute if score #bank lookout.var matches 0 positioned ~22 ~-1 ~14 run function lookout:bank/try
execute if score #bank lookout.var matches 0 positioned ~-20 ~-1 ~-16 run function lookout:bank/try
execute if score #bank lookout.var matches 0 positioned ~14 ~-1 ~-22 run function lookout:bank/try
execute if score #bank lookout.var matches 0 positioned ~-14 ~-1 ~22 run function lookout:bank/try
execute if score #bank lookout.var matches 0 positioned ~30 ~-1 ~6 run function lookout:bank/build
