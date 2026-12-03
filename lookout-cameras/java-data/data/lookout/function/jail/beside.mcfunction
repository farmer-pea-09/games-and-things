scoreboard players operation #keep lookout.var = #built lookout.var
scoreboard players set #built lookout.var 0
execute unless entity @e[tag=lookout.jail,distance=..80] positioned ~34 ~ ~10 run function lookout:jail/try
execute if score #built lookout.var matches 0 unless entity @e[tag=lookout.jail,distance=..80] positioned ~-42 ~ ~-8 run function lookout:jail/try
execute if score #built lookout.var matches 0 unless entity @e[tag=lookout.jail,distance=..80] positioned ~10 ~ ~36 run function lookout:jail/try
execute if score #built lookout.var matches 0 unless entity @e[tag=lookout.jail,distance=..80] positioned ~ ~ ~-40 run function lookout:jail/try
scoreboard players operation #built lookout.var = #keep lookout.var
