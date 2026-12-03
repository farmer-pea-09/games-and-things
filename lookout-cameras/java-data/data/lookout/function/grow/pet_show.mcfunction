effect give @s minecraft:invisibility infinite 0 true
attribute @s minecraft:scale base set 1
execute unless score @s lookout.self matches 1.. run scoreboard players add #next lookout.self 1
execute unless score @s lookout.self matches 1.. run scoreboard players operation @s lookout.self = #next lookout.self
scoreboard players operation #sid lookout.self = @s lookout.self
execute as @e[type=minecraft:item_display,tag=lookout.petshow] if score @s lookout.self = #sid lookout.self run tag @s add lookout.havemodel
execute unless entity @e[type=minecraft:item_display,tag=lookout.havemodel,limit=1] at @s run function lookout:grow/pet_summon_model
tag @e[type=minecraft:item_display,tag=lookout.havemodel] remove lookout.havemodel
execute as @e[type=minecraft:interaction,tag=lookout.pethit] if score @s lookout.self = #sid lookout.self run tag @s add lookout.havehit
execute unless entity @e[type=minecraft:interaction,tag=lookout.havehit,limit=1] at @s run summon minecraft:interaction ~ ~ ~ {Tags:["lookout.pethit","lookout.newhit"],width:1.6f,height:2.4f,response:1b}
scoreboard players operation @n[type=minecraft:interaction,tag=lookout.newhit] lookout.self = @s lookout.self
tag @n[type=minecraft:interaction,tag=lookout.newhit] remove lookout.newhit
execute as @e[type=minecraft:interaction,tag=lookout.pethit] if score @s lookout.self = #sid lookout.self run tp @s ~ ~ ~
tag @e[type=minecraft:interaction,tag=lookout.havehit] remove lookout.havehit
