scoreboard players set @s lookout.use_cam 0
execute if items entity @s weapon.mainhand minecraft:carrot_on_a_stick[minecraft:custom_data~{lookout:{id:"can"}}] run function lookout:grow/water
execute if items entity @s weapon.mainhand minecraft:carrot_on_a_stick[minecraft:custom_data~{lookout:{id:"moss_seed"}}] run function lookout:grow/plant_moss
execute if items entity @s weapon.mainhand minecraft:carrot_on_a_stick[minecraft:custom_data~{lookout:{id:"dew_seed"}}] run function lookout:grow/plant_dew
execute if items entity @s weapon.mainhand minecraft:carrot_on_a_stick[minecraft:custom_data~{lookout:{id:"puff_seed"}}] run function lookout:grow/plant_puff
execute if items entity @s weapon.mainhand minecraft:carrot_on_a_stick[minecraft:custom_data~{lookout:{id:"tater_seed"}}] run function lookout:grow/plant_tater
execute if items entity @s weapon.mainhand minecraft:carrot_on_a_stick[minecraft:custom_data~{lookout:{id:"pea_seed"}}] run function lookout:grow/plant_pea
execute if items entity @s weapon.mainhand minecraft:carrot_on_a_stick[minecraft:custom_data~{lookout:{id:"wheat_seed"}}] run function lookout:grow/plant_wheat
execute if items entity @s weapon.mainhand minecraft:carrot_on_a_stick[minecraft:custom_data~{lookout:{id:"sun_seed"}}] run function lookout:grow/plant_sunflower
execute if items entity @s weapon.mainhand minecraft:carrot_on_a_stick[minecraft:custom_data~{lookout:{id:"mini_seed"}}] run function lookout:grow/plant_mini
execute if items entity @s weapon.mainhand minecraft:carrot_on_a_stick[minecraft:custom_data~{lookout:{id:"collar"}}] run function lookout:tame/use
execute if items entity @s weapon.mainhand minecraft:carrot_on_a_stick[minecraft:custom_data~{lookout:{id:"nose"}}] run function lookout:news/nose_use
execute if items entity @s weapon.mainhand minecraft:carrot_on_a_stick[minecraft:custom_data~{lookout:{id:"news"}}] run function lookout:news/read
execute if items entity @s weapon.mainhand minecraft:carrot_on_a_stick[minecraft:custom_data~{lookout:{id:"pass"}}] run function lookout:secure/use_pass
execute if items entity @s weapon.mainhand minecraft:carrot_on_a_stick[minecraft:custom_data~{lookout:{id:"lock"}}] run function lookout:secure/begin_lock
execute if items entity @s weapon.mainhand minecraft:carrot_on_a_stick[minecraft:custom_data~{lookout:{id:"monitor"}}] run function lookout:secure/begin_monitor
execute if items entity @s weapon.mainhand minecraft:carrot_on_a_stick[minecraft:custom_data~{lookout:{id:"beam"}}] run function lookout:secure/begin_beam
execute if items entity @s weapon.mainhand minecraft:carrot_on_a_stick[minecraft:custom_data~{lookout:{id:"signal"}}] run function lookout:secure/begin_signal
execute if items entity @s weapon.mainhand minecraft:carrot_on_a_stick[minecraft:custom_data~{lookout:{id:"sentry"}}] run function lookout:secure/begin_sentry
execute if items entity @s weapon.mainhand minecraft:carrot_on_a_stick[minecraft:custom_data~{lookout:{id:"drone"}}] run function lookout:secure/begin_drone
execute if items entity @s weapon.mainhand minecraft:carrot_on_a_stick[minecraft:custom_data~{lookout:{id:"turret"}}] run function lookout:secure/begin_turret
execute if items entity @s weapon.mainhand minecraft:carrot_on_a_stick[minecraft:custom_data~{lookout:{id:"remote"}}] run function lookout:secure/use_remote
execute if items entity @s weapon.mainhand minecraft:carrot_on_a_stick[minecraft:custom_data~{lookout:{id:"plate"}}] run function lookout:secure/begin_plate
execute if items entity @s weapon.mainhand minecraft:carrot_on_a_stick[minecraft:custom_data~{lookout:{id:"dome"}}] run function lookout:place/begin_dome
execute if items entity @s weapon.mainhand minecraft:carrot_on_a_stick[minecraft:custom_data~{lookout:{id:"night"}}] run function lookout:place/begin_night
execute if items entity @s weapon.mainhand minecraft:carrot_on_a_stick[minecraft:custom_data~{lookout:{id:"spy"}}] run function lookout:place/begin_spy
execute if items entity @s weapon.mainhand minecraft:carrot_on_a_stick[minecraft:custom_data~{lookout:{id:"plush"}}] run function lookout:place/begin_plush
execute if items entity @s weapon.mainhand minecraft:carrot_on_a_stick[minecraft:custom_data~{lookout:{id:"mob"}}] run function lookout:place/begin_mob
execute if items entity @s weapon.mainhand minecraft:carrot_on_a_stick[minecraft:custom_data~{lookout:{id:"block"}}] run function lookout:place/begin_block
execute if items entity @s weapon.mainhand minecraft:carrot_on_a_stick[minecraft:custom_data~{lookout:{id:"thermal"}}] run function lookout:place/begin_thermal
execute if items entity @s weapon.mainhand minecraft:carrot_on_a_stick[minecraft:custom_data~{lookout:{id:"pot"}}] run scoreboard players set #kind lookout.var 6
execute if items entity @s weapon.mainhand minecraft:carrot_on_a_stick[minecraft:custom_data~{lookout:{id:"pot"}}] run function lookout:stream/ray
execute if items entity @s weapon.mainhand minecraft:carrot_on_a_stick[minecraft:custom_data~{lookout:{id:"potion"}}] run scoreboard players set #kind lookout.var 7
execute if items entity @s weapon.mainhand minecraft:carrot_on_a_stick[minecraft:custom_data~{lookout:{id:"potion"}}] run function lookout:stream/ray
execute if items entity @s weapon.mainhand minecraft:carrot_on_a_stick[minecraft:custom_data~{lookout:{id:"trophy"}}] run scoreboard players set #kind lookout.var 8
execute if items entity @s weapon.mainhand minecraft:carrot_on_a_stick[minecraft:custom_data~{lookout:{id:"trophy"}}] run function lookout:stream/ray
execute if items entity @s weapon.mainhand minecraft:carrot_on_a_stick[minecraft:custom_data~{lookout:{id:"stand"}}] run scoreboard players set #kind lookout.var 9
execute if items entity @s weapon.mainhand minecraft:carrot_on_a_stick[minecraft:custom_data~{lookout:{id:"stand"}}] run function lookout:stream/ray
execute if items entity @s weapon.mainhand minecraft:carrot_on_a_stick[minecraft:custom_data~{lookout:{id:"snack"}}] run scoreboard players set #kind lookout.var 10
execute if items entity @s weapon.mainhand minecraft:carrot_on_a_stick[minecraft:custom_data~{lookout:{id:"snack"}}] run function lookout:stream/ray
execute if items entity @s weapon.mainhand minecraft:carrot_on_a_stick[minecraft:custom_data~{lookout:{id:"frame"}}] run scoreboard players set #kind lookout.var 11
execute if items entity @s weapon.mainhand minecraft:carrot_on_a_stick[minecraft:custom_data~{lookout:{id:"frame"}}] run function lookout:stream/ray
execute if items entity @s weapon.mainhand minecraft:carrot_on_a_stick[minecraft:custom_data~{lookout:{id:"candle"}}] run scoreboard players set #kind lookout.var 12
execute if items entity @s weapon.mainhand minecraft:carrot_on_a_stick[minecraft:custom_data~{lookout:{id:"candle"}}] run function lookout:stream/ray
execute if items entity @s weapon.mainhand minecraft:carrot_on_a_stick[minecraft:custom_data~{lookout:{id:"cushion"}}] run scoreboard players set #kind lookout.var 13
execute if items entity @s weapon.mainhand minecraft:carrot_on_a_stick[minecraft:custom_data~{lookout:{id:"cushion"}}] run function lookout:stream/ray
