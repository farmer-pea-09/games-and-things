execute as @e[type=minecraft:villager,tag=lookout.guide] if score @s lookout.kid = #id lookout.kid run tag @s add lookout.thisguide
execute unless entity @e[type=minecraft:villager,tag=lookout.thisguide,limit=1] run function lookout:news/child_summon
execute at @s facing entity @a[tag=lookout.papa,limit=1] feet run tp @e[type=minecraft:villager,tag=lookout.thisguide,limit=1] ^ ^ ^3
execute as @e[type=minecraft:villager,tag=lookout.thisguide,limit=1] at @s run function lookout:news/guide_place
effect give @e[type=minecraft:villager,tag=lookout.thisguide] minecraft:invisibility infinite 0 true
tag @e[type=minecraft:villager,tag=lookout.thisguide] remove lookout.thisguide
