execute on target run tag @s add lookout.releaser
data remove entity @s interaction
execute unless entity @a[tag=lookout.releaser,limit=1] run return 0
scoreboard players set #ok lookout.var 0
execute as @e[tag=lookout.hitpet,limit=1] if score @s lookout.pet = @a[tag=lookout.releaser,limit=1] lookout.pet run scoreboard players set #ok lookout.var 1
execute if score #ok lookout.var matches 0 run tellraw @a[tag=lookout.releaser,limit=1] {"text":"That veggie stays with his person.","color":"gray"}
execute if score #ok lookout.var matches 0 run tag @a[tag=lookout.releaser] remove lookout.releaser
execute if score #ok lookout.var matches 0 run return 0
scoreboard players set #sneak lookout.var 0
execute as @a[tag=lookout.releaser,limit=1] if predicate {"type":"minecraft:entity_properties","entity":"this","predicate":{"flags":{"is_sneaking":true}}} run scoreboard players set #sneak lookout.var 1
execute if score #sneak lookout.var matches 1 run scoreboard players operation @a[tag=lookout.releaser,limit=1] lookout.rel = #sid lookout.self
execute if score #sneak lookout.var matches 1 as @a[tag=lookout.releaser,limit=1] run function lookout:tablet/show
execute if score #sneak lookout.var matches 0 as @e[tag=lookout.hitpet,limit=1] at @s run function lookout:grow/pet_sit
tag @a[tag=lookout.releaser] remove lookout.releaser
