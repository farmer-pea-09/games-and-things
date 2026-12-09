execute as @a[scores={lookout.fedcd=1..}] run scoreboard players remove @s lookout.fedcd 1
execute as @e[type=minecraft:item] if items entity @s contents minecraft:bread at @s if entity @e[type=minecraft:villager,tag=!lookout.guide,distance=..2] if data entity @s Thrower run function lookout:news/feed
execute as @e[type=minecraft:item] if items entity @s contents minecraft:carrot_on_a_stick[minecraft:custom_data~{lookout:{id:"nose"}}] at @s if entity @e[type=minecraft:villager,tag=lookout.nonose,distance=..2] if data entity @s Thrower run function lookout:news/nose_catch
execute as @a[gamemode=!spectator] at @s run function lookout:news/nose_hat
execute as @a[gamemode=!spectator] at @s run function lookout:news/beds
execute as @e[type=minecraft:marker,tag=lookout.pending,scores={lookout.cool=1..}] at @s run function lookout:news/pending_check
execute as @e[type=minecraft:marker,tag=lookout.pending,scores={lookout.cool=..0}] at @s run function lookout:news/pending_end
scoreboard players add #hscan lookout.var 1
execute if score #hscan lookout.var matches 1 as @a[gamemode=!spectator] at @s if entity @e[type=minecraft:villager,distance=..32] run function lookout:news/seen_box
execute if score #hscan lookout.var matches 20 as @a[gamemode=!spectator] at @s run function lookout:news/mayor_scan
execute if score #hscan lookout.var matches 30 as @a[gamemode=!spectator] at @s run function lookout:news/orphan_scan
execute if score #hscan lookout.var matches 35 as @a[gamemode=!spectator] at @s run function lookout:jail/scan
execute as @e[type=minecraft:villager,tag=lookout.child] at @s run function lookout:news/child_step
execute as @e[type=minecraft:villager,tag=lookout.child,scores={lookout.grow=1..}] run scoreboard players remove @s lookout.grow 1
execute as @e[type=minecraft:villager,tag=lookout.child,scores={lookout.grow=..0}] at @s run function lookout:news/child_grow
execute as @a[scores={lookout.adopt=1..}] at @s run function lookout:news/adopt
scoreboard players set @a lookout.adopt 0
scoreboard players enable @a lookout.adopt
execute if score #hscan lookout.var matches 40.. as @a[gamemode=!spectator] at @s if entity @e[type=minecraft:villager,distance=..32] run function lookout:news/seen_box
execute if score #hscan lookout.var matches 40.. run scoreboard players set #hscan lookout.var 0
execute as @a[tag=!lookout.newsready] run scoreboard players operation @s lookout.knew = @s lookout.kills
tag @a[tag=!lookout.newsready] add lookout.newsready
execute as @a[scores={lookout.news=1..}] run scoreboard players remove @s lookout.news 1
execute as @a[gamemode=!spectator] unless score @s lookout.kills = @s lookout.knew at @s run function lookout:news/helped
execute as @a[gamemode=!spectator] at @s run function lookout:news/react
execute as @a at @s run function lookout:news/player
execute as @e[type=minecraft:villager,tag=!lookout.guide,nbt={HurtTime:10s}] at @s run function lookout:news/hurt
execute as @e[type=minecraft:villager,tag=lookout.arrested] at @s run function lookout:jail/escort
execute as @e[tag=lookout.pet] at @s run function lookout:grow/pet_step
execute as @a at @s if entity @e[tag=lookout.pet,distance=..24] unless entity @e[type=minecraft:wolf,tag=woodlend,distance=..32] run function lookout:grow/quiet_player
execute as @e[type=minecraft:item_display,tag=lookout.petshow] run function lookout:grow/pet_model
execute as @e[type=minecraft:interaction,tag=lookout.pethit] run function lookout:grow/pet_hit
execute as @e[tag=lookout.tamed] at @s run function lookout:tame/step
execute as @e[type=minecraft:marker,tag=lookout.sprout] at @s run function lookout:grow/sprout_keep
execute as @e[type=minecraft:marker,tag=lookout.cell,tag=!lookout.wide] at @s run function lookout:jail/widen
function lookout:bank/tick
function lookout:oven/tick
function lookout:shop/tick
execute as @e[type=minecraft:villager,tag=lookout.inmate] at @s run function lookout:jail/hold
execute as @e[type=minecraft:marker,tag=lookout.release] at @s if block ~ ~ ~ minecraft:stone_button[powered=true] run function lookout:jail/release
execute as @e[type=minecraft:text_display,tag=lookout.speech,scores={lookout.cool=..0}] run kill @s
