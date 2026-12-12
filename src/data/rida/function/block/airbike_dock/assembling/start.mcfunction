tag @s add rida.airbike_dock.assembling
tag @s remove rida.airbike_dock.docking

# Get the dock's selector to store it in the interactions
data modify storage rida:temp dock.selector set from entity @s data.rida.selector

data remove storage rida:temp dock.assembling
# Create the interactions and store their selectors
execute positioned ^1 ^ ^ summon interaction run function rida:block/airbike_dock/assembling/on_interaction/setup {part:"nose"}
execute positioned ^ ^ ^ summon interaction run function rida:block/airbike_dock/assembling/on_interaction/setup {part:"body"}
execute positioned ^-1 ^ ^ summon interaction run function rida:block/airbike_dock/assembling/on_interaction/setup {part:"thruster"}
# Disassemble the bike and store the display's selector
execute as @n[type=cat,tag=rida.ship,distance=..0.1] run function rida:block/airbike_dock/assembling/on_ship/disassemble

# Store all the selectors in the dock
data modify entity @s data.rida.assembling set from storage rida:temp dock.assembling

function rida:block/airbike_dock/update