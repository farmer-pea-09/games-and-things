execute if score @s lookout.news matches 1.. run return 0
execute if entity @s[gamemode=spectator] run return 0
execute unless entity @e[type=minecraft:villager,tag=!lookout.guide,distance=..8] run return 0
scoreboard players set #ctx lookout.var 0
execute if entity @n[type=minecraft:villager,distance=..8,tag=lookout.bandit] run scoreboard players set #ctx lookout.var 12
execute if score #ctx lookout.var matches 0 if entity @n[type=minecraft:villager,distance=..8,tag=lookout.inmate] run scoreboard players set #ctx lookout.var 10
execute if score #ctx lookout.var matches 0 if entity @e[type=#lookout:threat,tag=!lookout.tamed,distance=..12] run scoreboard players set #ctx lookout.var 2
execute if score #ctx lookout.var matches 0 if entity @n[type=minecraft:villager,distance=..8,tag=lookout.keeper] run scoreboard players set #ctx lookout.var 9
execute if score #ctx lookout.var matches 0 if entity @n[type=minecraft:villager,distance=..8,tag=lookout.nonose] run scoreboard players set #ctx lookout.var 8
execute if score #ctx lookout.var matches 0 if entity @n[type=minecraft:villager,distance=..8,tag=lookout.diner] run scoreboard players set #ctx lookout.var 14
execute if score #ctx lookout.var matches 0 if entity @n[type=minecraft:villager,distance=..8,tag=lookout.chef] run scoreboard players set #ctx lookout.var 13
execute if score #ctx lookout.var matches 0 if entity @n[type=minecraft:villager,distance=..8,tag=lookout.seller] run scoreboard players set #ctx lookout.var 15
execute if score #ctx lookout.var matches 0 if entity @n[type=minecraft:villager,distance=..8,tag=lookout.mayor] run scoreboard players set #ctx lookout.var 6
execute if score #ctx lookout.var matches 0 if items entity @s armor.head *[minecraft:custom_data~{lookout:{id:"nose"}}] run scoreboard players set #ctx lookout.var 7
execute if score #ctx lookout.var matches 0 if entity @s[tag=lookout.loved] run scoreboard players set #ctx lookout.var 5
execute if score #ctx lookout.var matches 0 if items entity @s weapon.mainhand minecraft:carrot_on_a_stick[minecraft:custom_data] run scoreboard players set #ctx lookout.var 1
execute if score #ctx lookout.var matches 0 if score @s lookout.rep matches ..-3 run scoreboard players set #ctx lookout.var 3
execute if score #ctx lookout.var matches 0 if score @s lookout.rep matches 3.. run scoreboard players set #ctx lookout.var 4
function lookout:news/say
scoreboard players set @s lookout.news 160
