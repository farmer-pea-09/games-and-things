scoreboard players set #nosed lookout.var 1
effect give @s minecraft:instant_health 1 10 true
playsound minecraft:entity.sheep.shear neutral @a ~ ~ ~ 0.8 1.3
particle minecraft:poof ~ ~1.6 ~ 0.15 0.2 0.15 0 8
execute if entity @s[tag=lookout.nonose] run data modify storage lookout:news msg set value "I have no nose left."
execute if entity @s[tag=lookout.nonose] run data modify storage lookout:news color set value "gray"
execute if entity @s[tag=lookout.nonose] run scoreboard players set #tone lookout.var 1
execute if entity @s[tag=lookout.nonose] as @a[tag=lookout.snipper,limit=1] at @s run function lookout:news/speak with storage lookout:news
execute if entity @s[tag=lookout.nonose] run return 0
tag @s add lookout.nonose
function lookout:news/give_nose
execute store result score #pick lookout.var run time query gametime
scoreboard players set #pool lookout.var 4
scoreboard players operation #pick lookout.var %= #pool lookout.var
execute if score #pick lookout.var matches 0 run data modify storage lookout:news msg set value "Hey! That was my nose."
execute if score #pick lookout.var matches 1 run data modify storage lookout:news msg set value "Careful with that. I use it."
execute if score #pick lookout.var matches 2 run data modify storage lookout:news msg set value "The shears were a surprise."
execute if score #pick lookout.var matches 3 run data modify storage lookout:news msg set value "I would like that back after you are done."
data modify storage lookout:news color set value "gold"
scoreboard players set #tone lookout.var 1
execute as @a[tag=lookout.snipper,limit=1] at @s run function lookout:news/speak with storage lookout:news
