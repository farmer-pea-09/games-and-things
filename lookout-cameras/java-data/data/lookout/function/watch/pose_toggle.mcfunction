execute if score @s lookout.watching matches ..0 run tellraw @s {"text":"Watch a camera first.","color":"gray"}
execute if score @s lookout.watching matches ..0 run return 0
execute if score @s lookout.pose matches 1 run return run function lookout:watch/pose_lock
function lookout:watch/pose_start
