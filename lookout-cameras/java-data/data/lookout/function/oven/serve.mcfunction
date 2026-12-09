execute store result score #kind lookout.var run scoreboard players get @n[type=minecraft:marker,tag=lookout.ovenbake] lookout.type
execute if score #kind lookout.var matches 0 run give @s minecraft:pumpkin_pie[minecraft:item_name={text:"Hot Cheese Slice",italic:false,color:"gold"},minecraft:custom_data={lookout:{id:"slice",kind:0}}]
execute if score #kind lookout.var matches 1 run give @s minecraft:pumpkin_pie[minecraft:item_name={text:"Hot Mushroom Slice",italic:false,color:"gold"},minecraft:custom_data={lookout:{id:"slice",kind:1}}]
execute if score #kind lookout.var matches 2 run give @s minecraft:pumpkin_pie[minecraft:item_name={text:"Hot Garden Slice",italic:false,color:"gold"},minecraft:custom_data={lookout:{id:"slice",kind:2}}]
execute if score #kind lookout.var matches 3 run give @s minecraft:pumpkin_pie[minecraft:item_name={text:"Hot Berry Slice",italic:false,color:"gold"},minecraft:custom_data={lookout:{id:"slice",kind:3}}]
tag @s remove lookout.cook
playsound minecraft:block.note_block.chime block @a ~ ~ ~ 1 1.4
tellraw @s {"text":"You cooked the pizza. Run it to the neighbor while it is hot.","color":"gold"}
