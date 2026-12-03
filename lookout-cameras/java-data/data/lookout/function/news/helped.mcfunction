scoreboard players operation @s lookout.knew = @s lookout.kills
execute unless entity @e[type=minecraft:villager,tag=!lookout.guide,distance=..16] run return 0
scoreboard players add @s lookout.rep 1
execute if score @s lookout.rep matches 8.. run scoreboard players set @s lookout.rep 8
scoreboard players set @s lookout.news 120
execute store result score #pick lookout.var run time query gametime
scoreboard players set #pool lookout.var 4
scoreboard players operation #pick lookout.var %= #pool lookout.var
execute if score #pick lookout.var matches 0 run data modify storage lookout:news msg set value "You kept the monsters away. Thank you."
execute if score #pick lookout.var matches 1 run data modify storage lookout:news msg set value "The crops can rest. You handled it."
execute if score #pick lookout.var matches 2 run data modify storage lookout:news msg set value "That was brave. The town noticed."
execute if score #pick lookout.var matches 3 run data modify storage lookout:news msg set value "I can open my door again. Thank you."
data modify storage lookout:news color set value "green"
scoreboard players set #tone lookout.var 2
function lookout:news/speak with storage lookout:news
