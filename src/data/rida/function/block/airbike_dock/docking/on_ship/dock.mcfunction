# Snap the ship to the dock
tp @s ~ ~ ~
execute on passengers run rotate @s ~ ~
# Prevent the ship from moving
data merge entity @s {NoAI:true}

tag @s add rida.ship.docked

# Store the parent dock's id
scoreboard players operation @s rida.id = $id rida.var

