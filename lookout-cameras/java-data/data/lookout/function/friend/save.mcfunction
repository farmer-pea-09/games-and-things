scoreboard players set #added lookout.var 0
scoreboard players set #dup lookout.var 0
scoreboard players set #denied lookout.var 0
data modify storage lookout:tmp list set from storage lookout:data cameras
data modify storage lookout:data cameras set value []
function lookout:friend/filter
execute if score #denied lookout.var matches 1 run tellraw @s {"text":"Only the owner can add a friend.","color":"red"}
execute if score #dup lookout.var matches 1 run tellraw @s [{"storage":"lookout:friend","nbt":"name","color":"gold"},{"text":" is already a friend on that camera.","color":"gold"}]
execute if score #added lookout.var matches 1 run tellraw @s [{"storage":"lookout:friend","nbt":"name","color":"green"},{"text":" can view that camera, even if it is locked.","color":"green"}]
