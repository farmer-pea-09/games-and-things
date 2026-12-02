scoreboard players set @s lookout.use_cam 0
execute if items entity @s weapon.mainhand minecraft:carrot_on_a_stick[minecraft:custom_data~{lookout:{id:"dome"}}] run function lookout:place/begin_dome
execute if items entity @s weapon.mainhand minecraft:carrot_on_a_stick[minecraft:custom_data~{lookout:{id:"night"}}] run function lookout:place/begin_night
execute if items entity @s weapon.mainhand minecraft:carrot_on_a_stick[minecraft:custom_data~{lookout:{id:"spy"}}] run function lookout:place/begin_spy
execute if items entity @s weapon.mainhand minecraft:carrot_on_a_stick[minecraft:custom_data~{lookout:{id:"plush"}}] run function lookout:place/begin_plush
execute if items entity @s weapon.mainhand minecraft:carrot_on_a_stick[minecraft:custom_data~{lookout:{id:"mob"}}] run function lookout:place/begin_mob
execute if items entity @s weapon.mainhand minecraft:carrot_on_a_stick[minecraft:custom_data~{lookout:{id:"block"}}] run function lookout:place/begin_block
execute if items entity @s weapon.mainhand minecraft:carrot_on_a_stick[minecraft:custom_data~{lookout:{id:"thermal"}}] run function lookout:place/begin_thermal
