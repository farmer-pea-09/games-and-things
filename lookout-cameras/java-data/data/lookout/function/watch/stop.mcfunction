execute if score @s lookout.pose matches 1 run function lookout:watch/pose_capture
execute if score @s lookout.pose matches 1 run function lookout:watch/pose_save
scoreboard players set @s lookout.pose 0
title @s actionbar {"text":""}
scoreboard players set @s lookout.watching 0
execute if score @s lookout.type matches 2 run effect clear @s minecraft:night_vision
execute if score @s lookout.gm matches 0 run gamemode survival @s
execute if score @s lookout.gm matches 1 run gamemode creative @s
execute if score @s lookout.gm matches 2 run gamemode adventure @s
execute if score @s lookout.gm matches 3 run gamemode spectator @s
execute store result storage lookout:back x double 0.01 run scoreboard players get @s lookout.x
execute store result storage lookout:back y double 0.01 run scoreboard players get @s lookout.y
execute store result storage lookout:back z double 0.01 run scoreboard players get @s lookout.z
execute store result storage lookout:back yaw float 0.1 run scoreboard players get @s lookout.yaw
execute store result storage lookout:back pitch float 0.1 run scoreboard players get @s lookout.pitch
execute if score @s lookout.dim matches 0 run data modify storage lookout:back dim set value "minecraft:overworld"
execute if score @s lookout.dim matches 1 run data modify storage lookout:back dim set value "minecraft:the_nether"
execute if score @s lookout.dim matches 2 run data modify storage lookout:back dim set value "minecraft:the_end"
function lookout:watch/tp_fixed with storage lookout:back
playsound minecraft:item.spyglass.stop_using player @s ~ ~ ~ 0.5 1
tellraw @s {"text":"Back from the camera.","color":"gray"}
