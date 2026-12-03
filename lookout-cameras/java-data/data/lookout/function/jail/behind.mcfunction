execute store result score #cy lookout.var run data get entity @s Pos[1] 100
execute facing entity @n[type=minecraft:marker,tag=lookout.behind] feet run tp @s ^ ^ ^0.28
execute store result entity @s Pos[1] double 0.01 run scoreboard players get #cy lookout.var
execute at @s if block ~ ~-1 ~ #minecraft:air run tp @s ~ ~-1 ~
execute at @s if block ~ ~-1 ~ #minecraft:air run tp @s ~ ~-1 ~
execute at @s unless block ~ ~ ~ #minecraft:air unless block ~ ~ ~ #minecraft:leaves unless block ~ ~ ~ minecraft:short_grass unless block ~ ~ ~ minecraft:tall_grass unless block ~ ~ ~ minecraft:fern unless block ~ ~ ~ minecraft:snow run tp @s ~ ~1 ~
execute at @s unless block ~ ~ ~ #minecraft:air unless block ~ ~ ~ #minecraft:leaves unless block ~ ~ ~ minecraft:short_grass unless block ~ ~ ~ minecraft:tall_grass unless block ~ ~ ~ minecraft:fern unless block ~ ~ ~ minecraft:snow run tp @s ~ ~1 ~
execute facing entity @n[type=minecraft:marker,tag=lookout.behind] feet rotated ~ 0 run tp @s ~ ~ ~ ~ ~
