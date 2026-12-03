scoreboard players set #pool lookout.var 8
function lookout:news/pick
execute if score #pick lookout.var matches 0 run data modify storage lookout:news msg set value "Stay back. The town is wary of you."
execute if score #pick lookout.var matches 1 run data modify storage lookout:news msg set value "We remember the last time you swung."
execute if score #pick lookout.var matches 2 run data modify storage lookout:news msg set value "Do not come any closer."
execute if score #pick lookout.var matches 3 run data modify storage lookout:news msg set value "The mayor has heard about you."
execute if score #pick lookout.var matches 4 run data modify storage lookout:news msg set value "Folks lock their doors when you pass."
execute if score #pick lookout.var matches 5 run data modify storage lookout:news msg set value "That was not a friendly visit."
execute if score #pick lookout.var matches 6 run data modify storage lookout:news msg set value "Earn the town back. Slowly."
execute if score #pick lookout.var matches 7 run data modify storage lookout:news msg set value "I have nothing to trade with you today."
data modify storage lookout:news color set value "gray"
scoreboard players set #tone lookout.var 1
function lookout:news/speak with storage lookout:news
