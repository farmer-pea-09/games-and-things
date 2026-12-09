execute if entity @s[tag=lookout.arrested] run return 0
execute if entity @s[tag=lookout.inmate] run return 0
execute unless entity @s[nbt={NoAI:1b}] run data merge entity @s {NoAI:1b,Invulnerable:1b,PersistenceRequired:1b}
execute if entity @s[tag=lookout.loot] run function lookout:bank/flee
execute if entity @s[tag=!lookout.loot] run function lookout:bank/approach
