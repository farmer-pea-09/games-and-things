execute unless data storage lookout:tmp list[0] run tellraw @s {"text":"That camera is gone.","color":"red"}
execute unless data storage lookout:tmp list[0] run return 0
data modify storage lookout:tmp cur set from storage lookout:tmp list[0]
data remove storage lookout:tmp list[0]
execute store result score #id lookout.var run data get storage lookout:tmp cur.id
execute if score #id lookout.var = @s lookout.sel run function lookout:watch/start
execute if score #id lookout.var = @s lookout.sel run return 0
function lookout:watch/find
