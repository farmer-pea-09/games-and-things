execute unless entity @s[tag=lookout.dated] store result score @s lookout.term run time query day
tag @s add lookout.dated
execute store result score #today lookout.var run time query day
scoreboard players operation #today lookout.var -= @s lookout.term
execute if score #today lookout.var matches 3.. run function lookout:bank/relapse
