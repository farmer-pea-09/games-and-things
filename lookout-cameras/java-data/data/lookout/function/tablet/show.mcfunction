tellraw @s [{"text":"\n"},{"text":"Lookout","bold":true,"color":"aqua"},{"text":"  "},{"text":"[Public]","color":"green","click_event":{"action":"run_command","command":"/trigger lookout.menu set 1"}},{"text":"  "},{"text":"[Mine]","color":"gold","click_event":{"action":"run_command","command":"/trigger lookout.menu set 2"}},{"text":"  "},{"text":"[ Motion ]","color":"light_purple","click_event":{"action":"run_command","command":"/trigger lookout.menu set 11"}},{"text":"  "},{"text":"[Exit view]","color":"red","click_event":{"action":"run_command","command":"/trigger lookout.menu set 9"}}]
scoreboard players set #match lookout.var 0
scoreboard players set #printed lookout.var 0
data modify storage lookout:tmp list set from storage lookout:data cameras
function lookout:tablet/walk
execute if score #match lookout.var matches 0 run tellraw @s {"text":"No cameras on this list. Place one, or switch lists.","color":"gray"}
execute if score #match lookout.var matches 1.. if score #printed lookout.var matches 0 run tellraw @s {"text":"This page is empty.","color":"gray"}
scoreboard players operation @s lookout.pageShow = @s lookout.page
scoreboard players add @s lookout.pageShow 1
tellraw @s [{"text":"[ < ]","color":"yellow","click_event":{"action":"run_command","command":"/trigger lookout.menu set 4"}},{"text":"  page ","color":"dark_gray"},{"score":{"name":"@s","objective":"lookout.pageShow"}},{"text":"  "},{"text":"[ > ]","color":"yellow","click_event":{"action":"run_command","command":"/trigger lookout.menu set 3"}},{"text":"   Click a camera to watch it.","color":"dark_gray"}]
