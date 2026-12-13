# Snap the ship to the dock
tp @s ~ ~ ~
execute on passengers run rotate @s ~ ~
# Prevent the ship from moving
data merge entity @s {NoAI:true}

tag @s add rida.ship.docked

# Store the id of the parent dock
scoreboard players operation @s rida.id = $id rida.var

