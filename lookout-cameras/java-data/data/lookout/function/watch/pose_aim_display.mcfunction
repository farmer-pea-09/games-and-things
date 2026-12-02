scoreboard players operation #id lookout.id = @s lookout.cam
scoreboard players operation #fyaw lookout.var = @s lookout.cyaw
scoreboard players add #fyaw lookout.var 1800
execute if score #fyaw lookout.var matches 1800.. run scoreboard players remove #fyaw lookout.var 3600
execute if score #fyaw lookout.var matches ..-1801 run scoreboard players add #fyaw lookout.var 3600
execute store result storage lookout:live fyaw float 0.1 run scoreboard players get #fyaw lookout.var
execute store result storage lookout:live fpitch float 0.1 run scoreboard players get @s lookout.cpitch
function lookout:watch/pose_face with storage lookout:live
