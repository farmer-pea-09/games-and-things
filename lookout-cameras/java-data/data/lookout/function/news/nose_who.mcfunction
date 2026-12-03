execute if score @s lookout.fedcd matches 1.. run return 0
data modify storage lookout:news who set from entity @s UUID
execute store success score #diff lookout.var run data modify storage lookout:news who set from storage lookout:news threw
execute unless score #diff lookout.var matches 0 run return 0
scoreboard players set #fedok lookout.var 1
scoreboard players set @s lookout.fedcd 10
tag @s add lookout.feeder
