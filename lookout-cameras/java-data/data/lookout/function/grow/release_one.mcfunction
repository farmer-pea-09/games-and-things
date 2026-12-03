tellraw @a[tag=lookout.releaser,limit=1] [{"selector":"@s"},{"text":" is released.","color":"yellow"}]
scoreboard players operation #sid lookout.self = @s lookout.self
execute as @e[type=minecraft:item_display,tag=lookout.petshow] if score @s lookout.self = #sid lookout.self run kill @s
execute as @e[type=minecraft:interaction,tag=lookout.pethit] if score @s lookout.self = #sid lookout.self run kill @s
particle minecraft:happy_villager ~ ~0.5 ~ 0.3 0.4 0.3 0 12
playsound minecraft:entity.player.levelup neutral @a ~ ~ ~ 0.4 1.4
tag @s remove lookout.releasepet
kill @s
