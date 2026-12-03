data modify entity @e[type=minecraft:item_display,tag=lookout.new,limit=1,sort=nearest] item.components."minecraft:custom_data".owner set from entity @s UUID
execute store result score @e[type=minecraft:item_display,tag=lookout.new,limit=1,sort=nearest] lookout.cyaw run data get entity @s Rotation[0] 10
execute store result score @e[type=minecraft:item_display,tag=lookout.new,limit=1,sort=nearest] lookout.cpitch run data get entity @s Rotation[1] 10
scoreboard players add #next lookout.id 1
scoreboard players operation @e[tag=lookout.new] lookout.id = #next lookout.id
scoreboard players operation @e[tag=lookout.new] lookout.type = @s lookout.type
scoreboard players set #found lookout.var 0
execute if score @s lookout.type matches 10 run function lookout:secure/link_beam
execute if score @s lookout.type matches 8 run tellraw @s {"text":"Door lock placed. Leave it in an empty block beside an iron door.","color":"green"}
execute if score @s lookout.type matches 9 run tellraw @s {"text":"Wall monitor placed. Use it to watch your nearest camera.","color":"green"}
execute if score @s lookout.type matches 10 if score #found lookout.var matches 0 run tellraw @s {"text":"Beam post placed. Place a second one within 16 blocks.","color":"green"}
execute if score @s lookout.type matches 11 run tellraw @s {"text":"Signal box placed. A tripped beam powers this spot for a moment.","color":"green"}
execute if score @s lookout.type matches 12 run tellraw @s {"text":"Sentry placed. It shoots when your beam is tripped.","color":"green"}
execute if score @s lookout.type matches 13 run tellraw @s {"text":"Hover drone placed. A tripped beam sends it to glow hostiles.","color":"green"}
execute if score @s lookout.type matches 14 run tellraw @s {"text":"Aim turret placed. Use an aim remote to fire it.","color":"green"}
execute if score @s lookout.type matches 15 run tellraw @s {"text":"Stun plate placed. Hostiles on it slow down. You can walk across it.","color":"green"}
playsound minecraft:block.metal.place block @a ~ ~ ~ 0.7 1.2
execute if entity @s[gamemode=!creative] run function lookout:place/consume
tag @e[tag=lookout.new] remove lookout.new
