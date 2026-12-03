scoreboard players set #pool lookout.var 12
function lookout:news/pick
execute if score #pick lookout.var matches 0 run data modify storage lookout:news msg set value "Welcome. I am the mayor of this town."
execute if score #pick lookout.var matches 1 run data modify storage lookout:news msg set value "This grand house is my home."
execute if score #pick lookout.var matches 2 run data modify storage lookout:news msg set value "Bring bread and build houses. Then the town will love you."
execute if score #pick lookout.var matches 3 run data modify storage lookout:news msg set value "Keep the roads safe for the villagers."
execute if score #pick lookout.var matches 4 run data modify storage lookout:news msg set value "The square is in good order today."
execute if score #pick lookout.var matches 5 run data modify storage lookout:news msg set value "My door is open to careful guests."
execute if score #pick lookout.var matches 6 run data modify storage lookout:news msg set value "I counted the beds. We could use another."
execute if score #pick lookout.var matches 7 run data modify storage lookout:news msg set value "The bell is for news, not for games."
execute if score #pick lookout.var matches 8 run data modify storage lookout:news msg set value "Tell me if the north road floods."
execute if score #pick lookout.var matches 9 run data modify storage lookout:news msg set value "A good town starts with full ovens."
execute if score #pick lookout.var matches 10 run data modify storage lookout:news msg set value "I read the notices every morning."
execute if score #pick lookout.var matches 11 run data modify storage lookout:news msg set value "Sit. The grand house has room."
