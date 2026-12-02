execute store result score @s lookout.x run data get entity @s Pos[0] 100
execute store result score @s lookout.y run data get entity @s Pos[1] 100
execute store result score @s lookout.z run data get entity @s Pos[2] 100
execute store result score @s lookout.yaw run data get entity @s Rotation[0] 10
execute store result score @s lookout.pitch run data get entity @s Rotation[1] 10
scoreboard players set @s lookout.gm 0
scoreboard players set @s lookout.dim 0
execute if entity @s[gamemode=creative] run scoreboard players set @s lookout.gm 1
execute if entity @s[gamemode=adventure] run scoreboard players set @s lookout.gm 2
execute if entity @s[gamemode=spectator] run scoreboard players set @s lookout.gm 3
execute if data entity @s {Dimension:"minecraft:the_nether"} run scoreboard players set @s lookout.dim 1
execute if data entity @s {Dimension:"minecraft:the_end"} run scoreboard players set @s lookout.dim 2
