execute as @e[type=minecraft:item_display,tag=lookout.secsel,limit=1] at @s run function lookout:secure/pulse
playsound minecraft:block.iron_door.open block @s ~ ~ ~ 0.8 1.2
tellraw @s {"text":"Lock opened. An iron door beside it stays open for a moment.","color":"green"}
