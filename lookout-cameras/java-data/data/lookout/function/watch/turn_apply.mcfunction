execute if score @s lookout.cyaw matches 1800.. run scoreboard players remove @s lookout.cyaw 3600
execute if score @s lookout.cyaw matches ..-1801 run scoreboard players add @s lookout.cyaw 3600
scoreboard players operation #id lookout.id = @s lookout.cam
execute if score #turn lookout.var matches 900 as @e[type=minecraft:item_display,tag=lookout.display] if score @s lookout.id = #id lookout.id at @s run tp @s ~ ~ ~ ~90 ~
execute if score #turn lookout.var matches -900 as @e[type=minecraft:item_display,tag=lookout.display] if score @s lookout.id = #id lookout.id at @s run tp @s ~ ~ ~ ~-90 ~
data modify storage lookout:tmp list set from storage lookout:data cameras
data modify storage lookout:data cameras set value []
function lookout:watch/save_yaw
function lookout:watch/aim
playsound minecraft:ui.button.click player @s ~ ~ ~ 0.4 1.2
function lookout:watch/controls
