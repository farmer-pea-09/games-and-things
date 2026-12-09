execute if score #back lookout.var matches ..0 run return 0
execute if score #back lookout.var matches 64.. run give @s minecraft:emerald 64
execute if score #back lookout.var matches 64.. run scoreboard players remove #back lookout.var 64
execute if score #back lookout.var matches 64.. run return run function lookout:shop/refund
execute if score #back lookout.var matches 16.. run give @s minecraft:emerald 16
execute if score #back lookout.var matches 16.. run scoreboard players remove #back lookout.var 16
execute if score #back lookout.var matches 16.. run return run function lookout:shop/refund
execute if score #back lookout.var matches 4.. run give @s minecraft:emerald 4
execute if score #back lookout.var matches 4.. run scoreboard players remove #back lookout.var 4
execute if score #back lookout.var matches 4.. run return run function lookout:shop/refund
give @s minecraft:emerald 1
scoreboard players remove #back lookout.var 1
execute if score #back lookout.var matches 1.. run function lookout:shop/refund
