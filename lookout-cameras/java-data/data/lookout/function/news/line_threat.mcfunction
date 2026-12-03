scoreboard players set #pool lookout.var 8
function lookout:news/pick
execute if score #pick lookout.var matches 0 run data modify storage lookout:news msg set value "Something hostile is close."
execute if score #pick lookout.var matches 1 run data modify storage lookout:news msg set value "Get under a roof. I hear trouble."
execute if score #pick lookout.var matches 2 run data modify storage lookout:news msg set value "Do not wander. The lane is not safe."
execute if score #pick lookout.var matches 3 run data modify storage lookout:news msg set value "Someone should ring the bell."
execute if score #pick lookout.var matches 4 run data modify storage lookout:news msg set value "Stay near the lanterns."
execute if score #pick lookout.var matches 5 run data modify storage lookout:news msg set value "I saw a shape moving past the crops."
execute if score #pick lookout.var matches 6 run data modify storage lookout:news msg set value "Shut the doors until it leaves."
execute if score #pick lookout.var matches 7 run data modify storage lookout:news msg set value "Keep your eyes on the path."
data modify storage lookout:news color set value "red"
scoreboard players set #tone lookout.var 1
function lookout:news/speak with storage lookout:news
