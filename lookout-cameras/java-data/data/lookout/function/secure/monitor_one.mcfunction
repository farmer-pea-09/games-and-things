function lookout:secure/same_owner
execute unless score #diff lookout.var matches 0 run return 0
scoreboard players operation @a[tag=lookout.viewer,limit=1] lookout.sel = @s lookout.id
scoreboard players set #found lookout.var 1
