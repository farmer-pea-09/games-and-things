summon minecraft:wolf ~ ~ ~ {Tags:["lookout.pet","lookout.freshwolf"],CustomNameVisible:1b,PersistenceRequired:1b,Invulnerable:1b,Silent:1b,Sitting:0b,attributes:[{id:"minecraft:scale",base:1},{id:"minecraft:attack_damage",base:0},{id:"minecraft:follow_range",base:32}],active_effects:[{id:"minecraft:invisibility",amplifier:0,duration:-1,show_particles:0b}]}
execute if entity @s[tag=lookout.mossbit] run tag @n[type=minecraft:wolf,tag=lookout.freshwolf] add lookout.mossbit
execute if entity @s[tag=lookout.dewling] run tag @n[type=minecraft:wolf,tag=lookout.freshwolf] add lookout.dewling
execute if entity @s[tag=lookout.pufflet] run tag @n[type=minecraft:wolf,tag=lookout.freshwolf] add lookout.pufflet
execute if entity @s[tag=lookout.potato] run tag @n[type=minecraft:wolf,tag=lookout.freshwolf] add lookout.potato
execute if entity @s[tag=lookout.pea] run tag @n[type=minecraft:wolf,tag=lookout.freshwolf] add lookout.pea
execute if entity @s[tag=lookout.wheat] run tag @n[type=minecraft:wolf,tag=lookout.freshwolf] add lookout.wheat
execute if entity @s[tag=lookout.sunflower] run tag @n[type=minecraft:wolf,tag=lookout.freshwolf] add lookout.sunflower
execute if entity @s[tag=lookout.minicreeper] run tag @n[type=minecraft:wolf,tag=lookout.freshwolf] add lookout.minicreeper
execute if entity @s[tag=lookout.sit] run tag @n[type=minecraft:wolf,tag=lookout.freshwolf] add lookout.sit
data modify entity @n[type=minecraft:wolf,tag=lookout.freshwolf] CustomName set from entity @s CustomName
scoreboard players operation @n[type=minecraft:wolf,tag=lookout.freshwolf] lookout.pet = @s lookout.pet
scoreboard players operation @n[type=minecraft:wolf,tag=lookout.freshwolf] lookout.self = @s lookout.self
data modify entity @n[type=minecraft:wolf,tag=lookout.freshwolf] Owner set from entity @a[tag=lookout.gardener,limit=1] UUID
execute if entity @n[type=minecraft:wolf,tag=lookout.freshwolf,tag=lookout.sit] run data modify entity @n[type=minecraft:wolf,tag=lookout.freshwolf] Sitting set value 1b
execute if entity @n[type=minecraft:wolf,tag=lookout.freshwolf,tag=!lookout.sit] run data modify entity @n[type=minecraft:wolf,tag=lookout.freshwolf] Sitting set value 0b
tag @n[type=minecraft:wolf,tag=lookout.freshwolf] remove lookout.freshwolf
tag @a[tag=lookout.gardener] remove lookout.gardener
kill @s
