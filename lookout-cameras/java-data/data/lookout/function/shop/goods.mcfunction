execute if score #kind lookout.var matches 0 run give @s minecraft:bread 4
execute if score #kind lookout.var matches 0 run tellraw @s {"text":"Four loaves, for one emerald.","color":"gold"}
execute if score #kind lookout.var matches 1 run give @s minecraft:lantern 1
execute if score #kind lookout.var matches 1 run tellraw @s {"text":"A lantern, for three emeralds.","color":"gold"}
execute if score #kind lookout.var matches 2 run give @s minecraft:poppy 6
execute if score #kind lookout.var matches 2 run tellraw @s {"text":"Six poppies, for one emerald.","color":"gold"}
execute if score #kind lookout.var matches 3 run give @s minecraft:carrot 8
execute if score #kind lookout.var matches 3 run tellraw @s {"text":"Eight carrots, for one emerald.","color":"gold"}
execute if score #kind lookout.var matches 4 run give @s minecraft:honey_bottle 1
execute if score #kind lookout.var matches 4 run tellraw @s {"text":"A bottle of honey, for two emeralds.","color":"gold"}
execute if score #kind lookout.var matches 5 run give @s minecraft:book 1
execute if score #kind lookout.var matches 5 run tellraw @s {"text":"A book, for two emeralds.","color":"gold"}
playsound minecraft:entity.villager.yes neutral @s
playsound minecraft:entity.experience_orb.pickup player @s
