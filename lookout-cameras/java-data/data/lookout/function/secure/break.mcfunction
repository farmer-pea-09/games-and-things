data remove entity @s attack
scoreboard players operation #id lookout.id = @s lookout.id
execute as @e[tag=lookout.gadget] if score @s lookout.id = #id lookout.id run tag @s add lookout.breaking
execute as @e[type=minecraft:item_display,tag=lookout.breaking,tag=lookout.open,limit=1] run function lookout:secure/secret_prep
execute as @e[tag=lookout.breaking,tag=lookout.pulsing] at @s if block ~ ~ ~ minecraft:redstone_block run setblock ~ ~ ~ minecraft:air
execute as @e[type=minecraft:item_display,tag=lookout.breaking,limit=1] run function lookout:secure/refund
kill @e[tag=lookout.breaking]
playsound minecraft:block.metal.break block @a ~ ~ ~ 0.6 1.1
