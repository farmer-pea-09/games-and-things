scoreboard players operation #keep lookout.var = #built lookout.var
scoreboard players set #built lookout.var 0
execute unless entity @e[tag=lookout.yard,distance=..80] positioned ~18 ~ ~ run function lookout:news/orphan_try
execute if score #built lookout.var matches 0 unless entity @e[tag=lookout.yard,distance=..80] positioned ~-26 ~ ~ run function lookout:news/orphan_try
execute if score #built lookout.var matches 0 unless entity @e[tag=lookout.yard,distance=..80] positioned ~ ~ ~18 run function lookout:news/orphan_try
execute if score #built lookout.var matches 0 unless entity @e[tag=lookout.yard,distance=..80] positioned ~ ~ ~-22 run function lookout:news/orphan_try
scoreboard players operation #built lookout.var = #keep lookout.var
