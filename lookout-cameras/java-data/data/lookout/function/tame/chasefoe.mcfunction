execute at @s facing entity @n[tag=lookout.foe] feet rotated ~ 0 positioned ^ ^ ^0.45 run tp @s ~ ~ ~
execute at @s if block ~ ~-1 ~ #minecraft:air run tp @s ~ ~-1 ~
execute at @s if block ~ ~-1 ~ #minecraft:air run tp @s ~ ~-1 ~
execute at @s unless block ~ ~ ~ #minecraft:air unless block ~ ~ ~ #minecraft:leaves unless block ~ ~ ~ minecraft:short_grass unless block ~ ~ ~ minecraft:tall_grass unless block ~ ~ ~ minecraft:fern unless block ~ ~ ~ minecraft:snow unless block ~ ~ ~ minecraft:moss_carpet unless block ~ ~ ~ minecraft:pink_petals run tp @s ~ ~1 ~
execute at @s facing entity @n[tag=lookout.foe] feet rotated ~ 0 run tp @s ~ ~ ~ ~ ~
