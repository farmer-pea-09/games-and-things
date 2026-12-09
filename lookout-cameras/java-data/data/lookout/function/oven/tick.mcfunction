execute unless entity @e[type=minecraft:marker,tag=lookout.oven] if entity @e[type=minecraft:marker,tag=lookout.cell] as @e[type=minecraft:marker,tag=lookout.cell,limit=1] at @s run function lookout:oven/seek
execute as @e[type=minecraft:marker,tag=lookout.oven,tag=!lookout.cookspot] at @s run function lookout:oven/cookspot
execute as @e[type=minecraft:marker,tag=lookout.ovenorder,scores={lookout.cool=1..}] run scoreboard players remove @s lookout.cool 1
execute as @e[type=minecraft:marker,tag=lookout.ovenbake,scores={lookout.cool=1..}] run scoreboard players remove @s lookout.cool 1
execute as @e[type=minecraft:marker,tag=lookout.ovenorder] unless score @s lookout.cool matches 1.. at @s if block ~ ~ ~ minecraft:stone_button[powered=true] run function lookout:oven/order
execute as @e[type=minecraft:marker,tag=lookout.ovenbake] unless score @s lookout.cool matches 1.. at @s if block ~ ~ ~ minecraft:stone_button[powered=true] as @p[distance=..5] at @s run function lookout:oven/bake
execute as @e[type=minecraft:marker,tag=lookout.ovenbake,scores={lookout.term=1..}] at @s run function lookout:oven/cooking
execute as @e[type=minecraft:interaction,tag=lookout.cookhit] if data entity @s interaction at @s run function lookout:oven/poke
execute as @e[type=minecraft:marker,tag=lookout.delivery] at @s as @a[distance=..3,limit=1] at @s run function lookout:oven/hand
