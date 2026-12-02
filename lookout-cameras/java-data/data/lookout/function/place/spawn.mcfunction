execute store result score #count lookout.var run data get storage lookout:data cameras
execute if score #count lookout.var matches 250.. run tellraw @s {"text":"Lookout can only keep 250 cameras. Remove one from the tablet.","color":"red"}
execute if score #count lookout.var matches 250.. run return 0
tag @s add lookout.placer
data modify storage lookout:new public set value 1b
execute if score @s lookout.type matches 1 run data modify storage lookout:new type set value "dome"
execute if score @s lookout.type matches 2 run data modify storage lookout:new type set value "night"
execute if score @s lookout.type matches 3 run data modify storage lookout:new type set value "spy"
execute if score @s lookout.type matches 4 run data modify storage lookout:new type set value "plush"
execute if score @s lookout.type matches 5 run data modify storage lookout:new type set value "mob"
execute if score @s lookout.type matches 6 run data modify storage lookout:new type set value "block"
execute if score @s lookout.type matches 7 run data modify storage lookout:new type set value "thermal"
execute if score @s lookout.type matches 1 run data modify storage lookout:new name set value '{"text":"Dome Camera","color":"aqua"}'
execute if score @s lookout.type matches 2 run data modify storage lookout:new name set value '{"text":"Night Camera","color":"green"}'
execute if score @s lookout.type matches 3 run data modify storage lookout:new name set value '{"text":"Spy Camera","color":"red"}'
execute if score @s lookout.type matches 4 run data modify storage lookout:new name set value '{"text":"Plush Camera","color":"gold"}'
execute if score @s lookout.type matches 5 run data modify storage lookout:new name set value '{"text":"Mob Camera","color":"green"}'
execute if score @s lookout.type matches 6 run data modify storage lookout:new name set value '{"text":"Block Camera","color":"gray"}'
execute if score @s lookout.type matches 7 run data modify storage lookout:new name set value '{"text":"Thermal Camera","color":"red"}'
execute if data entity @s SelectedItem.components."minecraft:custom_name" run data modify storage lookout:new name set from entity @s SelectedItem.components."minecraft:custom_name"
data modify storage lookout:new owner set from entity @s UUID
data modify storage lookout:new friends set value []
data modify storage lookout:new dim set from entity @s Dimension
execute store result score #yaw lookout.var run data get entity @s Rotation[0] 10
execute store result score #pitch lookout.var run data get entity @s Rotation[1] 10
execute store result storage lookout:new yaw float 0.1 run scoreboard players get #yaw lookout.var
execute store result storage lookout:new pitch float 0.1 run scoreboard players get #pitch lookout.var
execute if score @s lookout.type matches 1 run function lookout:place/summon_dome
execute if score @s lookout.type matches 2 run function lookout:place/summon_night
execute if score @s lookout.type matches 3 run function lookout:place/summon_spy
execute if score @s lookout.type matches 4 run function lookout:place/summon_plush
execute if score @s lookout.type matches 5 run function lookout:place/summon_mob
execute if score @s lookout.type matches 6 run function lookout:place/summon_block
execute if score @s lookout.type matches 7 run function lookout:place/summon_thermal
data modify entity @e[type=minecraft:item_display,tag=lookout.new,limit=1,sort=nearest] item.components."minecraft:custom_data".owner set from storage lookout:new owner
execute as @e[type=minecraft:item_display,tag=lookout.new,limit=1,sort=nearest] at @s rotated as @a[tag=lookout.placer,limit=1] run tp @s ~ ~ ~ ~180 ~
execute as @e[type=minecraft:interaction,tag=lookout.new,limit=1,sort=nearest] at @s rotated as @a[tag=lookout.placer,limit=1] run tp @s ~ ~ ~ ~ ~
execute store result storage lookout:new x double 0.001 run data get entity @e[type=minecraft:item_display,tag=lookout.new,limit=1,sort=nearest] Pos[0] 1000
execute store result storage lookout:new y double 0.001 run data get entity @e[type=minecraft:item_display,tag=lookout.new,limit=1,sort=nearest] Pos[1] 1000
execute store result storage lookout:new z double 0.001 run data get entity @e[type=minecraft:item_display,tag=lookout.new,limit=1,sort=nearest] Pos[2] 1000
scoreboard players add #next lookout.id 1
scoreboard players operation @e[tag=lookout.new] lookout.id = #next lookout.id
execute store result storage lookout:new id int 1 run scoreboard players get #next lookout.id
tag @e[tag=lookout.new] add lookout.cam
tag @e[tag=lookout.new] remove lookout.new
data modify storage lookout:data cameras append from storage lookout:new
playsound minecraft:block.iron_trapdoor.close block @a ~ ~ ~ 0.7 1.3
tellraw @s {"text":"Camera placed. Use the tablet to watch it.","color":"green"}
execute if entity @s[gamemode=!creative] run function lookout:place/consume
tag @s remove lookout.placer
