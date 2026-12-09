scoreboard players set #pool lookout.var 4
function lookout:news/pick
execute if score #pick lookout.var matches 0 run data modify storage lookout:news msg set value "I can smell the oven from here."
execute if score #pick lookout.var matches 1 run data modify storage lookout:news msg set value "Did you bring the hot slice?"
execute if score #pick lookout.var matches 2 run data modify storage lookout:news msg set value "I am waiting on the step."
execute if score #pick lookout.var matches 3 run data modify storage lookout:news msg set value "Please do not let it cool."
data modify storage lookout:news color set value "gold"
scoreboard players set #tone lookout.var 2
function lookout:news/speak with storage lookout:news
