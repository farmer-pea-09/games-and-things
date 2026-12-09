tellraw @s {"text":"Town sheet","bold":true,"color":"gold"}
execute if entity @s[tag=lookout.loved] run tellraw @s {"text":"The town loves you.","color":"gold"}
execute if entity @s[tag=!lookout.loved] if score @s lookout.rep matches ..-3 run tellraw @s {"text":"The town is wary of you. Stop hitting villagers.","color":"red"}
execute if entity @s[tag=!lookout.loved] if score @s lookout.rep matches -2..2 run tellraw @s {"text":"The town has not made up its mind about you.","color":"yellow"}
execute if entity @s[tag=!lookout.loved] if score @s lookout.rep matches 3.. run tellraw @s {"text":"The town is glad you are here.","color":"green"}
execute if entity @s[tag=!lookout.loved] unless score @s lookout.fed matches 1.. run tellraw @s {"text":"Drop bread for a villager.","color":"gray"}
execute if entity @s[tag=!lookout.loved] unless score @s lookout.homes matches 1.. run tellraw @s {"text":"Build a new house: a bed beside a door, near the town.","color":"gray"}
execute if entity @e[type=minecraft:villager,tag=lookout.mayor,distance=..64] run tellraw @s {"text":"The mayor lives in the grand house.","color":"gold"}
scoreboard players set #ctx lookout.var 0
execute if entity @s[tag=lookout.loved] run scoreboard players set #ctx lookout.var 5
execute if entity @s[tag=!lookout.loved] if score @s lookout.rep matches ..-3 run scoreboard players set #ctx lookout.var 3
execute if entity @s[tag=!lookout.loved] if score @s lookout.rep matches 3.. run scoreboard players set #ctx lookout.var 4
execute if entity @n[type=minecraft:villager,distance=..8,tag=lookout.inmate] run scoreboard players set #ctx lookout.var 10
execute if entity @n[type=minecraft:villager,distance=..8,tag=lookout.bandit] run scoreboard players set #ctx lookout.var 12
execute unless entity @e[type=minecraft:villager,tag=!lookout.guide,distance=..8] run tellraw @s {"text":"No villager is close enough to talk.","color":"gray"}
execute if entity @e[type=minecraft:villager,tag=!lookout.guide,distance=..8] run function lookout:news/say
scoreboard players set @s lookout.news 80
