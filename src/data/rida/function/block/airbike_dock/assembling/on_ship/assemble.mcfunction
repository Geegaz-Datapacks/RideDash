# Attach the displays
execute as @e[type=item_display,tag=rida.assembling_display,distance=..2,predicate=rida:technical/matches_id] run function rida:block/airbike_dock/assembling/on_display/attach with entity @s data.rida.part

# Apply the stored health
data modify entity @s Health set from storage rida:temp assembling.rida.health
data remove storage rida:temp assembling.rida.health

function rida:block/airbike_dock/assembling/on_ship/apply_stats

# Apply the data back to the ship
data modify entity @s data.rida set from storage rida:temp assembling.rida

tag @s remove rida.new