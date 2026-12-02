execute if score @s lookout.watching matches ..0 run tellraw @s {"text":"Watch a camera first.","color":"gray"}
execute if score @s lookout.watching matches ..0 run return 0
scoreboard players set #turn lookout.var -900
scoreboard players remove @s lookout.cyaw 900
function lookout:watch/turn_apply
