# Store the ship's health to make sure players fix their bike (store it as durability if the seat is dropped)
data modify storage rida:temp assembling.rida set from entity @s data.rida
data modify storage rida:temp assembling.rida.health set from entity @s Health
# Remove the stats since they're always going to be calculated on assembly
data remove storage rida:temp assembling.rida.stats

# Detach the display from the ship
execute on passengers if entity @s[type=item_display,tag=rida.ship_display] run function rida:block/airbike_dock/assembling/on_display/detach with entity @s data.rida.part

# Remove the ship's interaction
execute on passengers if entity @s[type=interaction] run kill @s

# Remove the ship itself
tp @s ~ -1000 ~
kill @s