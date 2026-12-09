scoreboard players set #pool lookout.var 6
function lookout:news/pick
execute if score #pick lookout.var matches 0 run data modify storage lookout:news msg set value "The oven is hot. Take an order at the counter button."
execute if score #pick lookout.var matches 1 run data modify storage lookout:news msg set value "Wheat first. The order tells you the second thing."
execute if score #pick lookout.var matches 2 run data modify storage lookout:news msg set value "Run the slice while it is still hot."
execute if score #pick lookout.var matches 3 run data modify storage lookout:news msg set value "The red roof means you found the oven."
execute if score #pick lookout.var matches 4 run data modify storage lookout:news msg set value "The barrel has wheat, milk, mushrooms, beets, and berries."
execute if score #pick lookout.var matches 5 run data modify storage lookout:news msg set value "I will not sell a cold slice."
data modify storage lookout:news color set value "gold"
scoreboard players set #tone lookout.var 2
function lookout:news/speak with storage lookout:news
