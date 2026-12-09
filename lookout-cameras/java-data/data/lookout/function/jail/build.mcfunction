function lookout:jail/build_room
summon minecraft:marker ~4 ~1 ~7 {Tags:["lookout.cell","lookout.jail","lookout.wide"]}
summon minecraft:marker ~9 ~2 ~6 {Tags:["lookout.release","lookout.jail"]}
execute as @a[tag=lookout.mayorwait] run function lookout:jail/give_cuffs
tellraw @a[tag=lookout.mayorwait] {"text":"A jail is open. Sneak and use the handcuffs on a villager, then walk them to the cell. It holds five.","color":"gold"}
playsound minecraft:block.iron_door.close block @a ~4 ~1 ~ 0.7 0.8
