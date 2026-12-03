scoreboard players set #pool lookout.var 8
function lookout:news/pick
execute if score #pick lookout.var matches 0 run data modify storage lookout:news msg set value "What is that gadget in your hand?"
execute if score #pick lookout.var matches 1 run data modify storage lookout:news msg set value "Is that thing watching the square?"
execute if score #pick lookout.var matches 2 run data modify storage lookout:news msg set value "Your tool clicks like a beetle."
execute if score #pick lookout.var matches 3 run data modify storage lookout:news msg set value "Do not point that at the bread."
execute if score #pick lookout.var matches 4 run data modify storage lookout:news msg set value "The children keep asking for one."
execute if score #pick lookout.var matches 5 run data modify storage lookout:news msg set value "Can it see when the lanterns fail?"
execute if score #pick lookout.var matches 6 run data modify storage lookout:news msg set value "Set that down and share a loaf."
execute if score #pick lookout.var matches 7 run data modify storage lookout:news msg set value "It hums louder than the bell."
data modify storage lookout:news color set value "aqua"
scoreboard players set #tone lookout.var 0
function lookout:news/speak with storage lookout:news
