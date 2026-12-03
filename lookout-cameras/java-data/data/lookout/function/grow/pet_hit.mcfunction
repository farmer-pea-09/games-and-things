scoreboard players operation #sid lookout.self = @s lookout.self
execute as @e[tag=lookout.pet] if score @s lookout.self = #sid lookout.self run tag @s add lookout.hitpet
execute unless entity @e[tag=lookout.hitpet,limit=1] run return run kill @s
execute if data entity @s interaction at @s run function lookout:grow/pet_click
tag @e[tag=lookout.hitpet] remove lookout.hitpet
