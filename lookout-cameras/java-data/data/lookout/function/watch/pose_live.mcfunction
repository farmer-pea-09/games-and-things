function lookout:watch/pose_capture
function lookout:watch/pose_aim_display
title @s actionbar {"text":"Free style posing","color":"aqua"}
scoreboard players add @s lookout.poseTick 1
execute if score @s lookout.poseTick matches 10.. run function lookout:watch/pose_save
execute if score @s lookout.poseTick matches 10.. run scoreboard players set @s lookout.poseTick 0
