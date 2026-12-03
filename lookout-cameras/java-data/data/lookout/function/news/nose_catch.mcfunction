scoreboard players set #fedok lookout.var 0
data modify storage lookout:news threw set from entity @s Thrower
execute as @a[distance=..10,gamemode=!spectator] run function lookout:news/nose_who
execute unless score #fedok lookout.var matches 1 run return 0
execute as @n[type=minecraft:villager,tag=lookout.nonose,distance=..3] run tag @s remove lookout.nonose
kill @s
execute store result score #pick lookout.var run time query gametime
scoreboard players set #pool lookout.var 3
scoreboard players operation #pick lookout.var %= #pool lookout.var
execute if score #pick lookout.var matches 0 run data modify storage lookout:news msg set value "You put my nose back. I can smell the bread."
execute if score #pick lookout.var matches 1 run data modify storage lookout:news msg set value "Ah. The square has a smell again."
execute if score #pick lookout.var matches 2 run data modify storage lookout:news msg set value "Thank you. My face feels finished."
data modify storage lookout:news color set value "green"
scoreboard players set #tone lookout.var 2
execute as @a[tag=lookout.feeder,limit=1] at @s run function lookout:news/speak with storage lookout:news
tag @a[tag=lookout.feeder] remove lookout.feeder
