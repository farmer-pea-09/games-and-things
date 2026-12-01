scoreboard players set @s lookout.use_tab 0
execute if items entity @s weapon.mainhand minecraft:warped_fungus_on_a_stick[minecraft:custom_data~{lookout:{id:"tablet"}}] run function lookout:tablet/open
