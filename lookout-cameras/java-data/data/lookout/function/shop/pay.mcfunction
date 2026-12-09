execute if entity @s[gamemode=creative] run function lookout:shop/goods
execute if entity @s[gamemode=creative] run return 0
scoreboard players set #pay lookout.var 0
execute store result score #pay lookout.var run clear @s minecraft:emerald
execute if score #kind lookout.var matches 0 run scoreboard players set #cost lookout.var 1
execute if score #kind lookout.var matches 1 run scoreboard players set #cost lookout.var 3
execute if score #kind lookout.var matches 2 run scoreboard players set #cost lookout.var 1
execute if score #kind lookout.var matches 3 run scoreboard players set #cost lookout.var 1
execute if score #kind lookout.var matches 4 run scoreboard players set #cost lookout.var 2
execute if score #kind lookout.var matches 5 run scoreboard players set #cost lookout.var 2
execute if score #pay lookout.var < #cost lookout.var run scoreboard players operation #back lookout.var = #pay lookout.var
execute if score #pay lookout.var < #cost lookout.var run function lookout:shop/refund
execute if score #pay lookout.var < #cost lookout.var if score #kind lookout.var matches 0 run tellraw @s {"text":"Four loaves cost 1 emerald.","color":"red"}
execute if score #pay lookout.var < #cost lookout.var if score #kind lookout.var matches 1 run tellraw @s {"text":"The lantern costs 3 emeralds.","color":"red"}
execute if score #pay lookout.var < #cost lookout.var if score #kind lookout.var matches 2 run tellraw @s {"text":"Six poppies cost 1 emerald.","color":"red"}
execute if score #pay lookout.var < #cost lookout.var if score #kind lookout.var matches 3 run tellraw @s {"text":"Eight carrots cost 1 emerald.","color":"red"}
execute if score #pay lookout.var < #cost lookout.var if score #kind lookout.var matches 4 run tellraw @s {"text":"The honey costs 2 emeralds.","color":"red"}
execute if score #pay lookout.var < #cost lookout.var if score #kind lookout.var matches 5 run tellraw @s {"text":"The book costs 2 emeralds.","color":"red"}
execute if score #pay lookout.var < #cost lookout.var run playsound minecraft:entity.villager.no neutral @s
execute if score #pay lookout.var < #cost lookout.var run return 0
scoreboard players operation #back lookout.var = #pay lookout.var
scoreboard players operation #back lookout.var -= #cost lookout.var
function lookout:shop/refund
function lookout:shop/goods
