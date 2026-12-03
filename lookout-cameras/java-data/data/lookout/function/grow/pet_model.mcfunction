scoreboard players operation #sid lookout.self = @s lookout.self
execute as @e[tag=lookout.pet] if score @s lookout.self = #sid lookout.self run tag @s add lookout.modelpet
execute unless entity @e[tag=lookout.modelpet,limit=1] run return run kill @s
execute if data entity @s {item:{components:{"minecraft:item_model":"lookout:potato"}}} at @e[tag=lookout.modelpet,limit=1] rotated ~90 0 run tp @s ~ ~0.5 ~ ~ ~
execute if data entity @s {item:{components:{"minecraft:item_model":"lookout:mossbit"}}} at @e[tag=lookout.modelpet,limit=1] rotated ~90 0 run tp @s ~ ~0.5 ~ ~ ~
execute if data entity @s {item:{components:{"minecraft:item_model":"lookout:mini_creeper"}}} at @e[tag=lookout.modelpet,limit=1] rotated ~90 0 run tp @s ~ ~0.5 ~ ~ ~
execute if data entity @s {item:{components:{"minecraft:item_model":"lookout:pufflet"}}} at @e[tag=lookout.modelpet,limit=1] rotated ~90 0 run tp @s ~ ~0.5 ~ ~ ~
execute if data entity @s {item:{components:{"minecraft:item_model":"lookout:wheat"}}} at @e[tag=lookout.modelpet,limit=1] rotated ~-90 0 run tp @s ~ ~0.5 ~ ~ ~
execute if data entity @s {item:{components:{"minecraft:item_model":"lookout:sunflower"}}} at @e[tag=lookout.modelpet,limit=1] rotated ~-90 0 run tp @s ~ ~0.5 ~ ~ ~
execute if data entity @s {item:{components:{"minecraft:item_model":"lookout:dewling"}}} at @e[tag=lookout.modelpet,limit=1] rotated ~180 0 run tp @s ~ ~0.5 ~ ~ ~
execute unless data entity @s {item:{components:{"minecraft:item_model":"lookout:potato"}}} unless data entity @s {item:{components:{"minecraft:item_model":"lookout:mossbit"}}} unless data entity @s {item:{components:{"minecraft:item_model":"lookout:mini_creeper"}}} unless data entity @s {item:{components:{"minecraft:item_model":"lookout:pufflet"}}} unless data entity @s {item:{components:{"minecraft:item_model":"lookout:wheat"}}} unless data entity @s {item:{components:{"minecraft:item_model":"lookout:sunflower"}}} unless data entity @s {item:{components:{"minecraft:item_model":"lookout:dewling"}}} at @e[tag=lookout.modelpet,limit=1] rotated ~ 0 run tp @s ~ ~0.5 ~ ~ ~
tag @e[tag=lookout.modelpet] remove lookout.modelpet
