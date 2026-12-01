execute unless data storage lookout:tmp list[0] run return 0
data modify storage lookout:tmp cur set from storage lookout:tmp list[0]
data remove storage lookout:tmp list[0]
execute store result score #cid lookout.var run data get storage lookout:tmp cur.id
execute if score #cid lookout.var = #id lookout.id run function lookout:menu/toggle_try
execute unless score #cid lookout.var = #id lookout.id run data modify storage lookout:data cameras append from storage lookout:tmp cur
function lookout:menu/toggle_filter
