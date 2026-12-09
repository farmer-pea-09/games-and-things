scoreboard players set @s lookout.term -1
scoreboard players set #served lookout.var 0
execute if entity @a[tag=lookout.cook,limit=1] run scoreboard players set #served lookout.var 1
execute if entity @a[tag=lookout.cook,limit=1] as @a[tag=lookout.cook,limit=1] run function lookout:oven/serve
execute if score #served lookout.var matches 0 as @p run function lookout:oven/serve
