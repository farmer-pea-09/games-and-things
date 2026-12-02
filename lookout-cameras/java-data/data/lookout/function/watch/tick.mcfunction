execute store result storage lookout:live x double 0.01 run scoreboard players get @s lookout.cx
execute store result storage lookout:live y double 0.01 run scoreboard players get @s lookout.cy
execute store result storage lookout:live z double 0.01 run scoreboard players get @s lookout.cz
execute if score @s lookout.cdim matches 0 run data modify storage lookout:live dim set value "minecraft:overworld"
execute if score @s lookout.cdim matches 1 run data modify storage lookout:live dim set value "minecraft:the_nether"
execute if score @s lookout.cdim matches 2 run data modify storage lookout:live dim set value "minecraft:the_end"
execute if score @s lookout.pose matches 1 run function lookout:watch/pose_live
execute if score @s lookout.pose matches 1 run function lookout:watch/tp_free with storage lookout:live
execute unless score @s lookout.pose matches 1 store result storage lookout:live yaw float 0.1 run scoreboard players get @s lookout.cyaw
execute unless score @s lookout.pose matches 1 store result storage lookout:live pitch float 0.1 run scoreboard players get @s lookout.cpitch
execute unless score @s lookout.pose matches 1 run function lookout:watch/tp_fixed with storage lookout:live
execute if score @s lookout.type matches 2 run effect give @s minecraft:night_vision 12 0 true
execute if score @s lookout.type matches 7 at @s as @e[distance=0.5..24] if data entity @s Health run effect give @s minecraft:glowing 3 0 true
