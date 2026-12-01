execute store result storage lookout:live x double 0.01 run scoreboard players get @s lookout.cx
execute store result storage lookout:live y double 0.01 run scoreboard players get @s lookout.cy
execute store result storage lookout:live z double 0.01 run scoreboard players get @s lookout.cz
execute store result storage lookout:live yaw float 0.1 run scoreboard players get @s lookout.cyaw
execute store result storage lookout:live pitch float 0.1 run scoreboard players get @s lookout.cpitch
execute if score @s lookout.cdim matches 0 run data modify storage lookout:live dim set value "minecraft:overworld"
execute if score @s lookout.cdim matches 1 run data modify storage lookout:live dim set value "minecraft:the_nether"
execute if score @s lookout.cdim matches 2 run data modify storage lookout:live dim set value "minecraft:the_end"
function lookout:watch/tp_fixed with storage lookout:live
