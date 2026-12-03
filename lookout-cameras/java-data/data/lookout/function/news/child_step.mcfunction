execute if entity @s[tag=lookout.sit] run data merge entity @s {NoAI:1b,Invulnerable:1b,PersistenceRequired:1b,IsBaby:1b,Age:-999999}
execute if entity @s[tag=lookout.sit] run scoreboard players operation #id lookout.kid = @s lookout.kid
execute if entity @s[tag=lookout.sit] run function lookout:news/child_free
execute if entity @s[tag=lookout.sit] run return 0
scoreboard players operation #id lookout.kid = @s lookout.kid
execute as @a if score @s lookout.kid = #id lookout.kid run tag @s add lookout.papa
execute unless entity @a[tag=lookout.papa,limit=1] run function lookout:news/child_free
execute unless entity @a[tag=lookout.papa,limit=1] run return 0
execute if entity @a[tag=lookout.papa,distance=..4.9] run data merge entity @s {NoAI:0b,Invulnerable:1b,PersistenceRequired:1b,IsBaby:1b,Age:-999999}
execute if entity @a[tag=lookout.papa,distance=..4.9] run function lookout:news/child_free
execute if entity @a[tag=lookout.papa,distance=..4.9] run tag @a[tag=lookout.papa] remove lookout.papa
execute unless entity @a[tag=lookout.papa,limit=1] run return 0
data merge entity @s {NoAI:1b,Invulnerable:1b,PersistenceRequired:1b,IsBaby:1b,Age:-999999}
function lookout:news/child_free
execute unless entity @a[tag=lookout.papa,distance=..20] at @a[tag=lookout.papa,limit=1] rotated ~ 0 run tp @s ^ ^ ^-5
function lookout:news/child_chase
tag @a[tag=lookout.papa] remove lookout.papa
