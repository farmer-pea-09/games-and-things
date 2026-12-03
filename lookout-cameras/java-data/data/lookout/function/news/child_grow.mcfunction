scoreboard players operation #id lookout.kid = @s lookout.kid
execute as @e[type=minecraft:villager,tag=lookout.guide] if score @s lookout.kid = #id lookout.kid run kill @s
execute as @a if score @s lookout.kid = #id lookout.kid run tag @s add lookout.papa
execute unless entity @a[tag=lookout.papa,limit=1] run scoreboard players set @s lookout.grow 200
execute unless entity @a[tag=lookout.papa,limit=1] run return 0
scoreboard players set #built lookout.var 0
execute at @a[tag=lookout.papa,limit=1] if entity @e[type=minecraft:marker,tag=lookout.home,distance=..48] at @n[type=minecraft:marker,tag=lookout.home,distance=..48] run function lookout:news/cottage_seek
execute if score #built lookout.var matches 0 at @a[tag=lookout.papa,limit=1] run function lookout:news/cottage_seek
execute if score #built lookout.var matches 0 run scoreboard players set @s lookout.grow 200
execute if score #built lookout.var matches 0 unless entity @s[tag=lookout.waitspot] run tellraw @a[tag=lookout.papa] {"text":"Your child is grown, but needs open ground beside your house.","color":"gray"}
execute if score #built lookout.var matches 0 run tag @s add lookout.waitspot
tag @a[tag=lookout.papa] remove lookout.papa
