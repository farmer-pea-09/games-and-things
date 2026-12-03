$summon minecraft:item_display ~ ~ ~ {Tags:["lookout.rideshow","lookout.newride"],billboard:"fixed",brightness:{sky:15,block:15},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[1f,1f,1f]},item:{id:"minecraft:carrot_on_a_stick",count:1,components:{"minecraft:item_model":"lookout:$(model)"}}}
$summon minecraft:interaction ~ ~ ~ {Tags:["lookout.streamhit","lookout.$(tag)","lookout.newride"],width:$(wide)f,height:$(high)f,response:1b}
execute as @e[tag=lookout.newride] at @s rotated as @a[tag=lookout.placer,limit=1] run tp @s ~ ~ ~ ~180 ~
