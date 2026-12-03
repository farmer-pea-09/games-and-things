scoreboard players set #pool lookout.var 8
function lookout:news/pick
execute if score #pick lookout.var matches 0 run data modify storage lookout:news msg set value "Is that a nose on your face?"
execute if score #pick lookout.var matches 1 run data modify storage lookout:news msg set value "That nose belongs to somebody."
execute if score #pick lookout.var matches 2 run data modify storage lookout:news msg set value "You smell a bit like one of us."
execute if score #pick lookout.var matches 3 run data modify storage lookout:news msg set value "Please do not sneeze in the market."
execute if score #pick lookout.var matches 4 run data modify storage lookout:news msg set value "It sits a little big on you."
execute if score #pick lookout.var matches 5 run data modify storage lookout:news msg set value "Were the shears out again?"
execute if score #pick lookout.var matches 6 run data modify storage lookout:news msg set value "Walk carefully. That nose has opinions."
execute if score #pick lookout.var matches 7 run data modify storage lookout:news msg set value "The baker says you smell like wheat."
data modify storage lookout:news color set value "gold"
scoreboard players set #tone lookout.var 0
function lookout:news/speak with storage lookout:news
