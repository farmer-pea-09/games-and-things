function lookout:tablet/check_access
scoreboard players set #ok lookout.var 0
execute if score #owner lookout.var matches 1 run scoreboard players set #ok lookout.var 1
execute if data storage lookout:tmp cur{public:1b} run scoreboard players set #ok lookout.var 1
execute if score #friend lookout.var matches 1 run scoreboard players set #ok lookout.var 1
