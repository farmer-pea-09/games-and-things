scoreboard players set #found lookout.var 0
scoreboard players set #denied lookout.var 0
data modify storage lookout:tmp list set from storage lookout:data cameras
data modify storage lookout:data cameras set value []
function lookout:remove/filter
execute if score #denied lookout.var matches 1 run tellraw @s {"text":"Only the owner can remove that camera.","color":"red"}
execute if score #denied lookout.var matches 1 run return 0
execute if score #found lookout.var matches 0 run tellraw @s {"text":"Camera not found.","color":"red"}
execute if score #found lookout.var matches 0 run return 0
execute as @a if score @s lookout.watching matches 1.. if score @s lookout.cam = #id lookout.id run function lookout:watch/stop
execute as @e[tag=lookout.cam] if score @s lookout.id = #id lookout.id run kill @s
execute if entity @s[type=minecraft:player,gamemode=!creative] run function lookout:remove/refund
execute if entity @s[type=minecraft:player,gamemode=creative] run tellraw @s {"text":"Camera removed.","color":"gold"}
