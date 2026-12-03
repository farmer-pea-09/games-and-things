scoreboard players set #sit lookout.var 0
execute if entity @s[tag=lookout.sit] run scoreboard players set #sit lookout.var 1
execute if score #sit lookout.var matches 1 run function lookout:news/child_stand
execute if score #sit lookout.var matches 0 run function lookout:news/child_down
