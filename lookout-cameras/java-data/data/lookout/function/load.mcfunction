scoreboard objectives add lookout.use_cam minecraft.used:minecraft.carrot_on_a_stick
scoreboard objectives add lookout.use_tab minecraft.used:minecraft.warped_fungus_on_a_stick
scoreboard objectives add lookout.menu trigger
scoreboard objectives add lookout.page dummy
scoreboard objectives add lookout.pageShow dummy
scoreboard objectives add lookout.mode dummy
scoreboard objectives add lookout.sel dummy
scoreboard objectives add lookout.watching dummy
scoreboard objectives add lookout.gm dummy
scoreboard objectives add lookout.dim dummy
scoreboard objectives add lookout.type dummy
scoreboard objectives add lookout.cam dummy
scoreboard objectives add lookout.x dummy
scoreboard objectives add lookout.y dummy
scoreboard objectives add lookout.z dummy
scoreboard objectives add lookout.yaw dummy
scoreboard objectives add lookout.pitch dummy
scoreboard objectives add lookout.cx dummy
scoreboard objectives add lookout.cy dummy
scoreboard objectives add lookout.cz dummy
scoreboard objectives add lookout.cyaw dummy
scoreboard objectives add lookout.cpitch dummy
scoreboard objectives add lookout.pose dummy
scoreboard objectives add lookout.poseTick dummy
scoreboard objectives add lookout.cdim dummy
scoreboard objectives add lookout.id dummy
scoreboard objectives add lookout.var dummy
scoreboard objectives add lookout.count dummy
scoreboard objectives add lookout.seen dummy
scoreboard objectives add lookout.seenat dummy
scoreboard objectives add lookout.cool dummy
scoreboard objectives add lookout.rep dummy
scoreboard objectives add lookout.hits dummy
scoreboard objectives add lookout.news dummy
scoreboard objectives add lookout.kills minecraft.custom:minecraft.mob_kills
scoreboard objectives add lookout.knew dummy
scoreboard objectives add lookout.chat dummy
scoreboard objectives add lookout.adopt trigger
scoreboard objectives add lookout.kid dummy
scoreboard objectives add lookout.grow dummy
scoreboard objectives add lookout.cuff dummy
scoreboard objectives add lookout.term dummy
scoreboard objectives add lookout.pet dummy
scoreboard objectives add lookout.self dummy
scoreboard objectives add lookout.rel dummy
scoreboard objectives add lookout.dye dummy
scoreboard objectives add lookout.snk minecraft.custom:minecraft.sneak_time
scoreboard objectives add lookout.snkw dummy
scoreboard objectives add lookout.tlk minecraft.custom:minecraft.talked_to_villager
scoreboard objectives add lookout.tlkw dummy
scoreboard objectives add lookout.bkt minecraft.used:minecraft.bucket
scoreboard objectives add lookout.bktw dummy
scoreboard objectives add lookout.jmp minecraft.custom:minecraft.jump
scoreboard objectives add lookout.jmpw dummy
scoreboard objectives add lookout.fed dummy
scoreboard objectives add lookout.homes dummy
scoreboard objectives add lookout.fedcd dummy
scoreboard objectives add lookout.wbed minecraft.used:minecraft.white_bed
scoreboard objectives add lookout.obed minecraft.used:minecraft.orange_bed
scoreboard objectives add lookout.mbed minecraft.used:minecraft.magenta_bed
scoreboard objectives add lookout.lbed minecraft.used:minecraft.light_blue_bed
scoreboard objectives add lookout.ybed minecraft.used:minecraft.yellow_bed
scoreboard objectives add lookout.ibed minecraft.used:minecraft.lime_bed
scoreboard objectives add lookout.pbed minecraft.used:minecraft.pink_bed
scoreboard objectives add lookout.gbed minecraft.used:minecraft.gray_bed
scoreboard objectives add lookout.abed minecraft.used:minecraft.light_gray_bed
scoreboard objectives add lookout.cbed minecraft.used:minecraft.cyan_bed
scoreboard objectives add lookout.ubed minecraft.used:minecraft.purple_bed
scoreboard objectives add lookout.bbed minecraft.used:minecraft.blue_bed
scoreboard objectives add lookout.nbed minecraft.used:minecraft.brown_bed
scoreboard objectives add lookout.ebed minecraft.used:minecraft.green_bed
scoreboard objectives add lookout.rbed minecraft.used:minecraft.red_bed
scoreboard objectives add lookout.kbed minecraft.used:minecraft.black_bed
scoreboard players set #8 lookout.var 8
execute as @e[type=minecraft:marker,tag=lookout.lamp] at @s if block ~ ~ ~ minecraft:light[waterlogged=true] run setblock ~ ~ ~ minecraft:water
execute as @e[type=minecraft:marker,tag=lookout.lamp] at @s if block ~ ~ ~ minecraft:light run setblock ~ ~ ~ minecraft:air
kill @e[type=minecraft:marker,tag=lookout.lamp]
tag @a remove lookout.flash
clear @a minecraft:warped_fungus_on_a_stick[minecraft:custom_data~{lookout:{id:"phone"}}]
clear @a minecraft:carrot_on_a_stick[minecraft:custom_data~{lookout:{id:"toy"}}]
kill @e[tag=lookout.toy]
kill @e[tag=lookout.toyhit]
execute unless data storage lookout:data cameras run data modify storage lookout:data cameras set value []
execute unless data storage lookout:motion list run data modify storage lookout:motion list set value []
scoreboard objectives add lookout.live dummy
scoreboard objectives add lookout.fans dummy
scoreboard objectives add lookout.stars dummy
scoreboard objectives add lookout.beat dummy
recipe give @a lookout:pass_card
recipe give @a lookout:shelf_pot
recipe give @a lookout:show_potion
recipe give @a lookout:cup_trophy
recipe give @a lookout:mini_stand
recipe give @a lookout:snack_box
recipe give @a lookout:photo_frame
recipe give @a lookout:candle_dish
recipe give @a lookout:floor_cushion
recipe give @a lookout:door_lock
recipe give @a lookout:wall_monitor
recipe give @a lookout:beam_post
recipe give @a lookout:signal_box
recipe give @a lookout:sentry
recipe give @a lookout:hover_drone
recipe give @a lookout:aim_turret
recipe give @a lookout:aim_remote
recipe give @a lookout:stun_plate
recipe give @a lookout:town_sheet
recipe give @a lookout:handcuffs
recipe give @a lookout:watering_can
recipe give @a lookout:moss_seed
recipe give @a lookout:dew_seed
recipe give @a lookout:puff_seed
recipe give @a lookout:tater_seed
recipe give @a lookout:pea_seed
recipe give @a lookout:wheat_seed
recipe give @a lookout:sun_seed
recipe give @a lookout:mini_seed
recipe give @a lookout:pet_collar
recipe give @a lookout:spare_tag
execute as @a if items entity @s container.* minecraft:carrot_on_a_stick[minecraft:item_model="minecraft:chain",minecraft:custom_data~{lookout:{id:"cuffs"}}] run tag @s add lookout.badcuffs
execute as @a if items entity @s weapon.offhand minecraft:carrot_on_a_stick[minecraft:item_model="minecraft:chain",minecraft:custom_data~{lookout:{id:"cuffs"}}] run tag @s add lookout.badcuffs
clear @a[tag=lookout.badcuffs] minecraft:carrot_on_a_stick[minecraft:custom_data~{lookout:{id:"cuffs"}}]
tag @a remove lookout.badcuffs
execute as @a unless items entity @s container.* minecraft:carrot_on_a_stick[minecraft:custom_data~{lookout:{id:"cuffs"}}] unless items entity @s weapon.offhand minecraft:carrot_on_a_stick[minecraft:custom_data~{lookout:{id:"cuffs"}}] run function lookout:jail/give_cuffs
execute as @a unless items entity @s container.* minecraft:carrot_on_a_stick[minecraft:custom_data~{lookout:{id:"can"}}] unless items entity @s weapon.offhand minecraft:carrot_on_a_stick[minecraft:custom_data~{lookout:{id:"can"}}] run function lookout:grow/give_can
execute as @a if items entity @s container.* minecraft:carrot_on_a_stick[minecraft:item_model="minecraft:wheat_seeds",minecraft:custom_data~{lookout:{id:"moss_seed"}}] run tag @s add lookout.oldmoss
execute as @a if items entity @s weapon.offhand minecraft:carrot_on_a_stick[minecraft:item_model="minecraft:wheat_seeds",minecraft:custom_data~{lookout:{id:"moss_seed"}}] run tag @s add lookout.oldmoss
clear @a[tag=lookout.oldmoss] minecraft:carrot_on_a_stick[minecraft:custom_data~{lookout:{id:"moss_seed"}}]
execute as @a[tag=lookout.oldmoss] run function lookout:grow/give_moss
tag @a remove lookout.oldmoss
execute as @a unless items entity @s container.* minecraft:carrot_on_a_stick[minecraft:custom_data~{lookout:{id:"moss_seed"}}] unless items entity @s weapon.offhand minecraft:carrot_on_a_stick[minecraft:custom_data~{lookout:{id:"moss_seed"}}] run function lookout:grow/give_moss
execute as @a if items entity @s container.* minecraft:carrot_on_a_stick[minecraft:item_model="minecraft:beetroot_seeds",minecraft:custom_data~{lookout:{id:"dew_seed"}}] run tag @s add lookout.olddew
execute as @a if items entity @s weapon.offhand minecraft:carrot_on_a_stick[minecraft:item_model="minecraft:beetroot_seeds",minecraft:custom_data~{lookout:{id:"dew_seed"}}] run tag @s add lookout.olddew
clear @a[tag=lookout.olddew] minecraft:carrot_on_a_stick[minecraft:custom_data~{lookout:{id:"dew_seed"}}]
execute as @a[tag=lookout.olddew] run function lookout:grow/give_dew
tag @a remove lookout.olddew
execute as @a unless items entity @s container.* minecraft:carrot_on_a_stick[minecraft:custom_data~{lookout:{id:"dew_seed"}}] unless items entity @s weapon.offhand minecraft:carrot_on_a_stick[minecraft:custom_data~{lookout:{id:"dew_seed"}}] run function lookout:grow/give_dew
execute as @a if items entity @s container.* minecraft:carrot_on_a_stick[minecraft:item_model="minecraft:pumpkin_seeds",minecraft:custom_data~{lookout:{id:"puff_seed"}}] run tag @s add lookout.oldpuff
execute as @a if items entity @s weapon.offhand minecraft:carrot_on_a_stick[minecraft:item_model="minecraft:pumpkin_seeds",minecraft:custom_data~{lookout:{id:"puff_seed"}}] run tag @s add lookout.oldpuff
clear @a[tag=lookout.oldpuff] minecraft:carrot_on_a_stick[minecraft:custom_data~{lookout:{id:"puff_seed"}}]
execute as @a[tag=lookout.oldpuff] run function lookout:grow/give_puff
tag @a remove lookout.oldpuff
execute as @a unless items entity @s container.* minecraft:carrot_on_a_stick[minecraft:custom_data~{lookout:{id:"puff_seed"}}] unless items entity @s weapon.offhand minecraft:carrot_on_a_stick[minecraft:custom_data~{lookout:{id:"puff_seed"}}] run function lookout:grow/give_puff
execute as @a unless items entity @s container.* minecraft:carrot_on_a_stick[minecraft:custom_data~{lookout:{id:"tater_seed"}}] unless items entity @s weapon.offhand minecraft:carrot_on_a_stick[minecraft:custom_data~{lookout:{id:"tater_seed"}}] run function lookout:grow/give_tater
execute as @a unless items entity @s container.* minecraft:carrot_on_a_stick[minecraft:custom_data~{lookout:{id:"pea_seed"}}] unless items entity @s weapon.offhand minecraft:carrot_on_a_stick[minecraft:custom_data~{lookout:{id:"pea_seed"}}] run function lookout:grow/give_pea
execute as @a unless items entity @s container.* minecraft:carrot_on_a_stick[minecraft:custom_data~{lookout:{id:"wheat_seed"}}] unless items entity @s weapon.offhand minecraft:carrot_on_a_stick[minecraft:custom_data~{lookout:{id:"wheat_seed"}}] run function lookout:grow/give_wheat
execute as @a unless items entity @s container.* minecraft:carrot_on_a_stick[minecraft:custom_data~{lookout:{id:"sun_seed"}}] unless items entity @s weapon.offhand minecraft:carrot_on_a_stick[minecraft:custom_data~{lookout:{id:"sun_seed"}}] run function lookout:grow/give_sunflower
execute as @a unless items entity @s container.* minecraft:carrot_on_a_stick[minecraft:custom_data~{lookout:{id:"mini_seed"}}] unless items entity @s weapon.offhand minecraft:carrot_on_a_stick[minecraft:custom_data~{lookout:{id:"mini_seed"}}] run function lookout:grow/give_mini
execute as @a unless items entity @s container.* minecraft:carrot_on_a_stick[minecraft:custom_data~{lookout:{id:"collar"}}] unless items entity @s weapon.offhand minecraft:carrot_on_a_stick[minecraft:custom_data~{lookout:{id:"collar"}}] run function lookout:tame/give
advancement revoke @a only lookout:shear_nose
advancement revoke @a only lookout:sit_child
advancement revoke @a only lookout:cuff_villager
advancement revoke @a only lookout:react_place
advancement revoke @a only lookout:react_use
advancement revoke @a only lookout:react_break
advancement revoke @a only lookout:react_crop
advancement revoke @a only lookout:react_summon
advancement revoke @a only lookout:react_breed
advancement revoke @a only lookout:react_trade
advancement revoke @a only lookout:react_boom
scoreboard players enable @a lookout.menu
scoreboard players enable @a lookout.adopt
team add lookout.nocol
team modify lookout.nocol collisionRule never
team modify lookout.nocol seeFriendlyInvisibles false
effect clear @a minecraft:resistance
effect clear @a minecraft:jump_boost
effect clear @a minecraft:speed
effect clear @a minecraft:haste
effect clear @a minecraft:luck
effect clear @a minecraft:strength
effect clear @a minecraft:regeneration
effect clear @a minecraft:fire_resistance
function lookout:stream/clear_studio
