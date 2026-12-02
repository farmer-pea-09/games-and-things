function lookout:watch/pose_capture
function lookout:watch/pose_save
scoreboard players set @s lookout.pose 0
function lookout:watch/aim
playsound minecraft:ui.button.click player @s ~ ~ ~ 0.4 0.8
tellraw @s {"text":"Pose locked.","color":"green"}
title @s actionbar {"text":""}
function lookout:watch/controls
