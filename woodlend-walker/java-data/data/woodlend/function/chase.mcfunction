scoreboard players operation #id woodlend.id = @s woodlend.id
execute as @e[type=minecraft:marker,tag=woodlend.food] if score @s woodlend.id = #id woodlend.id run tag @s add woodlend.this
execute as @e[type=minecraft:pig,tag=woodlend.bait] if score @s woodlend.id = #id woodlend.id run tag @s add woodlend.thispig
execute unless entity @e[type=minecraft:marker,tag=woodlend.this] run function woodlend:abort
scoreboard players set #still woodlend.var 0
execute at @e[type=minecraft:marker,tag=woodlend.this,limit=1] if block ~ ~ ~ #woodlend:food run scoreboard players set #still woodlend.var 1
execute at @e[type=minecraft:marker,tag=woodlend.this,limit=1] if block ~ ~ ~ #woodlend:potato_food run scoreboard players set #still woodlend.var 1
execute at @e[type=minecraft:marker,tag=woodlend.this,limit=1] if block ~ ~ ~ #woodlend:snow_food run scoreboard players set #still woodlend.var 1
execute at @e[type=minecraft:marker,tag=woodlend.this,limit=1] if block ~ ~ ~ #woodlend:elf_food run scoreboard players set #still woodlend.var 1
execute if score #still woodlend.var matches 0 run function woodlend:abort
execute if score #still woodlend.var matches 1 at @e[type=minecraft:marker,tag=woodlend.this,limit=1] if entity @s[distance=..3.5] run function woodlend:eat
execute if entity @s[tag=woodlend.eating] at @e[type=minecraft:marker,tag=woodlend.this,limit=1] run tp @e[type=minecraft:pig,tag=woodlend.thispig,limit=1] ~ ~ ~
execute if entity @s[tag=woodlend.eating] run data modify entity @s AngryAt set from entity @e[type=minecraft:pig,tag=woodlend.thispig,limit=1] UUID
execute if entity @s[tag=woodlend.eating] run data modify entity @s AngerTime set value 1000000
tag @e[tag=woodlend.this] remove woodlend.this
tag @e[tag=woodlend.thispig] remove woodlend.thispig
