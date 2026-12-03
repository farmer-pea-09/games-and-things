function lookout:grow/id
$data modify storage lookout:name from set value "$(example)"
$data modify storage lookout:name to set value "$(name)"
scoreboard players set #renamed lookout.var 0
tag @s add lookout.namer
execute as @e[tag=lookout.pet] if score @s lookout.pet = @a[tag=lookout.namer,limit=1] lookout.pet run function lookout:grow/rename_one
tag @s remove lookout.namer
execute if score #renamed lookout.var matches 0 run tellraw @s {"text":"You do not have a veggie with that name.","color":"gray"}
