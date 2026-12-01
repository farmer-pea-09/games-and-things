function lookout:tablet/check_access
execute if score #owner lookout.var matches 0 unless data storage lookout:tmp cur{public:1b} run tellraw @s {"text":"That camera is private.","color":"red"}
execute if score #owner lookout.var matches 0 unless data storage lookout:tmp cur{public:1b} run return 0
execute if score @s lookout.watching matches ..0 run function lookout:watch/save_return
execute if score @s lookout.watching matches ..0 run gamemode spectator @s
scoreboard players set @s lookout.watching 1
scoreboard players operation @s lookout.cam = @s lookout.sel
execute if data storage lookout:tmp cur{type:"dome"} run scoreboard players set @s lookout.type 1
execute if data storage lookout:tmp cur{type:"night"} run scoreboard players set @s lookout.type 2
execute if data storage lookout:tmp cur{type:"spy"} run scoreboard players set @s lookout.type 3
execute store result score @s lookout.cx run data get storage lookout:tmp cur.x 100
execute store result score @s lookout.cy run data get storage lookout:tmp cur.y 100
scoreboard players add @s lookout.cy 35
execute store result score @s lookout.cz run data get storage lookout:tmp cur.z 100
execute store result score @s lookout.cyaw run data get storage lookout:tmp cur.yaw 10
execute store result score @s lookout.cpitch run data get storage lookout:tmp cur.pitch 10
scoreboard players set @s lookout.cdim 0
execute if data storage lookout:tmp cur{dim:"minecraft:the_nether"} run scoreboard players set @s lookout.cdim 1
execute if data storage lookout:tmp cur{dim:"minecraft:the_end"} run scoreboard players set @s lookout.cdim 2
function lookout:watch/aim
execute if score @s lookout.type matches 2 run effect give @s minecraft:night_vision 12 0 true
playsound minecraft:item.spyglass.use player @s ~ ~ ~ 0.6 1.4
tellraw @s [{"text":"Watching. ","color":"aqua"},{"text":"[ Prev ]","color":"yellow","click_event":{"action":"run_command","command":"/trigger lookout.menu set 6"}},{"text":" "},{"text":"[ Exit ]","color":"red","click_event":{"action":"run_command","command":"/trigger lookout.menu set 9"}},{"text":" "},{"text":"[ Next ]","color":"yellow","click_event":{"action":"run_command","command":"/trigger lookout.menu set 5"}},{"text":"  Dome and night cameras can look around. Spy cameras stay fixed.","color":"dark_gray"}]
