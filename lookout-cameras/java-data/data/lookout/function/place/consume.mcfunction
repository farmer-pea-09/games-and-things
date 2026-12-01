execute store result score @s lookout.count run data get entity @s SelectedItem.count
scoreboard players remove @s lookout.count 1
execute if score @s lookout.count matches 1.. run item modify entity @s weapon.mainhand lookout:set_count
execute if score @s lookout.count matches ..0 run item replace entity @s weapon.mainhand with minecraft:air
