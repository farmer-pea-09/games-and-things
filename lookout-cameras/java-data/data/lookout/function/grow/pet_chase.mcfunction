execute if entity @a[tag=lookout.gardener,distance=6..] at @a[tag=lookout.gardener,limit=1] rotated ~ 0 positioned ^ ^ ^-1.5 run tp @s ~ ~ ~
execute at @s if entity @a[tag=lookout.gardener,distance=1.6..] facing entity @a[tag=lookout.gardener,limit=1] feet rotated ~ 0 positioned ^ ^ ^0.8 run tp @s ~ ~ ~
execute at @s if block ~ ~-0.3 ~ #minecraft:air run tp @s ~ ~-1 ~
execute at @s unless block ~ ~ ~ #minecraft:air unless block ~ ~ ~ #minecraft:leaves unless block ~ ~ ~ minecraft:short_grass unless block ~ ~ ~ minecraft:tall_grass unless block ~ ~ ~ minecraft:fern unless block ~ ~ ~ minecraft:snow unless block ~ ~ ~ minecraft:moss_carpet unless block ~ ~ ~ minecraft:pink_petals unless block ~ ~ ~ minecraft:torchflower unless block ~ ~ ~ minecraft:torchflower_crop run tp @s ~ ~1 ~
execute at @s facing entity @a[tag=lookout.gardener,limit=1] feet rotated ~ 0 run tp @s ~ ~ ~ ~ ~
scoreboard players operation #sid lookout.self = @s lookout.self
execute as @e[type=minecraft:item_display,tag=lookout.petshow] if score @s lookout.self = #sid lookout.self run tag @s add lookout.shown
execute at @s rotated ~ 0 as @e[type=minecraft:item_display,tag=lookout.shown,limit=1] run tp @s ~ ~0.5 ~ ~ ~
tag @e[type=minecraft:item_display,tag=lookout.shown] remove lookout.shown
