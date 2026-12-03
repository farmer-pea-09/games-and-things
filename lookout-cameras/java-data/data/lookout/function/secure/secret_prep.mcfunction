execute store result storage lookout:sec yaw float 0.1 run scoreboard players get @s lookout.cyaw
execute store result storage lookout:sec pitch float 0.1 run scoreboard players get @s lookout.cpitch
function lookout:secure/secret_turn with storage lookout:sec
