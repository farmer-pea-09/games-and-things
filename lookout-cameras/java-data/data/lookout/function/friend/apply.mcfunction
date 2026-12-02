function lookout:tablet/check_access
execute if score #owner lookout.var matches 0 run scoreboard players set #denied lookout.var 1
execute if score #owner lookout.var matches 0 run data modify storage lookout:data cameras append from storage lookout:tmp cur
execute if score #owner lookout.var matches 0 run return 0
execute unless data storage lookout:tmp cur.friends run data modify storage lookout:tmp cur.friends set value []
data modify storage lookout:tmp pals set from storage lookout:tmp cur.friends
scoreboard players set #dup lookout.var 0
function lookout:friend/dup
execute if score #dup lookout.var matches 0 run data modify storage lookout:tmp cur.friends append from storage lookout:friend uuid
execute if score #dup lookout.var matches 0 run scoreboard players set #added lookout.var 1
data modify storage lookout:data cameras append from storage lookout:tmp cur
