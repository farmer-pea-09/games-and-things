function lookout:secure/same_owner
execute unless score #diff lookout.var matches 0 run return 0
scoreboard players set #found lookout.var 1
execute if score @s lookout.cool matches 1.. run tellraw @a[tag=lookout.passer,limit=1] {"text":"The aim turret is still cooling down.","color":"red"}
execute if score @s lookout.cool matches 1.. run return 0
tag @s add lookout.firer
scoreboard players set #step lookout.var 0
execute as @a[tag=lookout.passer,limit=1] at @s anchored eyes positioned ^ ^ ^ run function lookout:secure/remote_step
execute unless entity @e[tag=lookout.target,limit=1] run function lookout:secure/remote_miss
execute if entity @e[tag=lookout.target,limit=1] at @s run function lookout:secure/sentry_fire
playsound minecraft:block.note_block.bit block @a ~ ~ ~ 0.5 1.6
