scoreboard players set #pool lookout.var 8
function lookout:news/pick
execute if score #pick lookout.var matches 0 run data modify storage lookout:news msg set value "The town is glad you are here."
execute if score #pick lookout.var matches 1 run data modify storage lookout:news msg set value "You have been a help lately."
execute if score #pick lookout.var matches 2 run data modify storage lookout:news msg set value "Come by the square. You are welcome."
execute if score #pick lookout.var matches 3 run data modify storage lookout:news msg set value "The crops feel safer with you around."
execute if score #pick lookout.var matches 4 run data modify storage lookout:news msg set value "I set aside a loaf, if you are hungry."
execute if score #pick lookout.var matches 5 run data modify storage lookout:news msg set value "Folks speak kindly of you at the well."
execute if score #pick lookout.var matches 6 run data modify storage lookout:news msg set value "The bell sounds better when you visit."
execute if score #pick lookout.var matches 7 run data modify storage lookout:news msg set value "Sit a while. The lane is quiet."
data modify storage lookout:news color set value "green"
scoreboard players set #tone lookout.var 2
function lookout:news/speak with storage lookout:news
