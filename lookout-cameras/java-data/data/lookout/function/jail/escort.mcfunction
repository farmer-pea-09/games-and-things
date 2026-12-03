data merge entity @s {NoAI:1b,Invulnerable:1b,PersistenceRequired:1b}
scoreboard players operation #id lookout.cuff = @s lookout.cuff
execute as @a if score @s lookout.cuff = #id lookout.cuff run tag @s add lookout.officer
execute unless entity @a[tag=lookout.officer,limit=1] run return 0
execute at @a[tag=lookout.officer,limit=1] unless entity @e[type=minecraft:marker,tag=lookout.cell,distance=..3] run tag @s remove lookout.fulltold
execute at @a[tag=lookout.officer,limit=1] if entity @e[type=minecraft:marker,tag=lookout.cell,distance=..3] run function lookout:jail/lockup
execute if entity @s[tag=lookout.inmate] run tag @a[tag=lookout.officer] remove lookout.officer
execute if entity @s[tag=lookout.inmate] run return 0
execute unless entity @a[tag=lookout.officer,distance=..12] at @a[tag=lookout.officer,limit=1] rotated ~ 0 run tp @s ^ ^ ^-2
execute at @a[tag=lookout.officer,limit=1] rotated ~ 0 run summon minecraft:marker ^ ^ ^-2.2 {Tags:["lookout.behind"]}
execute if entity @e[type=minecraft:marker,tag=lookout.behind,distance=..1.5] run kill @e[type=minecraft:marker,tag=lookout.behind]
execute if entity @e[type=minecraft:marker,tag=lookout.behind,limit=1] run function lookout:jail/behind
kill @e[type=minecraft:marker,tag=lookout.behind]
tag @a[tag=lookout.officer] remove lookout.officer
