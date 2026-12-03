execute if score @s lookout.fedcd matches 1.. run return 0
data modify storage lookout:news who set from entity @s UUID
execute store success score #diff lookout.var run data modify storage lookout:news who set from storage lookout:news threw
execute unless score #diff lookout.var matches 0 run return 0
scoreboard players set #fedok lookout.var 1
scoreboard players add @s lookout.fed 1
scoreboard players add @s lookout.rep 1
execute if score @s lookout.rep matches 9.. run scoreboard players set @s lookout.rep 8
scoreboard players set @s lookout.fedcd 20
tag @s add lookout.feeder
