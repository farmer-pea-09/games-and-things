scoreboard players set #ok lookout.var 0
scoreboard players set #owner lookout.var 0
scoreboard players set #friend lookout.var 0
data modify storage lookout:tmp uuid set from entity @s UUID
execute store success score #diff lookout.var run data modify storage lookout:tmp uuid set from storage lookout:tmp cur.owner
execute if score #diff lookout.var matches 0 run scoreboard players set #owner lookout.var 1
execute if score #owner lookout.var matches 0 if data storage lookout:tmp cur.friends[0] run function lookout:friend/scan
execute if score @s lookout.mode matches 0 if data storage lookout:tmp cur{public:1b} run scoreboard players set #ok lookout.var 1
execute if score @s lookout.mode matches 0 if score #owner lookout.var matches 1 run scoreboard players set #ok lookout.var 1
execute if score @s lookout.mode matches 0 if score #friend lookout.var matches 1 run scoreboard players set #ok lookout.var 1
execute if score @s lookout.mode matches 1 if score #owner lookout.var matches 1 run scoreboard players set #ok lookout.var 1
