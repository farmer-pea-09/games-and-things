execute unless entity @e[type=minecraft:villager,tag=lookout.keeper,distance=..8] run tellraw @s {"text":"The caretaker is not close enough to hear you.","color":"gray"}
execute unless entity @e[type=minecraft:villager,tag=lookout.keeper,distance=..8] run return 0
execute if score @s lookout.kid matches 1.. run tellraw @s {"text":"Your child is still with you.","color":"gray"}
execute if score @s lookout.kid matches 1.. run return 0
execute unless entity @e[type=minecraft:villager,tag=lookout.ward,distance=..20] run tellraw @s {"text":"Every child here has a home already.","color":"gray"}
execute unless entity @e[type=minecraft:villager,tag=lookout.ward,distance=..20] run return 0
scoreboard players add #next lookout.kid 1
scoreboard players operation @s lookout.kid = #next lookout.kid
tag @s add lookout.papa
execute as @n[type=minecraft:villager,tag=lookout.ward,distance=..20] run function lookout:news/adopt_one
tag @s remove lookout.papa
tellraw @s {"text":"You adopted a child. They play like any baby, and follow once you are 5 blocks away. Sneak and use them to sit them down. A name tag stays when they grow up.","color":"green"}
playsound minecraft:entity.villager.yes neutral @s ~ ~ ~ 0.8 1.2
