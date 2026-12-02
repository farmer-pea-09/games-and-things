tellraw @s {"text":"Motion log","bold":true,"color":"light_purple"}
execute unless data storage lookout:motion list[0] run tellraw @s {"text":"Nobody has walked near a camera yet.","color":"gray"}
execute unless data storage lookout:motion list[0] run return 0
data modify storage lookout:tmp list set from storage lookout:motion list
function lookout:motion/line
