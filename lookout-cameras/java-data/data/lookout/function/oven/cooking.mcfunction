scoreboard players remove @s lookout.term 1
particle minecraft:campfire_cosy_smoke ~ ~ ~ 0.15 0.25 0.15 0.01 2
execute if score @s lookout.term matches 60 run playsound minecraft:block.campfire.crackle block @a ~ ~ ~ 0.6 1
execute if score @s lookout.term matches 40 run tellraw @a[tag=lookout.cook] {"text":"The crust is puffing.","color":"gold"}
execute if score @s lookout.term matches 40 run playsound minecraft:block.campfire.crackle block @a ~ ~ ~ 0.6 1
execute if score @s lookout.term matches 20 run playsound minecraft:block.campfire.crackle block @a ~ ~ ~ 0.6 1.1
execute if score @s lookout.term matches 0 run function lookout:oven/done
