execute unless entity @e[tag=lookout.target,limit=1] run tag @e[type=#lookout:threat,tag=!lookout.tamed,distance=..12,sort=nearest,limit=1] add lookout.target
execute unless entity @e[tag=lookout.target,limit=1] run return 0
scoreboard players set @s lookout.cool 40
summon minecraft:marker ~ ~1.2 ~ {Tags:["lookout.aim"]}
execute as @e[type=minecraft:marker,tag=lookout.aim,limit=1] at @s run tp @s ~ ~ ~ facing entity @e[tag=lookout.target,limit=1] eyes
execute at @e[type=minecraft:marker,tag=lookout.aim,limit=1] run summon minecraft:marker ^ ^ ^1 {Tags:["lookout.aim2"]}
execute store result score #ax lookout.x run data get entity @e[type=minecraft:marker,tag=lookout.aim,limit=1] Pos[0] 100
execute store result score #ay lookout.y run data get entity @e[type=minecraft:marker,tag=lookout.aim,limit=1] Pos[1] 100
execute store result score #az lookout.z run data get entity @e[type=minecraft:marker,tag=lookout.aim,limit=1] Pos[2] 100
execute store result score #bx lookout.x run data get entity @e[type=minecraft:marker,tag=lookout.aim2,limit=1] Pos[0] 100
execute store result score #by lookout.y run data get entity @e[type=minecraft:marker,tag=lookout.aim2,limit=1] Pos[1] 100
execute store result score #bz lookout.z run data get entity @e[type=minecraft:marker,tag=lookout.aim2,limit=1] Pos[2] 100
scoreboard players operation #bx lookout.x -= #ax lookout.x
scoreboard players operation #by lookout.y -= #ay lookout.y
scoreboard players operation #bz lookout.z -= #az lookout.z
execute at @e[type=minecraft:marker,tag=lookout.aim2,limit=1] run summon minecraft:arrow ~ ~ ~ {life:1000s,damage:5d,pickup:0b,Tags:["lookout.shot"]}
execute store result entity @e[type=minecraft:arrow,tag=lookout.shot,limit=1] Motion[0] double 0.008 run scoreboard players get #bx lookout.x
execute store result entity @e[type=minecraft:arrow,tag=lookout.shot,limit=1] Motion[1] double 0.008 run scoreboard players get #by lookout.y
execute store result entity @e[type=minecraft:arrow,tag=lookout.shot,limit=1] Motion[2] double 0.008 run scoreboard players get #bz lookout.z
tag @e[type=minecraft:arrow,tag=lookout.shot] remove lookout.shot
kill @e[type=minecraft:marker,tag=lookout.aim]
kill @e[type=minecraft:marker,tag=lookout.aim2]
tag @e[tag=lookout.target] remove lookout.target
playsound minecraft:entity.arrow.shoot block @a ~ ~ ~ 0.7 1.3
