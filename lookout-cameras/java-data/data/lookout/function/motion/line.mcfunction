execute unless data storage lookout:tmp list[0] run return 0
data modify storage lookout:motion cur set from storage lookout:tmp list[0]
data remove storage lookout:tmp list[0]
tellraw @s [{"storage":"lookout:motion","nbt":"cur.name","color":"white"},{"text":" passed camera ","color":"gray"},{"storage":"lookout:motion","nbt":"cur.cam","color":"aqua"}]
function lookout:motion/line
