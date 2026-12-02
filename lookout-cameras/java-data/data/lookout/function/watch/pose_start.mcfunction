scoreboard players set @s lookout.pose 1
scoreboard players set @s lookout.poseTick 0
playsound minecraft:ui.button.click player @s ~ ~ ~ 0.4 1.4
tellraw @s {"text":"Free style posing is on. Aim with your mouse, then click Lock pose.","color":"aqua"}
title @s actionbar {"text":"Free style posing","color":"aqua"}
function lookout:watch/controls
