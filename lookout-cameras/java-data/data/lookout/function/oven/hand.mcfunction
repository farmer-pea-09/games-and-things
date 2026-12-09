execute store result score #kind lookout.var run scoreboard players get @n[type=minecraft:marker,tag=lookout.delivery,distance=..4] lookout.type
scoreboard players set #has lookout.var 0
execute if score #kind lookout.var matches 0 if items entity @s container.* minecraft:pumpkin_pie[minecraft:custom_data~{lookout:{id:"slice",kind:0}}] run scoreboard players set #has lookout.var 1
execute if score #kind lookout.var matches 0 if items entity @s weapon.mainhand minecraft:pumpkin_pie[minecraft:custom_data~{lookout:{id:"slice",kind:0}}] run scoreboard players set #has lookout.var 1
execute if score #kind lookout.var matches 0 if items entity @s weapon.offhand minecraft:pumpkin_pie[minecraft:custom_data~{lookout:{id:"slice",kind:0}}] run scoreboard players set #has lookout.var 1
execute if score #kind lookout.var matches 1 if items entity @s container.* minecraft:pumpkin_pie[minecraft:custom_data~{lookout:{id:"slice",kind:1}}] run scoreboard players set #has lookout.var 1
execute if score #kind lookout.var matches 1 if items entity @s weapon.mainhand minecraft:pumpkin_pie[minecraft:custom_data~{lookout:{id:"slice",kind:1}}] run scoreboard players set #has lookout.var 1
execute if score #kind lookout.var matches 1 if items entity @s weapon.offhand minecraft:pumpkin_pie[minecraft:custom_data~{lookout:{id:"slice",kind:1}}] run scoreboard players set #has lookout.var 1
execute if score #kind lookout.var matches 2 if items entity @s container.* minecraft:pumpkin_pie[minecraft:custom_data~{lookout:{id:"slice",kind:2}}] run scoreboard players set #has lookout.var 1
execute if score #kind lookout.var matches 2 if items entity @s weapon.mainhand minecraft:pumpkin_pie[minecraft:custom_data~{lookout:{id:"slice",kind:2}}] run scoreboard players set #has lookout.var 1
execute if score #kind lookout.var matches 2 if items entity @s weapon.offhand minecraft:pumpkin_pie[minecraft:custom_data~{lookout:{id:"slice",kind:2}}] run scoreboard players set #has lookout.var 1
execute if score #kind lookout.var matches 3 if items entity @s container.* minecraft:pumpkin_pie[minecraft:custom_data~{lookout:{id:"slice",kind:3}}] run scoreboard players set #has lookout.var 1
execute if score #kind lookout.var matches 3 if items entity @s weapon.mainhand minecraft:pumpkin_pie[minecraft:custom_data~{lookout:{id:"slice",kind:3}}] run scoreboard players set #has lookout.var 1
execute if score #kind lookout.var matches 3 if items entity @s weapon.offhand minecraft:pumpkin_pie[minecraft:custom_data~{lookout:{id:"slice",kind:3}}] run scoreboard players set #has lookout.var 1
execute if score #has lookout.var matches 0 run return 0
execute if score #kind lookout.var matches 0 run clear @s minecraft:pumpkin_pie[minecraft:custom_data~{lookout:{id:"slice",kind:0}}] 1
execute if score #kind lookout.var matches 1 run clear @s minecraft:pumpkin_pie[minecraft:custom_data~{lookout:{id:"slice",kind:1}}] 1
execute if score #kind lookout.var matches 2 run clear @s minecraft:pumpkin_pie[minecraft:custom_data~{lookout:{id:"slice",kind:2}}] 1
execute if score #kind lookout.var matches 3 run clear @s minecraft:pumpkin_pie[minecraft:custom_data~{lookout:{id:"slice",kind:3}}] 1
give @s minecraft:emerald 4
playsound minecraft:entity.villager.yes neutral @a ~ ~ ~ 1 1.1
data modify storage lookout:news msg set value "The slice is perfect. Thank you!"
data modify storage lookout:news color set value "gold"
tag @n[type=minecraft:villager,tag=lookout.diner,distance=..5] add lookout.talker
function lookout:news/speak with storage lookout:news
tag @n[type=minecraft:villager,tag=lookout.talker,distance=..5] remove lookout.talker
tellraw @s {"text":"Delivered hot. The neighbor paid four emeralds.","color":"green"}
kill @n[type=minecraft:villager,tag=lookout.diner,distance=..5]
kill @n[type=minecraft:marker,tag=lookout.delivery,distance=..4]
