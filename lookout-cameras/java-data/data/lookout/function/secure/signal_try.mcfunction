function lookout:secure/same_owner
execute unless score #diff lookout.var matches 0 run return 0
execute at @s run function lookout:secure/pulse
