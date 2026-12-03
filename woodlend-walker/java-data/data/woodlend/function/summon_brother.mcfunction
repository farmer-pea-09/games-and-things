execute if score @s woodlend.cool matches 1.. run return 0
scoreboard players set @s woodlend.cool 20
execute positioned ^ ^ ^2 align xz positioned ~0.5 ~ ~0.5 run summon minecraft:wolf ~ ~ ~ {Tags:["woodlend","woodlend.elf","woodlend.brother","woodlend.new"],PersistenceRequired:1b,CustomName:{text:"Brother Elf"},attributes:[{id:"minecraft:max_health",base:20},{id:"minecraft:scale",base:1.75},{id:"minecraft:attack_damage",base:5},{id:"minecraft:follow_range",base:24}],Health:20f,active_effects:[{id:"minecraft:invisibility",amplifier:0,duration:-1,show_particles:0b}]}
scoreboard players add #next woodlend.id 1
scoreboard players operation @e[type=minecraft:wolf,tag=woodlend.new,limit=1] woodlend.id = #next woodlend.id
execute at @e[type=minecraft:wolf,tag=woodlend.new,limit=1] run summon minecraft:item_display ~ ~0.5 ~ {Tags:["woodlend.model","woodlend.newmodel"],teleport_duration:2,billboard:"fixed",item_display:"fixed",view_range:1f,brightness:{sky:15,block:15},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"woodlend:brother"}},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[1f,1f,1f]}}
scoreboard players operation @e[type=minecraft:item_display,tag=woodlend.newmodel,limit=1] woodlend.id = #next woodlend.id
execute at @e[type=minecraft:wolf,tag=woodlend.new,limit=1] run particle minecraft:poof ~ ~1 ~ 0.3 0.4 0.3 0 12
execute at @e[type=minecraft:wolf,tag=woodlend.new,limit=1] run playsound minecraft:entity.wolf.growl hostile @a ~ ~ ~ 1 0.8
tag @e[type=minecraft:wolf,tag=woodlend.new] remove woodlend.new
tag @e[type=minecraft:item_display,tag=woodlend.newmodel] remove woodlend.newmodel
tellraw @s {"text":"The brother elf is here.","color":"dark_green"}
execute unless entity @s[gamemode=creative] unless entity @s[gamemode=spectator] run give @s minecraft:wind_charge[minecraft:enchantment_glint_override=true,minecraft:item_model="woodlend:brother",minecraft:item_name={"text":"Brother Elf","color":"dark_green"},minecraft:lore=[{"text":"Use to call one.","color":"gray"},{"text":"Place a cake within 15 blocks to feed it.","color":"gray"}],minecraft:custom_data={woodlend:{id:"brother"}}] 1
