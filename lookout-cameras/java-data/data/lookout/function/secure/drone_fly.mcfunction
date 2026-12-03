execute if score @s lookout.cool matches ..0 run tag @s remove lookout.flying
execute if score @s lookout.cool matches ..0 run return 0
scoreboard players operation #link lookout.id = @s lookout.cam
scoreboard players operation #self lookout.id = @s lookout.id
execute as @e[type=minecraft:item_display,tag=lookout.beam] if score @s lookout.id = #link lookout.id run tag @s add lookout.dronetarget
execute unless entity @e[tag=lookout.dronetarget,limit=1] run tag @s remove lookout.flying
execute unless entity @e[tag=lookout.dronetarget,limit=1] run return 0
execute facing entity @e[tag=lookout.dronetarget,limit=1] feet run tp @s ^ ^0.12 ^0.45
execute at @s as @e[type=minecraft:interaction,tag=lookout.sechit] if score @s lookout.id = #self lookout.id run tp @s ~ ~ ~
execute at @s run particle minecraft:electric_spark ~ ~0.3 ~ 0.04 0.04 0.04 0.01 2 force
execute at @s run effect give @e[type=#lookout:threat,tag=!lookout.tamed,distance=..8] minecraft:glowing 4 0 true
tag @e[tag=lookout.dronetarget] remove lookout.dronetarget
