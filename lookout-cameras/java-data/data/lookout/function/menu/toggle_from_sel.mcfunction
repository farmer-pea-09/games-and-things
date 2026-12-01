scoreboard players remove @s lookout.sel 3000000
scoreboard players operation #id lookout.id = @s lookout.sel
scoreboard players set #denied lookout.var 0
scoreboard players set #found lookout.var 0
data modify storage lookout:tmp list set from storage lookout:data cameras
data modify storage lookout:data cameras set value []
function lookout:menu/toggle_filter
execute if score #denied lookout.var matches 1 run tellraw @s {"text":"Only the owner can change that camera.","color":"red"}
execute if score #found lookout.var matches 1 run tellraw @s {"text":"Privacy updated.","color":"gold"}
function lookout:tablet/show
