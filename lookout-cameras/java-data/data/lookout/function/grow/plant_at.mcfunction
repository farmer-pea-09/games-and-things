scoreboard players set #spot lookout.var 0
execute if block ~ ~ ~ #minecraft:air run scoreboard players set #spot lookout.var 1
execute if block ~ ~ ~ minecraft:short_grass run scoreboard players set #spot lookout.var 1
execute if block ~ ~ ~ minecraft:tall_grass run scoreboard players set #spot lookout.var 1
execute if block ~ ~ ~ minecraft:fern run scoreboard players set #spot lookout.var 1
execute if block ~ ~ ~ minecraft:snow run scoreboard players set #spot lookout.var 1
execute if block ~ ~-1 ~ #minecraft:air run scoreboard players set #spot lookout.var 0
execute if block ~ ~-1 ~ minecraft:water run scoreboard players set #spot lookout.var 0
execute if block ~ ~-1 ~ minecraft:lava run scoreboard players set #spot lookout.var 0
execute if entity @e[type=minecraft:marker,tag=lookout.sprout,distance=..2] run scoreboard players set #spot lookout.var 0
execute if score #kind lookout.var matches 7 unless block ~ ~1 ~ #minecraft:air unless block ~ ~1 ~ minecraft:short_grass unless block ~ ~1 ~ minecraft:tall_grass unless block ~ ~1 ~ minecraft:fern unless block ~ ~1 ~ minecraft:snow run scoreboard players set #spot lookout.var 0
execute unless score #spot lookout.var matches 1 run tellraw @s {"text":"Plant this on open ground.","color":"gray"}
execute unless score #spot lookout.var matches 1 run return 0
summon minecraft:marker ~ ~ ~ {Tags:["lookout.sprout","lookout.fresh"]}
scoreboard players operation @e[type=minecraft:marker,tag=lookout.fresh,limit=1] lookout.pet = #id lookout.pet
scoreboard players operation @e[type=minecraft:marker,tag=lookout.fresh,limit=1] lookout.type = #kind lookout.var
scoreboard players set @e[type=minecraft:marker,tag=lookout.fresh,limit=1] lookout.grow 0
execute as @e[type=minecraft:marker,tag=lookout.fresh,limit=1] at @s run function lookout:grow/sprout_set
tag @e[type=minecraft:marker,tag=lookout.fresh] remove lookout.fresh
execute if score #kind lookout.var matches 1 run clear @s minecraft:carrot_on_a_stick[minecraft:custom_data~{lookout:{id:"moss_seed"}}] 1
execute if score #kind lookout.var matches 2 run clear @s minecraft:carrot_on_a_stick[minecraft:custom_data~{lookout:{id:"dew_seed"}}] 1
execute if score #kind lookout.var matches 3 run clear @s minecraft:carrot_on_a_stick[minecraft:custom_data~{lookout:{id:"puff_seed"}}] 1
execute if score #kind lookout.var matches 4 run clear @s minecraft:carrot_on_a_stick[minecraft:custom_data~{lookout:{id:"tater_seed"}}] 1
execute if score #kind lookout.var matches 5 run clear @s minecraft:carrot_on_a_stick[minecraft:custom_data~{lookout:{id:"pea_seed"}}] 1
execute if score #kind lookout.var matches 6 run clear @s minecraft:carrot_on_a_stick[minecraft:custom_data~{lookout:{id:"wheat_seed"}}] 1
execute if score #kind lookout.var matches 7 run clear @s minecraft:carrot_on_a_stick[minecraft:custom_data~{lookout:{id:"sun_seed"}}] 1
execute if score #kind lookout.var matches 8 run clear @s minecraft:carrot_on_a_stick[minecraft:custom_data~{lookout:{id:"mini_seed"}}] 1
playsound minecraft:item.crop.plant block @s ~ ~ ~ 0.8 1
tellraw @s {"text":"Seed planted. Water it three times.","color":"green"}
