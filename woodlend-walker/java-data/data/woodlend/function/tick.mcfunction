execute as @a unless score @s woodlend.kitted matches 1 run function woodlend:kit
scoreboard players remove @a[scores={woodlend.cool=1..}] woodlend.cool 1
execute as @a[scores={woodlend.rod=1..}] at @s run kill @e[type=minecraft:fishing_bobber,distance=..32]
execute as @a[scores={woodlend.rod=1..}] at @s rotated ~ 0 run function woodlend:summon
scoreboard players set @a[scores={woodlend.rod=1..}] woodlend.rod 0
execute as @a[scores={woodlend.ball=1..}] at @s run kill @e[type=minecraft:snowball,distance=..32]
execute as @a[scores={woodlend.ball=1..}] at @s rotated ~ 0 run function woodlend:summon_potato
scoreboard players set @a[scores={woodlend.ball=1..}] woodlend.ball 0
execute as @a[scores={woodlend.horn=1..}] at @s rotated ~ 0 run function woodlend:summon_snow
scoreboard players set @a[scores={woodlend.horn=1..}] woodlend.horn 0
execute as @a[scores={woodlend.bottle=1..}] at @s run kill @e[type=minecraft:experience_bottle,distance=..32]
execute as @a[scores={woodlend.bottle=1..}] at @s rotated ~ 0 run function woodlend:summon_elf
scoreboard players set @a[scores={woodlend.bottle=1..}] woodlend.bottle 0
execute as @a[scores={woodlend.wind=1..}] at @s run kill @e[type=minecraft:wind_charge,distance=..32]
execute as @a[scores={woodlend.wind=1..}] at @s rotated ~ 0 run function woodlend:summon_brother
scoreboard players set @a[scores={woodlend.wind=1..}] woodlend.wind 0
execute as @e[type=minecraft:wolf,tag=woodlend] at @s run function woodlend:mob
execute as @e[type=minecraft:item_display,tag=woodlend.model] at @s run function woodlend:model
