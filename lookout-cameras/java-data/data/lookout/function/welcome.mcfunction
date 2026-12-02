recipe give @s lookout:dome_camera
recipe give @s lookout:night_camera
recipe give @s lookout:spy_camera
recipe give @s lookout:tablet
recipe give @s lookout:block_camera
recipe give @s lookout:plush_camera
recipe give @s lookout:mob_camera
recipe give @s lookout:thermal_camera
tag @s add lookout.ready
tellraw @s [{"text":"Lookout Cameras","bold":true,"color":"aqua"},{"text":" is on. Craft a dome, night, spy, block, plush, mob, or thermal camera, and a tablet. Rename a camera in an anvil before you place it. Operators can run /function lookout:kit.","color":"gray"}]
