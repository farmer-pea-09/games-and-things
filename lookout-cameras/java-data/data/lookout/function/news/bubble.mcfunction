execute on passengers run kill @s[type=minecraft:text_display,tag=lookout.speech]
summon minecraft:text_display ~ ~ ~ {Tags:["lookout.speech","lookout.fresh"],billboard:"center",alignment:"center",see_through:1b,shadow:1b,background:2130706432,transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,2.2f,0f],scale:[1f,1f,1f]},text:{text:"",color:"white"}}
$data modify entity @n[type=minecraft:text_display,tag=lookout.fresh] text set value {text:"$(msg)",color:"$(color)"}
scoreboard players set @n[type=minecraft:text_display,tag=lookout.fresh] lookout.cool 100
ride @n[type=minecraft:text_display,tag=lookout.fresh] mount @s
tag @e[type=minecraft:text_display,tag=lookout.fresh] remove lookout.fresh
