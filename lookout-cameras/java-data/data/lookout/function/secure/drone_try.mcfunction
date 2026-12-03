function lookout:secure/same_owner
execute unless score #diff lookout.var matches 0 run return 0
scoreboard players operation @s lookout.cam = @e[tag=lookout.beamself,limit=1] lookout.id
scoreboard players set @s lookout.cool 36
tag @s add lookout.flying
playsound minecraft:block.beacon.activate block @a ~ ~ ~ 0.35 1.8
