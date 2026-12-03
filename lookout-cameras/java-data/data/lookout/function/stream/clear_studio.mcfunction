execute as @e[type=minecraft:item_display,tag=lookout.backed] at @s rotated ~ 0 positioned ^ ^ ^-2 run function lookout:stream/backdrop_clear
execute as @e[type=minecraft:item_display,tag=lookout.rideshow] if data entity @s {item:{components:{"minecraft:item_model":"lookout:studio_pc"}}} at @s if block ~1 ~-1 ~ minecraft:black_concrete if block ~1 ~4 ~ minecraft:black_concrete if block ~-3 ~1 ~ minecraft:gray_concrete run tag @s add lookout.clearroom
execute as @e[tag=lookout.clearroom] at @s run fill ~-3 ~-1 ~-4 ~5 ~4 ~4 minecraft:air
execute as @e[tag=lookout.clearroom] at @s run kill @e[tag=lookout.monitor,distance=..6]
execute as @e[tag=lookout.clearroom] at @s run kill @e[tag=lookout.monhit,distance=..6]
execute as @e[type=minecraft:item_display,tag=lookout.rideshow] if data entity @s {item:{components:{"minecraft:item_model":"lookout:studio_pc"}}} run kill @s
execute as @e[type=minecraft:item_display,tag=lookout.rideshow] if data entity @s {item:{components:{"minecraft:item_model":"lookout:ring_light"}}} run kill @s
execute as @e[type=minecraft:item_display,tag=lookout.rideshow] if data entity @s {item:{components:{"minecraft:item_model":"lookout:desk_mic"}}} run kill @s
execute as @e[type=minecraft:item_display,tag=lookout.rideshow] if data entity @s {item:{components:{"minecraft:item_model":"lookout:city_car"}}} run kill @s
execute as @e[type=minecraft:item_display,tag=lookout.rideshow] if data entity @s {item:{components:{"minecraft:item_model":"lookout:sky_hopper"}}} run kill @s
kill @e[tag=lookout.car]
kill @e[tag=lookout.hopper]
kill @e[tag=lookout.pc]
kill @e[tag=lookout.light]
kill @e[tag=lookout.mic]
kill @e[tag=lookout.carhit]
kill @e[tag=lookout.hophit]
clear @a minecraft:carrot_on_a_stick[minecraft:custom_data~{lookout:{id:"studio_pc"}}]
clear @a minecraft:carrot_on_a_stick[minecraft:custom_data~{lookout:{id:"ring_light"}}]
clear @a minecraft:carrot_on_a_stick[minecraft:custom_data~{lookout:{id:"desk_mic"}}]
clear @a minecraft:carrot_on_a_stick[minecraft:custom_data~{lookout:{id:"city_car"}}]
clear @a minecraft:carrot_on_a_stick[minecraft:custom_data~{lookout:{id:"sky_hopper"}}]
scoreboard players set @a lookout.live 0
title @a actionbar {"text":""}
