# Attach the display and get all the parts data
execute positioned ~ ~1 ~ as @n[type=item_display,tag=rida.airbike_dock_display,distance=..0.1,predicate=rida:technical/matches_id] run function rida:block/airbike_dock/assembling/on_display/attach

# Apply the stored data
data modify entity @s Health set from storage rida:temp assembling.rida.health
data remove storage rida:temp assembling.rida.health

# TODO: calculate stats from the parts
# TODO: apply the stats
# TODO: set custom name

data modify entity @s data.rida set from storage rida:temp assembling.rida

tag @s remove rida.ship.assembling