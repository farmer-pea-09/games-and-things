scoreboard players set #fedok lookout.var 0
data modify storage lookout:news threw set from entity @s Thrower
execute as @a[distance=..10,gamemode=!spectator] run function lookout:news/feed_who
execute unless score #fedok lookout.var matches 1 run return 0
execute store result score #count lookout.var run data get entity @s Item.count
scoreboard players remove #count lookout.var 1
execute if score #count lookout.var matches ..0 run kill @s
execute if score #count lookout.var matches 1.. store result entity @s Item.count int 1 run scoreboard players get #count lookout.var
execute as @a[tag=lookout.feeder,limit=1] at @s run function lookout:news/fed_say
tag @a[tag=lookout.feeder] remove lookout.feeder
