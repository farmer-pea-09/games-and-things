execute if score @s lookout.cool matches 1.. run tellraw @a[distance=..6,limit=1] {"text":"This sprout is still drinking.","color":"gray"}
execute if score @s lookout.cool matches 1.. run return 0
scoreboard players add @s lookout.grow 1
scoreboard players set @s lookout.cool 80
particle minecraft:splash ~ ~0.4 ~ 0.3 0.2 0.3 0 12
playsound minecraft:item.bucket.empty block @a ~ ~ ~ 0.4 1.4
execute if score @s lookout.grow matches ..2 run function lookout:grow/sprout_set
execute if score @s lookout.grow matches ..2 run tellraw @a[distance=..6,limit=1] {"text":"The sprout drinks and grows.","color":"green"}
execute if score @s lookout.grow matches 3.. run function lookout:grow/hatch
