# Get the ship's data:
# - store the bike's health to make sure players fix their bike (store it as durability if the seat is dropped)
# - store the bike's name to put it in the item
# - remove the stats since they're always going to be calculated on assembly
data modify storage rida:temp assembling.rida set from entity @s data.rida
data modify storage rida:temp assembling.rida.health set from entity @s Health
data modify storage rida:temp assembling.rida.name set from entity @s CustomName
data remove storage rida:temp assembling.rida.stats

# Detach the display from the ship and get its items
execute on passengers if entity @s[type=item_display] run function rida:block/airbike_dock/assembling/on_display/detach

# Remove the ship's interaction
execute on passengers if entity @s[type=interaction] run kill @s

# Remove the ship itself
tp @s ~ -1000 ~
kill @s