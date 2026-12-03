data merge entity @s {Silent:1b}
function lookout:grow/pet_show
scoreboard players operation #id lookout.pet = @s lookout.pet
execute as @a if score @s lookout.pet = #id lookout.pet run tag @s add lookout.gardener
execute unless entity @a[tag=lookout.gardener,limit=1] run tag @p add lookout.gardener
execute unless entity @a[tag=lookout.gardener,limit=1] run return 0
scoreboard players operation @s lookout.pet = @a[tag=lookout.gardener,limit=1] lookout.pet
execute unless entity @s[type=minecraft:wolf] unless entity @s[tag=lookout.fedflower] run return run function lookout:grow/become_wolf
scoreboard players set #ate lookout.var 0
execute if entity @s[tag=!lookout.fedflower] run function lookout:grow/flower_seek
execute if score #ate lookout.var matches 1 run tag @a[tag=lookout.gardener] remove lookout.gardener
execute if score #ate lookout.var matches 1 run return 0
execute if entity @s[tag=lookout.mossbit,name=Mossbit] run data merge entity @s {CustomName:{text:"Corn",color:"yellow"},CustomNameVisible:1b}
execute if entity @s[tag=lookout.dewling,name=Dewling] run data merge entity @s {CustomName:{text:"My Carrot Guy",color:"gold"},CustomNameVisible:1b}
execute if entity @s[tag=lookout.pufflet,name=Pufflet] run data merge entity @s {CustomName:{text:"Raddish",color:"red"},CustomNameVisible:1b}
execute if entity @s[tag=lookout.potato,name=Potato] run data merge entity @s {CustomName:{text:"Potato",color:"gold"},CustomNameVisible:1b}
execute if entity @s[tag=lookout.pea,name=Pea] run data merge entity @s {CustomName:{text:"Pea",color:"green"},CustomNameVisible:1b}
execute if entity @s[tag=lookout.wheat,name=Wheat] run data merge entity @s {CustomName:{text:"Wheat",color:"gold"},CustomNameVisible:1b}
execute if entity @s[tag=lookout.sunflower,name=Sunflower] run data merge entity @s {CustomName:{text:"Sunflower",color:"yellow"},CustomNameVisible:1b}
execute if entity @s[tag=lookout.minicreeper,name="Mini Creeper"] run data merge entity @s {CustomName:{text:"Mini Creeper",color:"green"},CustomNameVisible:1b}
effect give @s minecraft:invisibility 15 0 true
data remove entity @s NoAI
execute if entity @s[tag=lookout.sit] run data modify entity @s Sitting set value 1b
execute if entity @s[tag=!lookout.sit] run data modify entity @s Sitting set value 0b
data modify entity @s Owner set from entity @a[tag=lookout.gardener,limit=1] UUID
attribute @s minecraft:follow_range base set 32
attribute @s minecraft:attack_damage base set 0
execute if entity @s[tag=lookout.potato] unless score @s lookout.cool matches 1.. run function lookout:grow/potato_say
tag @a[tag=lookout.gardener] remove lookout.gardener
