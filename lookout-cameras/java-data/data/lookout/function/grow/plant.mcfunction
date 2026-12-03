scoreboard players operation #id lookout.pet = @s lookout.pet
scoreboard players set #have lookout.var 0
execute if score #kind lookout.var matches 1 as @e[tag=lookout.mossbit] if score @s lookout.pet = #id lookout.pet run scoreboard players set #have lookout.var 1
execute if score #kind lookout.var matches 2 as @e[tag=lookout.dewling] if score @s lookout.pet = #id lookout.pet run scoreboard players set #have lookout.var 1
execute if score #kind lookout.var matches 3 as @e[tag=lookout.pufflet] if score @s lookout.pet = #id lookout.pet run scoreboard players set #have lookout.var 1
execute if score #kind lookout.var matches 4 as @e[tag=lookout.potato] if score @s lookout.pet = #id lookout.pet run scoreboard players set #have lookout.var 1
execute if score #kind lookout.var matches 5 as @e[tag=lookout.pea] if score @s lookout.pet = #id lookout.pet run scoreboard players set #have lookout.var 1
execute if score #kind lookout.var matches 6 as @e[tag=lookout.wheat] if score @s lookout.pet = #id lookout.pet run scoreboard players set #have lookout.var 1
execute if score #kind lookout.var matches 7 as @e[tag=lookout.sunflower] if score @s lookout.pet = #id lookout.pet run scoreboard players set #have lookout.var 1
execute if score #kind lookout.var matches 8 as @e[tag=lookout.minicreeper] if score @s lookout.pet = #id lookout.pet run scoreboard players set #have lookout.var 1
execute if score #kind lookout.var matches 1 as @e[type=minecraft:marker,tag=lookout.sprout,scores={lookout.type=1}] if score @s lookout.pet = #id lookout.pet run scoreboard players set #have lookout.var 1
execute if score #kind lookout.var matches 2 as @e[type=minecraft:marker,tag=lookout.sprout,scores={lookout.type=2}] if score @s lookout.pet = #id lookout.pet run scoreboard players set #have lookout.var 1
execute if score #kind lookout.var matches 3 as @e[type=minecraft:marker,tag=lookout.sprout,scores={lookout.type=3}] if score @s lookout.pet = #id lookout.pet run scoreboard players set #have lookout.var 1
execute if score #kind lookout.var matches 4 as @e[type=minecraft:marker,tag=lookout.sprout,scores={lookout.type=4}] if score @s lookout.pet = #id lookout.pet run scoreboard players set #have lookout.var 1
execute if score #kind lookout.var matches 5 as @e[type=minecraft:marker,tag=lookout.sprout,scores={lookout.type=5}] if score @s lookout.pet = #id lookout.pet run scoreboard players set #have lookout.var 1
execute if score #kind lookout.var matches 6 as @e[type=minecraft:marker,tag=lookout.sprout,scores={lookout.type=6}] if score @s lookout.pet = #id lookout.pet run scoreboard players set #have lookout.var 1
execute if score #kind lookout.var matches 7 as @e[type=minecraft:marker,tag=lookout.sprout,scores={lookout.type=7}] if score @s lookout.pet = #id lookout.pet run scoreboard players set #have lookout.var 1
execute if score #kind lookout.var matches 8 as @e[type=minecraft:marker,tag=lookout.sprout,scores={lookout.type=8}] if score @s lookout.pet = #id lookout.pet run scoreboard players set #have lookout.var 1
execute if score #have lookout.var matches 1 run tellraw @s {"text":"You already have that pet planted or grown.","color":"gray"}
execute if score #have lookout.var matches 1 run return 0
execute anchored eyes positioned ^ ^ ^1.5 run function lookout:grow/plant_at
