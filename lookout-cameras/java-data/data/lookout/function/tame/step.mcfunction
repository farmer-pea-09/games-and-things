function lookout:tame/show
execute if entity @s[type=minecraft:creeper] run data merge entity @s {ExplosionRadius:0b,ignited:0b,Fuse:32767}
scoreboard players operation #id lookout.pet = @s lookout.pet
execute as @a if score @s lookout.pet = #id lookout.pet run tag @s add lookout.herder
execute unless entity @a[tag=lookout.herder,limit=1] unless score @s lookout.pet matches 1.. as @p run function lookout:grow/id
execute unless entity @a[tag=lookout.herder,limit=1] unless score @s lookout.pet matches 1.. run scoreboard players operation @s lookout.pet = @p lookout.pet
execute unless entity @a[tag=lookout.herder,limit=1] unless score @s lookout.pet matches 1.. if entity @p run tag @p add lookout.herder
execute unless entity @a[tag=lookout.herder,limit=1] run return 0
execute if entity @s[type=#minecraft:undead] run effect give @s minecraft:fire_resistance 4 0 true
execute if entity @s[tag=lookout.stay] run data merge entity @s {NoAI:1b,PersistenceRequired:1b}
execute if entity @s[tag=lookout.stay,tag=lookout.guard] run tag @n[type=#lookout:threat,tag=!lookout.tamed,distance=..6] add lookout.foe
execute if entity @s[tag=lookout.stay] if entity @e[tag=lookout.foe,limit=1] unless score @s lookout.cool matches 1.. run function lookout:tame/bite
execute if entity @s[tag=lookout.stay] run tag @e[tag=lookout.foe] remove lookout.foe
execute if entity @s[tag=lookout.stay] run tag @a[tag=lookout.herder] remove lookout.herder
execute if entity @s[tag=lookout.stay] run return 0
execute if entity @s[tag=lookout.guard] at @a[tag=lookout.herder,limit=1] run tag @n[type=#lookout:threat,tag=!lookout.tamed,distance=..12] add lookout.foe
execute if entity @e[tag=lookout.foe,limit=1] run function lookout:tame/guard
tag @e[tag=lookout.foe] remove lookout.foe
execute unless entity @a[tag=lookout.herder,limit=1] run return 0
data merge entity @s {PersistenceRequired:1b}
execute unless entity @a[tag=lookout.herder,distance=..24] at @a[tag=lookout.herder,limit=1] rotated ~ 0 run tp @s ^ ^ ^-3
execute if entity @a[tag=lookout.herder,distance=10..] run data merge entity @s {NoAI:1b}
execute if entity @a[tag=lookout.herder,distance=10..] run function lookout:tame/chase
execute if entity @a[tag=lookout.herder,distance=..10] if entity @s[tag=lookout.guard] run data merge entity @s {NoAI:1b}
execute if entity @a[tag=lookout.herder,distance=..10] if entity @s[tag=lookout.guard] store result score #roll lookout.var run random value 0..24
execute if entity @a[tag=lookout.herder,distance=..10] if entity @s[tag=lookout.guard] if score #roll lookout.var matches 0 run function lookout:tame/wander
execute if entity @a[tag=lookout.herder,distance=..10] if entity @s[tag=!lookout.guard] run data remove entity @s NoAI
tag @a[tag=lookout.herder] remove lookout.herder
