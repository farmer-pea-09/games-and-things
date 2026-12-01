execute if score @s lookout.watching matches ..0 run tellraw @s {"text":"Watch a camera first.","color":"gray"}
execute if score @s lookout.watching matches ..0 run return 0
scoreboard players set #phase lookout.var 0
scoreboard players set #first lookout.var -1
scoreboard players set #pick lookout.var -1
data modify storage lookout:tmp list set from storage lookout:data cameras
function lookout:watch/scan_next
execute if score #pick lookout.var matches -1 run scoreboard players operation #pick lookout.var = #first lookout.var
execute if score #pick lookout.var matches -1 run tellraw @s {"text":"No other camera.","color":"gray"}
execute if score #pick lookout.var matches -1 run return 0
execute if score #pick lookout.var = @s lookout.cam run tellraw @s {"text":"No other camera.","color":"gray"}
execute if score #pick lookout.var = @s lookout.cam run return 0
scoreboard players operation @s lookout.sel = #pick lookout.var
function lookout:watch/begin
