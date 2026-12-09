execute at @s facing entity @a[tag=lookout.herder,limit=1] feet rotated ~ 0 positioned ^ ^ ^0.4 run tp @s ~ ~ ~
execute at @s if block ~ ~-1 ~ #minecraft:air run tp @s ~ ~-1 ~
execute at @s if block ~ ~-1 ~ #minecraft:air run tp @s ~ ~-1 ~
execute at @s unless block ~ ~ ~ #minecraft:air unless block ~ ~ ~ #minecraft:leaves unless block ~ ~ ~ minecraft:short_grass unless block ~ ~ ~ minecraft:tall_grass unless block ~ ~ ~ minecraft:fern unless block ~ ~ ~ minecraft:snow unless block ~ ~ ~ minecraft:moss_carpet unless block ~ ~ ~ minecraft:pink_petals run tp @s ~ ~1 ~
execute at @s facing entity @a[tag=lookout.herder,limit=1] feet rotated ~ 0 run tp @s ~ ~ ~ ~ ~
