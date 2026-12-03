advancement revoke @s only lookout:react_trade
execute unless function lookout:news/react_ready run return 0
scoreboard players add @s lookout.chat 1
scoreboard players operation #pick lookout.var = @s lookout.chat
scoreboard players set #pool lookout.var 3
scoreboard players operation #pick lookout.var %= #pool lookout.var
execute if score #pick lookout.var matches 0 run data modify storage lookout:news msg set value "That was a fair trade."
execute if score #pick lookout.var matches 1 run data modify storage lookout:news msg set value "I will remember this sale."
execute if score #pick lookout.var matches 2 run data modify storage lookout:news msg set value "One piece is a start. A full stack would be better."
data modify storage lookout:news color set value "green"
scoreboard players set #tone lookout.var 2
function lookout:news/react_blurt
