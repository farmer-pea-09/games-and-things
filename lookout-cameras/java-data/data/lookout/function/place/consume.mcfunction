execute store result storage lookout:tmp slot int 1 run data get entity @s SelectedItemSlot
function lookout:place/read_count with storage lookout:tmp
scoreboard players remove @s lookout.count 1
execute if score @s lookout.count matches ..0 run item replace entity @s weapon.mainhand with minecraft:air
execute if score @s lookout.count matches 1.. run function lookout:place/write_count with storage lookout:tmp
