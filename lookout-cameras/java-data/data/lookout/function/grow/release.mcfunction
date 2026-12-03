tag @s add lookout.releaser
scoreboard players operation #sid lookout.self = @s lookout.rel
scoreboard players set @s lookout.rel 0
execute as @e[tag=lookout.pet] if score @s lookout.self = #sid lookout.self if score @s lookout.pet = @a[tag=lookout.releaser,limit=1] lookout.pet run tag @s add lookout.releasepet
execute unless entity @e[tag=lookout.releasepet,limit=1] run tellraw @s {"text":"That veggie is already gone.","color":"gray"}
execute if entity @e[tag=lookout.releasepet,limit=1] as @e[tag=lookout.releasepet,limit=1] at @s run function lookout:grow/release_one
tag @s remove lookout.releaser
function lookout:tablet/show
