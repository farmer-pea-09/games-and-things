function lookout:watch/can_view
execute if score #ok lookout.var matches 0 run return 0
execute store result score #id lookout.var run data get storage lookout:tmp cur.id
scoreboard players operation #last lookout.var = #id lookout.var
execute if score #id lookout.var = @s lookout.cam run scoreboard players operation #pick lookout.var = #prev lookout.var
scoreboard players operation #prev lookout.var = #id lookout.var
