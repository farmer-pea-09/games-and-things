scoreboard players set #pool lookout.var 16
function lookout:news/pick
execute if score #pick lookout.var matches 0 run data modify storage lookout:news msg set value "The wheat is coming in thick this week."
execute if score #pick lookout.var matches 1 run data modify storage lookout:news msg set value "Someone left the bell rope swinging."
execute if score #pick lookout.var matches 2 run data modify storage lookout:news msg set value "I saw a cat asleep on the bakery roof."
execute if score #pick lookout.var matches 3 run data modify storage lookout:news msg set value "The well water tastes like stone today."
execute if score #pick lookout.var matches 4 run data modify storage lookout:news msg set value "Mind the seedlings along the lane."
execute if score #pick lookout.var matches 5 run data modify storage lookout:news msg set value "Market day is louder than the bell."
execute if score #pick lookout.var matches 6 run data modify storage lookout:news msg set value "My boots are still muddy from the path."
execute if score #pick lookout.var matches 7 run data modify storage lookout:news msg set value "The lantern by the square keeps flickering."
execute if score #pick lookout.var matches 8 run data modify storage lookout:news msg set value "A chicken got into the books again."
execute if score #pick lookout.var matches 9 run data modify storage lookout:news msg set value "The compost pile is warm and busy."
execute if score #pick lookout.var matches 10 run data modify storage lookout:news msg set value "I traded two emeralds for a warm loaf."
execute if score #pick lookout.var matches 11 run data modify storage lookout:news msg set value "Night comes early behind the hills."
execute if score #pick lookout.var matches 12 run data modify storage lookout:news msg set value "The north road needs fresh gravel."
execute if score #pick lookout.var matches 13 run data modify storage lookout:news msg set value "Shut the doors once the sun drops."
execute if score #pick lookout.var matches 14 run data modify storage lookout:news msg set value "That cloud looks a bit like a pumpkin."
execute if score #pick lookout.var matches 15 run data modify storage lookout:news msg set value "There is a free seat by the well."
data modify storage lookout:news color set value "yellow"
scoreboard players set #tone lookout.var 0
function lookout:news/speak with storage lookout:news
