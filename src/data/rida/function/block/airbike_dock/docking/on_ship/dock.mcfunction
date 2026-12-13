# Snap the ship to the dock
tp @s ~ ~ ~ ~90 ~
execute on passengers run rotate @s ~90 ~
# Prevent the ship from moving
data merge entity @s {NoAI:true}

tag @s add rida.ship.docked

# Store the id of the parent dock
scoreboard players operation @s rida.id = $id rida.var

