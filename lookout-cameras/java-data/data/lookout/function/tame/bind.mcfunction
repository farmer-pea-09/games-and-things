tag @s add lookout.tamed
data merge entity @s {NoAI:1b,PersistenceRequired:1b}
execute as @a[tag=lookout.collaruser,limit=1] run function lookout:grow/id
scoreboard players operation @s lookout.pet = @a[tag=lookout.collaruser,limit=1] lookout.pet
scoreboard players set @s lookout.dye 0
execute store result score @s lookout.dye run data get entity @a[tag=lookout.collaruser,limit=1] SelectedItem.components."minecraft:custom_data".lookout.dye
function lookout:tame/mark
execute if entity @s[type=minecraft:creeper] run data merge entity @s {ExplosionRadius:0b,ignited:0b,Fuse:32767}
function lookout:tame/show
execute as @a[tag=lookout.collaruser,limit=1] run item replace entity @s weapon.mainhand with minecraft:air
playsound minecraft:entity.wolf.ambient player @a[tag=lookout.collaruser,limit=1] ~ ~ ~ 0.8 1.2
tellraw @a[tag=lookout.collaruser,limit=1] [{"text":"The collar fits. ","color":"gold"},{"text":"They follow you. A hostile pal defends you and will not turn on you. Sneak and use a collar to make them wait.","color":"gray"}]
