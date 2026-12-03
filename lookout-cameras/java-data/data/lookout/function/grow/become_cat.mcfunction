summon minecraft:cat ~ ~ ~ {Tags:["lookout.pet","lookout.freshcat","lookout.fedflower"],CustomName:{text:"Pet",color:"gold"},CustomNameVisible:1b,PersistenceRequired:1b,Invulnerable:1b,Silent:1b,Sitting:0b,variant:"minecraft:red",attributes:[{id:"minecraft:follow_range",base:32}]}
execute if entity @s[tag=lookout.mossbit] run tag @n[type=minecraft:cat,tag=lookout.freshcat] add lookout.mossbit
execute if entity @s[tag=lookout.dewling] run tag @n[type=minecraft:cat,tag=lookout.freshcat] add lookout.dewling
execute if entity @s[tag=lookout.pufflet] run tag @n[type=minecraft:cat,tag=lookout.freshcat] add lookout.pufflet
execute if entity @s[tag=lookout.potato] run tag @n[type=minecraft:cat,tag=lookout.freshcat] add lookout.potato
execute if entity @s[tag=lookout.pea] run tag @n[type=minecraft:cat,tag=lookout.freshcat] add lookout.pea
execute if entity @s[tag=lookout.wheat] run tag @n[type=minecraft:cat,tag=lookout.freshcat] add lookout.wheat
execute if entity @s[tag=lookout.sunflower] run tag @n[type=minecraft:cat,tag=lookout.freshcat] add lookout.sunflower
execute if entity @s[tag=lookout.minicreeper] run tag @n[type=minecraft:cat,tag=lookout.freshcat] add lookout.minicreeper
execute if entity @s[tag=lookout.sit] run tag @n[type=minecraft:cat,tag=lookout.freshcat] add lookout.sit
data modify entity @n[type=minecraft:cat,tag=lookout.freshcat] CustomName set from entity @s CustomName
data modify entity @n[type=minecraft:cat,tag=lookout.freshcat] Rotation set from entity @s Rotation
scoreboard players operation @n[type=minecraft:cat,tag=lookout.freshcat] lookout.pet = @s lookout.pet
scoreboard players operation @n[type=minecraft:cat,tag=lookout.freshcat] lookout.self = @s lookout.self
data modify entity @n[type=minecraft:cat,tag=lookout.freshcat] Owner set from entity @s Owner
execute if entity @n[type=minecraft:cat,tag=lookout.freshcat,tag=lookout.sit] run data modify entity @n[type=minecraft:cat,tag=lookout.freshcat] Sitting set value 1b
execute if entity @n[type=minecraft:cat,tag=lookout.freshcat,tag=!lookout.sit] run data modify entity @n[type=minecraft:cat,tag=lookout.freshcat] Sitting set value 0b
tag @n[type=minecraft:cat,tag=lookout.freshcat] remove lookout.freshcat
kill @s
