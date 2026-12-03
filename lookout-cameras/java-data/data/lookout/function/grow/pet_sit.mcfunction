execute if entity @s[tag=lookout.sit] run tag @s add lookout.wasit
execute if entity @s[tag=lookout.wasit] run tag @s remove lookout.sit
execute if entity @s[tag=lookout.wasit] run data modify entity @s Sitting set value 0b
execute if entity @s[tag=lookout.wasit] run tellraw @a[tag=lookout.releaser,limit=1] [{"selector":"@s"},{"text":" follows you.","color":"gold"}]
execute if entity @s[tag=!lookout.wasit] run tag @s add lookout.sit
execute if entity @s[tag=!lookout.wasit] run data modify entity @s Sitting set value 1b
execute if entity @s[tag=!lookout.wasit] run tellraw @a[tag=lookout.releaser,limit=1] [{"selector":"@s"},{"text":" sits down.","color":"gold"}]
execute if entity @s[tag=lookout.potato] run function lookout:grow/potato_say
tag @s remove lookout.wasit
