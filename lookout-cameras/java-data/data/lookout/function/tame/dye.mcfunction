scoreboard players set #dyed lookout.var 0
scoreboard players set #dye lookout.var 0
execute unless items entity @s weapon.offhand minecraft:white_dye unless items entity @s weapon.offhand minecraft:orange_dye unless items entity @s weapon.offhand minecraft:magenta_dye unless items entity @s weapon.offhand minecraft:light_blue_dye unless items entity @s weapon.offhand minecraft:yellow_dye unless items entity @s weapon.offhand minecraft:lime_dye unless items entity @s weapon.offhand minecraft:pink_dye unless items entity @s weapon.offhand minecraft:gray_dye unless items entity @s weapon.offhand minecraft:light_gray_dye unless items entity @s weapon.offhand minecraft:cyan_dye unless items entity @s weapon.offhand minecraft:purple_dye unless items entity @s weapon.offhand minecraft:blue_dye unless items entity @s weapon.offhand minecraft:brown_dye unless items entity @s weapon.offhand minecraft:green_dye unless items entity @s weapon.offhand minecraft:red_dye unless items entity @s weapon.offhand minecraft:black_dye run return 0
execute if items entity @s weapon.offhand minecraft:white_dye run scoreboard players set #dye lookout.var 1
execute if items entity @s weapon.offhand minecraft:orange_dye run scoreboard players set #dye lookout.var 2
execute if items entity @s weapon.offhand minecraft:magenta_dye run scoreboard players set #dye lookout.var 3
execute if items entity @s weapon.offhand minecraft:light_blue_dye run scoreboard players set #dye lookout.var 4
execute if items entity @s weapon.offhand minecraft:yellow_dye run scoreboard players set #dye lookout.var 5
execute if items entity @s weapon.offhand minecraft:lime_dye run scoreboard players set #dye lookout.var 6
execute if items entity @s weapon.offhand minecraft:pink_dye run scoreboard players set #dye lookout.var 7
execute if items entity @s weapon.offhand minecraft:gray_dye run scoreboard players set #dye lookout.var 8
execute if items entity @s weapon.offhand minecraft:light_gray_dye run scoreboard players set #dye lookout.var 9
execute if items entity @s weapon.offhand minecraft:cyan_dye run scoreboard players set #dye lookout.var 10
execute if items entity @s weapon.offhand minecraft:purple_dye run scoreboard players set #dye lookout.var 11
execute if items entity @s weapon.offhand minecraft:blue_dye run scoreboard players set #dye lookout.var 12
execute if items entity @s weapon.offhand minecraft:brown_dye run scoreboard players set #dye lookout.var 13
execute if items entity @s weapon.offhand minecraft:green_dye run scoreboard players set #dye lookout.var 14
execute if items entity @s weapon.offhand minecraft:red_dye run scoreboard players set #dye lookout.var 15
execute if items entity @s weapon.offhand minecraft:black_dye run scoreboard players set #dye lookout.var 16
execute if score #dye lookout.var matches 1 run item replace entity @s weapon.mainhand with minecraft:carrot_on_a_stick[minecraft:item_model="minecraft:lead",minecraft:item_name={text:"White Pet Collar",italic:false,color:"white"},minecraft:lore=[{text:"Use it on a mob. Dye in your off hand colors it.",italic:false,color:"gray"}],minecraft:custom_data={lookout:{id:"collar",dye:1}}]
execute if score #dye lookout.var matches 2 run item replace entity @s weapon.mainhand with minecraft:carrot_on_a_stick[minecraft:item_model="minecraft:lead",minecraft:item_name={text:"Orange Pet Collar",italic:false,color:"gold"},minecraft:lore=[{text:"Use it on a mob. Dye in your off hand colors it.",italic:false,color:"gray"}],minecraft:custom_data={lookout:{id:"collar",dye:2}}]
execute if score #dye lookout.var matches 3 run item replace entity @s weapon.mainhand with minecraft:carrot_on_a_stick[minecraft:item_model="minecraft:lead",minecraft:item_name={text:"Magenta Pet Collar",italic:false,color:"light_purple"},minecraft:lore=[{text:"Use it on a mob. Dye in your off hand colors it.",italic:false,color:"gray"}],minecraft:custom_data={lookout:{id:"collar",dye:3}}]
execute if score #dye lookout.var matches 4 run item replace entity @s weapon.mainhand with minecraft:carrot_on_a_stick[minecraft:item_model="minecraft:lead",minecraft:item_name={text:"Light Blue Pet Collar",italic:false,color:"aqua"},minecraft:lore=[{text:"Use it on a mob. Dye in your off hand colors it.",italic:false,color:"gray"}],minecraft:custom_data={lookout:{id:"collar",dye:4}}]
execute if score #dye lookout.var matches 5 run item replace entity @s weapon.mainhand with minecraft:carrot_on_a_stick[minecraft:item_model="minecraft:lead",minecraft:item_name={text:"Yellow Pet Collar",italic:false,color:"yellow"},minecraft:lore=[{text:"Use it on a mob. Dye in your off hand colors it.",italic:false,color:"gray"}],minecraft:custom_data={lookout:{id:"collar",dye:5}}]
execute if score #dye lookout.var matches 6 run item replace entity @s weapon.mainhand with minecraft:carrot_on_a_stick[minecraft:item_model="minecraft:lead",minecraft:item_name={text:"Lime Pet Collar",italic:false,color:"green"},minecraft:lore=[{text:"Use it on a mob. Dye in your off hand colors it.",italic:false,color:"gray"}],minecraft:custom_data={lookout:{id:"collar",dye:6}}]
execute if score #dye lookout.var matches 7 run item replace entity @s weapon.mainhand with minecraft:carrot_on_a_stick[minecraft:item_model="minecraft:lead",minecraft:item_name={text:"Pink Pet Collar",italic:false,color:"light_purple"},minecraft:lore=[{text:"Use it on a mob. Dye in your off hand colors it.",italic:false,color:"gray"}],minecraft:custom_data={lookout:{id:"collar",dye:7}}]
execute if score #dye lookout.var matches 8 run item replace entity @s weapon.mainhand with minecraft:carrot_on_a_stick[minecraft:item_model="minecraft:lead",minecraft:item_name={text:"Gray Pet Collar",italic:false,color:"gray"},minecraft:lore=[{text:"Use it on a mob. Dye in your off hand colors it.",italic:false,color:"gray"}],minecraft:custom_data={lookout:{id:"collar",dye:8}}]
execute if score #dye lookout.var matches 9 run item replace entity @s weapon.mainhand with minecraft:carrot_on_a_stick[minecraft:item_model="minecraft:lead",minecraft:item_name={text:"Light Gray Pet Collar",italic:false,color:"gray"},minecraft:lore=[{text:"Use it on a mob. Dye in your off hand colors it.",italic:false,color:"gray"}],minecraft:custom_data={lookout:{id:"collar",dye:9}}]
execute if score #dye lookout.var matches 10 run item replace entity @s weapon.mainhand with minecraft:carrot_on_a_stick[minecraft:item_model="minecraft:lead",minecraft:item_name={text:"Cyan Pet Collar",italic:false,color:"dark_aqua"},minecraft:lore=[{text:"Use it on a mob. Dye in your off hand colors it.",italic:false,color:"gray"}],minecraft:custom_data={lookout:{id:"collar",dye:10}}]
execute if score #dye lookout.var matches 11 run item replace entity @s weapon.mainhand with minecraft:carrot_on_a_stick[minecraft:item_model="minecraft:lead",minecraft:item_name={text:"Purple Pet Collar",italic:false,color:"dark_purple"},minecraft:lore=[{text:"Use it on a mob. Dye in your off hand colors it.",italic:false,color:"gray"}],minecraft:custom_data={lookout:{id:"collar",dye:11}}]
execute if score #dye lookout.var matches 12 run item replace entity @s weapon.mainhand with minecraft:carrot_on_a_stick[minecraft:item_model="minecraft:lead",minecraft:item_name={text:"Blue Pet Collar",italic:false,color:"blue"},minecraft:lore=[{text:"Use it on a mob. Dye in your off hand colors it.",italic:false,color:"gray"}],minecraft:custom_data={lookout:{id:"collar",dye:12}}]
execute if score #dye lookout.var matches 13 run item replace entity @s weapon.mainhand with minecraft:carrot_on_a_stick[minecraft:item_model="minecraft:lead",minecraft:item_name={text:"Brown Pet Collar",italic:false,color:"gold"},minecraft:lore=[{text:"Use it on a mob. Dye in your off hand colors it.",italic:false,color:"gray"}],minecraft:custom_data={lookout:{id:"collar",dye:13}}]
execute if score #dye lookout.var matches 14 run item replace entity @s weapon.mainhand with minecraft:carrot_on_a_stick[minecraft:item_model="minecraft:lead",minecraft:item_name={text:"Green Pet Collar",italic:false,color:"dark_green"},minecraft:lore=[{text:"Use it on a mob. Dye in your off hand colors it.",italic:false,color:"gray"}],minecraft:custom_data={lookout:{id:"collar",dye:14}}]
execute if score #dye lookout.var matches 15 run item replace entity @s weapon.mainhand with minecraft:carrot_on_a_stick[minecraft:item_model="minecraft:lead",minecraft:item_name={text:"Red Pet Collar",italic:false,color:"red"},minecraft:lore=[{text:"Use it on a mob. Dye in your off hand colors it.",italic:false,color:"gray"}],minecraft:custom_data={lookout:{id:"collar",dye:15}}]
execute if score #dye lookout.var matches 16 run item replace entity @s weapon.mainhand with minecraft:carrot_on_a_stick[minecraft:item_model="minecraft:lead",minecraft:item_name={text:"Black Pet Collar",italic:false,color:"black"},minecraft:lore=[{text:"Use it on a mob. Dye in your off hand colors it.",italic:false,color:"gray"}],minecraft:custom_data={lookout:{id:"collar",dye:16}}]
execute if score #dye lookout.var matches 1 run clear @s minecraft:white_dye 1
execute if score #dye lookout.var matches 2 run clear @s minecraft:orange_dye 1
execute if score #dye lookout.var matches 3 run clear @s minecraft:magenta_dye 1
execute if score #dye lookout.var matches 4 run clear @s minecraft:light_blue_dye 1
execute if score #dye lookout.var matches 5 run clear @s minecraft:yellow_dye 1
execute if score #dye lookout.var matches 6 run clear @s minecraft:lime_dye 1
execute if score #dye lookout.var matches 7 run clear @s minecraft:pink_dye 1
execute if score #dye lookout.var matches 8 run clear @s minecraft:gray_dye 1
execute if score #dye lookout.var matches 9 run clear @s minecraft:light_gray_dye 1
execute if score #dye lookout.var matches 10 run clear @s minecraft:cyan_dye 1
execute if score #dye lookout.var matches 11 run clear @s minecraft:purple_dye 1
execute if score #dye lookout.var matches 12 run clear @s minecraft:blue_dye 1
execute if score #dye lookout.var matches 13 run clear @s minecraft:brown_dye 1
execute if score #dye lookout.var matches 14 run clear @s minecraft:green_dye 1
execute if score #dye lookout.var matches 15 run clear @s minecraft:red_dye 1
execute if score #dye lookout.var matches 16 run clear @s minecraft:black_dye 1
playsound minecraft:item.dye.use player @s ~ ~ ~ 1 1
tellraw @s {"text":"The collar takes the dye.","color":"gold"}
scoreboard players set #dyed lookout.var 1
