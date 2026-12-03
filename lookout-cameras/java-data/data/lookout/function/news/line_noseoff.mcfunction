scoreboard players set #pool lookout.var 8
function lookout:news/pick
execute if score #pick lookout.var matches 0 run data modify storage lookout:news msg set value "My nose is gone."
execute if score #pick lookout.var matches 1 run data modify storage lookout:news msg set value "I cannot smell a thing."
execute if score #pick lookout.var matches 2 run data modify storage lookout:news msg set value "Drop my nose by my feet and I will wear it again."
execute if score #pick lookout.var matches 3 run data modify storage lookout:news msg set value "The wind feels strange on my face."
execute if score #pick lookout.var matches 4 run data modify storage lookout:news msg set value "The bread could burn and I would not know."
execute if score #pick lookout.var matches 5 run data modify storage lookout:news msg set value "I keep reaching for a nose that is not there."
execute if score #pick lookout.var matches 6 run data modify storage lookout:news msg set value "The square smells like nothing at all."
execute if score #pick lookout.var matches 7 run data modify storage lookout:news msg set value "Bring it back before supper."
data modify storage lookout:news color set value "yellow"
scoreboard players set #tone lookout.var 1
function lookout:news/speak with storage lookout:news
