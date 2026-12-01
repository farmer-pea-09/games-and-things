function lookout:tablet/check_access
execute if score #owner lookout.var matches 0 run scoreboard players set #denied lookout.var 1
execute if score #owner lookout.var matches 0 run data modify storage lookout:data cameras append from storage lookout:tmp cur
execute if score #owner lookout.var matches 1 run function lookout:menu/toggle_flip
