execute store result score #today lookout.var run time query day
execute unless score #spawn lookout.term matches -2147483648..2147483647 if entity @e[type=minecraft:villager,tag=lookout.bandit] store result score #spawn lookout.term run time query day
execute unless score #spawn lookout.term matches -2147483648..2147483647 run scoreboard players set #gap lookout.var 3
execute if score #spawn lookout.term matches -2147483648..2147483647 run scoreboard players operation #gap lookout.var = #today lookout.var
execute if score #spawn lookout.term matches -2147483648..2147483647 run scoreboard players operation #gap lookout.var -= #spawn lookout.term
execute if score #gap lookout.var matches 3.. unless entity @e[type=minecraft:villager,tag=lookout.bandit] if entity @e[type=minecraft:marker,tag=lookout.bank] at @n[type=minecraft:marker,tag=lookout.bank] positioned ~ ~ ~-5 run function lookout:bank/spawn
