execute unless entity @e[type=minecraft:marker,tag=lookout.shop] if entity @e[type=minecraft:marker,tag=lookout.cell] as @e[type=minecraft:marker,tag=lookout.cell,limit=1] at @s run function lookout:shop/seek
execute if entity @e[type=minecraft:marker,tag=lookout.shop] run function lookout:shop/hours
execute if score #open lookout.var matches 1 as @e[type=minecraft:villager,tag=lookout.seller] at @s run function lookout:shop/work
execute unless score #open lookout.var matches 1 as @e[type=minecraft:villager,tag=lookout.seller] at @s run function lookout:shop/rest
execute as @e[type=minecraft:marker,tag=lookout.stall,scores={lookout.cool=1..}] run scoreboard players remove @s lookout.cool 1
execute as @e[type=minecraft:marker,tag=lookout.stall] unless score @s lookout.cool matches 1.. at @s if block ~ ~ ~ minecraft:stone_button[powered=true] run function lookout:shop/buy
