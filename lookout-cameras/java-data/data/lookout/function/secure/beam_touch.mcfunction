execute if entity @s[tag=lookout.beam] run return 0
execute if entity @s[tag=lookout.gadget] run return 0
execute if entity @s[type=minecraft:item] run return 0
execute if entity @s[type=minecraft:arrow] run return 0
execute if entity @s[type=minecraft:experience_orb] run return 0
execute if entity @s[type=minecraft:marker] run return 0
execute if score @e[tag=lookout.beamself,limit=1] lookout.cool matches 1.. run return 0
execute if entity @s[type=minecraft:player,gamemode=spectator] run return 0
execute if entity @s[type=minecraft:player] run return run function lookout:secure/beam_player
execute if entity @s[type=#lookout:threat,tag=!lookout.tamed] run function lookout:secure/alarm_as
