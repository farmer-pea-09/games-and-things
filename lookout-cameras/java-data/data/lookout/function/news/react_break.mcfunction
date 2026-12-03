advancement revoke @s only lookout:react_break
execute unless function lookout:news/react_ready run return 0
execute if entity @e[type=minecraft:villager,nbt={HurtTime:10s},distance=..6] run return 0
scoreboard players add @s lookout.chat 1
scoreboard players operation #pick lookout.var = @s lookout.chat
scoreboard players set #pool lookout.var 2
scoreboard players operation #pick lookout.var %= #pool lookout.var
execute if score #pick lookout.var matches 0 run data modify storage lookout:news msg set value "That block was sitting there too long."
execute if score #pick lookout.var matches 1 run data modify storage lookout:news msg set value "I was still using that spot."
data modify storage lookout:news color set value "gold"
scoreboard players set #tone lookout.var 0
function lookout:news/react_blurt
