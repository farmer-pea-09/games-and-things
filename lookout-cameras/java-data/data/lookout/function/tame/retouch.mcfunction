scoreboard players operation #id lookout.pet = @s lookout.pet
execute as @a[tag=lookout.collaruser] if score @s lookout.pet = #id lookout.pet run tag @s add lookout.herder
execute unless entity @a[tag=lookout.herder,limit=1] run tellraw @a[tag=lookout.collaruser,limit=1] {"text":"Someone else already collared them.","color":"gray"}
execute unless entity @a[tag=lookout.herder,limit=1] run return 0
scoreboard players set #sneak lookout.var 0
execute as @a[tag=lookout.herder,limit=1] if predicate {"type":"minecraft:entity_properties","entity":"this","predicate":{"flags":{"is_sneaking":true}}} run scoreboard players set #sneak lookout.var 1
scoreboard players set #stay lookout.var 0
execute if entity @s[tag=lookout.stay] run scoreboard players set #stay lookout.var 1
execute if score #sneak lookout.var matches 1 if score #stay lookout.var matches 1 run tag @s remove lookout.stay
execute if score #sneak lookout.var matches 1 if score #stay lookout.var matches 1 run tellraw @a[tag=lookout.herder,limit=1] {"text":"They can follow you again.","color":"gold"}
execute if score #sneak lookout.var matches 1 if score #stay lookout.var matches 0 run tag @s add lookout.stay
execute if score #sneak lookout.var matches 1 if score #stay lookout.var matches 0 run data merge entity @s {NoAI:1b}
execute if score #sneak lookout.var matches 1 if score #stay lookout.var matches 0 run tellraw @a[tag=lookout.herder,limit=1] {"text":"They will wait here.","color":"gold"}
execute if score #sneak lookout.var matches 1 run tag @a[tag=lookout.herder] remove lookout.herder
execute if score #sneak lookout.var matches 1 run return 0
scoreboard players set #dye lookout.var 0
execute store result score #dye lookout.var run data get entity @a[tag=lookout.collaruser,limit=1] SelectedItem.components."minecraft:custom_data".lookout.dye
execute if score @s lookout.dye = #dye lookout.var run tellraw @a[tag=lookout.herder,limit=1] {"text":"They already wear your collar. Sneak and use it to make them wait.","color":"gray"}
execute unless score @s lookout.dye = #dye lookout.var run tellraw @a[tag=lookout.herder,limit=1] {"text":"They like the new collar.","color":"gold"}
execute unless score @s lookout.dye = #dye lookout.var run scoreboard players operation @s lookout.dye = #dye lookout.var
tag @a[tag=lookout.herder] remove lookout.herder
