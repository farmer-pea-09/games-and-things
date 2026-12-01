function lookout:watch/can_view
execute if score #ok lookout.var matches 0 run return 0
execute store result score #id lookout.var run data get storage lookout:tmp cur.id
execute if score #first lookout.var matches -1 run scoreboard players operation #first lookout.var = #id lookout.var
execute if score #phase lookout.var matches 1 if score #pick lookout.var matches -1 run scoreboard players operation #pick lookout.var = #id lookout.var
execute if score #id lookout.var = @s lookout.cam run scoreboard players set #phase lookout.var 1
