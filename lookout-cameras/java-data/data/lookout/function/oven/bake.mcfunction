execute if score @n[type=minecraft:marker,tag=lookout.ovenbake,distance=..8] lookout.term matches 1.. run return 0
scoreboard players set @n[type=minecraft:marker,tag=lookout.ovenbake,distance=..8] lookout.cool 20
execute unless entity @e[type=minecraft:marker,tag=lookout.delivery] as @n[type=minecraft:marker,tag=lookout.ovenorder] at @s run function lookout:oven/order
execute unless entity @e[type=minecraft:marker,tag=lookout.delivery] run tellraw @s {"text":"Take an order at the counter button first.","color":"gray"}
execute unless entity @e[type=minecraft:marker,tag=lookout.delivery] run return 0
execute store result score #kind lookout.var run scoreboard players get @n[type=minecraft:marker,tag=lookout.delivery] lookout.type
scoreboard players set #has lookout.var 0
execute if items entity @s container.* minecraft:wheat run scoreboard players set #has lookout.var 1
execute if items entity @s weapon.mainhand minecraft:wheat run scoreboard players set #has lookout.var 1
execute if items entity @s weapon.offhand minecraft:wheat run scoreboard players set #has lookout.var 1
execute if score #has lookout.var matches 0 run tellraw @s {"text":"The oven needs wheat. The barrel by the counter has some.","color":"gray"}
execute if score #has lookout.var matches 0 run return 0
scoreboard players set #extra lookout.var 0
execute if score #kind lookout.var matches 0 if items entity @s container.* minecraft:milk_bucket run scoreboard players set #extra lookout.var 1
execute if score #kind lookout.var matches 0 if items entity @s weapon.mainhand minecraft:milk_bucket run scoreboard players set #extra lookout.var 1
execute if score #kind lookout.var matches 0 if items entity @s weapon.offhand minecraft:milk_bucket run scoreboard players set #extra lookout.var 1
execute if score #kind lookout.var matches 1 if items entity @s container.* minecraft:brown_mushroom run scoreboard players set #extra lookout.var 1
execute if score #kind lookout.var matches 1 if items entity @s weapon.mainhand minecraft:brown_mushroom run scoreboard players set #extra lookout.var 1
execute if score #kind lookout.var matches 1 if items entity @s weapon.offhand minecraft:brown_mushroom run scoreboard players set #extra lookout.var 1
execute if score #kind lookout.var matches 2 if items entity @s container.* minecraft:beetroot run scoreboard players set #extra lookout.var 1
execute if score #kind lookout.var matches 2 if items entity @s weapon.mainhand minecraft:beetroot run scoreboard players set #extra lookout.var 1
execute if score #kind lookout.var matches 2 if items entity @s weapon.offhand minecraft:beetroot run scoreboard players set #extra lookout.var 1
execute if score #kind lookout.var matches 3 if items entity @s container.* minecraft:sweet_berries run scoreboard players set #extra lookout.var 1
execute if score #kind lookout.var matches 3 if items entity @s weapon.mainhand minecraft:sweet_berries run scoreboard players set #extra lookout.var 1
execute if score #kind lookout.var matches 3 if items entity @s weapon.offhand minecraft:sweet_berries run scoreboard players set #extra lookout.var 1
execute if score #extra lookout.var matches 0 if score #kind lookout.var matches 0 run tellraw @s {"text":"This order also needs a milk bucket. Milk the cow beside the oven.","color":"gray"}
execute if score #extra lookout.var matches 0 if score #kind lookout.var matches 1 run tellraw @s {"text":"This order also needs a brown mushroom.","color":"gray"}
execute if score #extra lookout.var matches 0 if score #kind lookout.var matches 2 run tellraw @s {"text":"This order also needs a beetroot.","color":"gray"}
execute if score #extra lookout.var matches 0 if score #kind lookout.var matches 3 run tellraw @s {"text":"This order also needs sweet berries.","color":"gray"}
execute if score #extra lookout.var matches 0 run return 0
clear @s minecraft:wheat 1
execute if score #kind lookout.var matches 0 run clear @s minecraft:milk_bucket 1
execute if score #kind lookout.var matches 0 run give @s minecraft:bucket
execute if score #kind lookout.var matches 1 run clear @s minecraft:brown_mushroom 1
execute if score #kind lookout.var matches 2 run clear @s minecraft:beetroot 1
execute if score #kind lookout.var matches 3 run clear @s minecraft:sweet_berries 1
tag @a remove lookout.cook
tag @s add lookout.cook
scoreboard players set @n[type=minecraft:marker,tag=lookout.ovenbake,distance=..8] lookout.term 80
scoreboard players operation @n[type=minecraft:marker,tag=lookout.ovenbake,distance=..8] lookout.type = #kind lookout.var
scoreboard players set @n[type=minecraft:marker,tag=lookout.ovenbake,distance=..8] lookout.cool 100
playsound minecraft:block.smoker.smoke block @a ~ ~ ~ 1 1
tellraw @s {"text":"You slide the pizza into the oven.","color":"gold"}
