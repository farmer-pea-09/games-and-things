scoreboard players set #pool lookout.var 12
function lookout:news/pick
execute if score #pick lookout.var matches 0 run data modify storage lookout:news msg set value "The town loves you."
execute if score #pick lookout.var matches 1 run data modify storage lookout:news msg set value "This place feels like home with you here."
execute if score #pick lookout.var matches 2 run data modify storage lookout:news msg set value "Thank you for the bread."
execute if score #pick lookout.var matches 3 run data modify storage lookout:news msg set value "Stay. The town wants you here."
execute if score #pick lookout.var matches 4 run data modify storage lookout:news msg set value "Your name comes up at the well."
execute if score #pick lookout.var matches 5 run data modify storage lookout:news msg set value "The new house made the whole lane proud."
execute if score #pick lookout.var matches 6 run data modify storage lookout:news msg set value "I told the mayor you belong here."
execute if score #pick lookout.var matches 7 run data modify storage lookout:news msg set value "Fresh bread and a safe road. That is you."
execute if score #pick lookout.var matches 8 run data modify storage lookout:news msg set value "Take the sunny bench. It is yours."
execute if score #pick lookout.var matches 9 run data modify storage lookout:news msg set value "The children wave when they see you."
execute if score #pick lookout.var matches 10 run data modify storage lookout:news msg set value "We kept your seat by the bell."
execute if score #pick lookout.var matches 11 run data modify storage lookout:news msg set value "Come back before the lanterns go out."
data modify storage lookout:news color set value "gold"
scoreboard players set #tone lookout.var 2
function lookout:news/speak with storage lookout:news
