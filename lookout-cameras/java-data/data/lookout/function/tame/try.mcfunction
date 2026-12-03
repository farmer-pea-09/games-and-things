scoreboard players set #ok lookout.var 1
execute if entity @s[tag=lookout.pet] run tellraw @a[tag=lookout.collaruser,limit=1] {"text":"The plant pets already have a home. Collars are for other mobs.","color":"green"}
execute if entity @s[tag=lookout.pet] run return 0
execute if entity @s[tag=lookout.mossbit] run tellraw @a[tag=lookout.collaruser,limit=1] {"text":"The plant pets already have a home. Collars are for other mobs.","color":"green"}
execute if entity @s[tag=lookout.mossbit] run return 0
execute if entity @s[tag=lookout.dewling] run tellraw @a[tag=lookout.collaruser,limit=1] {"text":"The plant pets already have a home. Collars are for other mobs.","color":"green"}
execute if entity @s[tag=lookout.dewling] run return 0
execute if entity @s[tag=lookout.pufflet] run tellraw @a[tag=lookout.collaruser,limit=1] {"text":"The plant pets already have a home. Collars are for other mobs.","color":"green"}
execute if entity @s[tag=lookout.pufflet] run return 0
execute if entity @s[type=minecraft:villager] run tellraw @a[tag=lookout.collaruser,limit=1] {"text":"Town folk are not pets.","color":"gray"}
execute if entity @s[type=minecraft:villager] run return 0
execute if entity @s[tag=lookout.tamed] run return run function lookout:tame/retouch
function lookout:tame/fit
execute if score #fit lookout.var matches 1 run function lookout:tame/bind
execute if score #fit lookout.var matches 0 run tellraw @a[tag=lookout.collaruser,limit=1] {"text":"This collar does not fit that mob.","color":"gray"}
