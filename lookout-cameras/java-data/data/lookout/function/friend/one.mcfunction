execute unless data storage lookout:tmp pals[0] run return 0
execute if score #friend lookout.var matches 1 run return 0
data modify storage lookout:tmp try set from entity @s UUID
execute store success score #diff lookout.var run data modify storage lookout:tmp try set from storage lookout:tmp pals[0]
execute if score #diff lookout.var matches 0 run scoreboard players set #friend lookout.var 1
data remove storage lookout:tmp pals[0]
function lookout:friend/one
