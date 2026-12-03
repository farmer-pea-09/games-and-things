scoreboard players set #nosed lookout.var 1
execute as @n[type=minecraft:villager,tag=lookout.nonose,distance=..4] run tag @s remove lookout.nonose
item replace entity @s weapon.mainhand with minecraft:air
execute store result score #pick lookout.var run time query gametime
scoreboard players set #pool lookout.var 3
scoreboard players operation #pick lookout.var %= #pool lookout.var
execute if score #pick lookout.var matches 0 run data modify storage lookout:news msg set value "You put my nose back. I can smell the bread."
execute if score #pick lookout.var matches 1 run data modify storage lookout:news msg set value "Ah. The square has a smell again."
execute if score #pick lookout.var matches 2 run data modify storage lookout:news msg set value "Thank you. My face feels finished."
data modify storage lookout:news color set value "green"
scoreboard players set #tone lookout.var 2
function lookout:news/speak with storage lookout:news
