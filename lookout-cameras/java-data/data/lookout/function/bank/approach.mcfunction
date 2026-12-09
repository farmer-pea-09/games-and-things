execute facing entity @n[type=minecraft:marker,tag=lookout.vault] feet if block ^ ^ ^0.45 #minecraft:air if block ^ ^1 ^0.45 #minecraft:air run tp @s ^ ^ ^0.28
execute facing entity @n[type=minecraft:marker,tag=lookout.vault] feet if block ^ ^ ^0.45 minecraft:iron_door run tp @s ^ ^ ^0.28
execute if entity @e[type=minecraft:marker,tag=lookout.vault,distance=..2.2] run function lookout:bank/steal
