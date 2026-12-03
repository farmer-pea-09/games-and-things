scoreboard players set #fired lookout.var 1
execute if score @s lookout.cool matches 1.. run tellraw @a[tag=lookout.passer,limit=1] {"text":"The aim turret is still cooling down.","color":"red"}
execute if score @s lookout.cool matches 1.. run return 0
scoreboard players set @s lookout.cool 15
execute as @a[tag=lookout.passer,limit=1] at @s anchored eyes run summon minecraft:marker ^ ^ ^12 {Tags:["lookout.mark"]}
execute unless entity @e[type=minecraft:marker,tag=lookout.mark,limit=1] run tellraw @a[tag=lookout.passer,limit=1] {"text":"The aim turret could not find a direction.","color":"red"}
execute unless entity @e[type=minecraft:marker,tag=lookout.mark,limit=1] run return 0
execute store result score #ax lookout.x run data get entity @s Pos[0] 10
execute store result score #ay lookout.y run data get entity @s Pos[1] 10
execute store result score #az lookout.z run data get entity @s Pos[2] 10
execute store result score #bx lookout.x run data get entity @e[type=minecraft:marker,tag=lookout.mark,limit=1] Pos[0] 10
execute store result score #by lookout.y run data get entity @e[type=minecraft:marker,tag=lookout.mark,limit=1] Pos[1] 10
execute store result score #bz lookout.z run data get entity @e[type=minecraft:marker,tag=lookout.mark,limit=1] Pos[2] 10
scoreboard players operation #bx lookout.x -= #ax lookout.x
scoreboard players operation #by lookout.y -= #ay lookout.y
scoreboard players operation #bz lookout.z -= #az lookout.z
execute at @s facing entity @e[type=minecraft:marker,tag=lookout.mark,limit=1] feet positioned ^ ^1.2 ^1.4 run summon minecraft:arrow ~ ~ ~ {pickup:0b,damage:6d,crit:1b,Tags:["lookout.shot"]}
execute store result entity @e[type=minecraft:arrow,tag=lookout.shot,limit=1] Motion[0] double 0.02 run scoreboard players get #bx lookout.x
execute store result entity @e[type=minecraft:arrow,tag=lookout.shot,limit=1] Motion[1] double 0.02 run scoreboard players get #by lookout.y
execute store result entity @e[type=minecraft:arrow,tag=lookout.shot,limit=1] Motion[2] double 0.02 run scoreboard players get #bz lookout.z
particle minecraft:electric_spark ~ ~1 ~ 0.1 0.1 0.1 0.05 8 force
playsound minecraft:entity.arrow.shoot block @a ~ ~ ~ 1 0.8
tellraw @a[tag=lookout.passer,limit=1] {"text":"Aim turret fired.","color":"green"}
tag @e[type=minecraft:arrow,tag=lookout.shot] remove lookout.shot
kill @e[type=minecraft:marker,tag=lookout.mark]
