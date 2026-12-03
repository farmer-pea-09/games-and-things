data modify storage lookout:sec who set from entity @e[tag=lookout.beamself,limit=1] item.components."minecraft:custom_data".owner
data modify storage lookout:sec a set from entity @s UUID
execute store success score #diff lookout.var run data modify storage lookout:sec a set from storage lookout:sec who
execute if score #diff lookout.var matches 0 run return 0
function lookout:secure/alarm_as
