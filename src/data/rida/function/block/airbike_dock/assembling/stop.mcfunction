tag @s remove rida.airbike_dock.assembling

# Get the assembling selectors from the dock
data modify storage rida:temp dock.assembling set from entity @s data.rida.assembling

# Assemble the bike
# TODO: check if the bike can be assembled and drop the items otherwise
# NOTE: once the bike is assembled, it will get docked automatically
function rida:block/airbike_dock/assembling/create_root
execute as @n[type=cat,tag=rida.ship,distance=..0.1] run function rida:block/airbike_dock/assembling/on_ship/assemble with storage rida:temp dock.assembling

# Remove the interactions
function rida:block/airbike_dock/assembling/on_interaction/remove with storage rida:temp dock.assembling

function rida:block/airbike_dock/update