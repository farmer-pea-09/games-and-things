scoreboard objectives add lookout.use_cam minecraft.used:minecraft.carrot_on_a_stick
scoreboard objectives add lookout.use_tab minecraft.used:minecraft.warped_fungus_on_a_stick
scoreboard objectives add lookout.menu trigger
scoreboard objectives add lookout.page dummy
scoreboard objectives add lookout.pageShow dummy
scoreboard objectives add lookout.mode dummy
scoreboard objectives add lookout.sel dummy
scoreboard objectives add lookout.watching dummy
scoreboard objectives add lookout.gm dummy
scoreboard objectives add lookout.dim dummy
scoreboard objectives add lookout.type dummy
scoreboard objectives add lookout.cam dummy
scoreboard objectives add lookout.x dummy
scoreboard objectives add lookout.y dummy
scoreboard objectives add lookout.z dummy
scoreboard objectives add lookout.yaw dummy
scoreboard objectives add lookout.pitch dummy
scoreboard objectives add lookout.cx dummy
scoreboard objectives add lookout.cy dummy
scoreboard objectives add lookout.cz dummy
scoreboard objectives add lookout.cyaw dummy
scoreboard objectives add lookout.cpitch dummy
scoreboard objectives add lookout.pose dummy
scoreboard objectives add lookout.poseTick dummy
scoreboard objectives add lookout.cdim dummy
scoreboard objectives add lookout.id dummy
scoreboard objectives add lookout.var dummy
scoreboard objectives add lookout.count dummy
scoreboard objectives add lookout.seen dummy
scoreboard objectives add lookout.seenat dummy
scoreboard players set #8 lookout.var 8
execute as @e[type=minecraft:marker,tag=lookout.lamp] at @s if block ~ ~ ~ minecraft:light[waterlogged=true] run setblock ~ ~ ~ minecraft:water
execute as @e[type=minecraft:marker,tag=lookout.lamp] at @s if block ~ ~ ~ minecraft:light run setblock ~ ~ ~ minecraft:air
kill @e[type=minecraft:marker,tag=lookout.lamp]
tag @a remove lookout.flash
clear @a minecraft:warped_fungus_on_a_stick[minecraft:custom_data~{lookout:{id:"phone"}}]
execute unless data storage lookout:data cameras run data modify storage lookout:data cameras set value []
execute unless data storage lookout:motion list run data modify storage lookout:motion list set value []
scoreboard players enable @a lookout.menu
