kill @e[type=minecraft:chest_minecart,tag=lookout.hold]
summon minecraft:chest_minecart ~ ~ ~ {Tags:["lookout.hold"],NoGravity:1b,Silent:1b,Invulnerable:1b}
item replace entity @e[type=minecraft:chest_minecart,tag=lookout.hold,limit=1,sort=nearest] container.0 from entity @s weapon.offhand
item replace entity @s weapon.offhand with minecraft:air
loot replace entity @s weapon.offhand loot lookout:head
data modify storage lookout:friend name set value "A player"
data modify storage lookout:friend name set from entity @s equipment.offhand.components."minecraft:profile".name
execute if data entity @e[type=minecraft:chest_minecart,tag=lookout.hold,limit=1,sort=nearest] Items[0] run item replace entity @s weapon.offhand from entity @e[type=minecraft:chest_minecart,tag=lookout.hold,limit=1,sort=nearest] container.0
execute unless data entity @e[type=minecraft:chest_minecart,tag=lookout.hold,limit=1,sort=nearest] Items[0] run item replace entity @s weapon.offhand with minecraft:air
kill @e[type=minecraft:chest_minecart,tag=lookout.hold]
