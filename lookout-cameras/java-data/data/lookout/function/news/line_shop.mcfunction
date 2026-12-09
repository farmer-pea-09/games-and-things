function lookout:shop/hours
data modify storage lookout:news msg set value "The sign has the hours."
data modify storage lookout:news color set value "gold"
scoreboard players set #tone lookout.var 2
scoreboard players set #pool lookout.var 2
execute if score #open lookout.var matches 1 run scoreboard players set #pool lookout.var 4
function lookout:news/pick
execute if score #rest lookout.var matches 1 if score #pick lookout.var matches 0 run data modify storage lookout:news msg set value "Today is the rest day. We are just neighbors."
execute if score #rest lookout.var matches 1 if score #pick lookout.var matches 1 run data modify storage lookout:news msg set value "No selling today. The sign says the lane is closed."
execute if score #rest lookout.var matches 0 if score #open lookout.var matches 0 if score #stime lookout.var matches 5000..6999 if score #pick lookout.var matches 0 run data modify storage lookout:news msg set value "We are on a midday break. Come back after."
execute if score #rest lookout.var matches 0 if score #open lookout.var matches 0 if score #stime lookout.var matches 5000..6999 if score #pick lookout.var matches 1 run data modify storage lookout:news msg set value "Even sellers sit down. The sign has the hours."
execute if score #rest lookout.var matches 0 if score #open lookout.var matches 0 unless score #stime lookout.var matches 5000..6999 if score #pick lookout.var matches 0 run data modify storage lookout:news msg set value "The lane opens at sunrise."
execute if score #rest lookout.var matches 0 if score #open lookout.var matches 0 unless score #stime lookout.var matches 5000..6999 if score #pick lookout.var matches 1 run data modify storage lookout:news msg set value "The tents stay up, but the counters are shut."
execute if score #open lookout.var matches 1 if score #pick lookout.var matches 0 run data modify storage lookout:news msg set value "Press the counter button. Emeralds in, goods out."
execute if score #open lookout.var matches 1 if score #pick lookout.var matches 1 run data modify storage lookout:news msg set value "We are open from sunrise to sunset."
execute if score #open lookout.var matches 1 if score #pick lookout.var matches 2 run data modify storage lookout:news msg set value "Midday is our break. The sign says so."
execute if score #open lookout.var matches 1 if score #pick lookout.var matches 3 run data modify storage lookout:news msg set value "The rest day, the whole lane is closed."
function lookout:news/speak with storage lookout:news
