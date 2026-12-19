# Store the data in the dock
data modify entity @s data.rida set from storage rida:temp assembling.rida

# Create the interactions
execute positioned ^ ^ ^0.625 summon interaction run function rida:block/airbike_dock/assembling/on_interaction/setup {part:"nose"}
execute positioned ^ ^ ^ summon interaction run function rida:block/airbike_dock/assembling/on_interaction/setup {part:"body"}
execute positioned ^ ^ ^-0.625 summon interaction run function rida:block/airbike_dock/assembling/on_interaction/setup {part:"thruster"}

# Update the parts and visuals from the display
function rida:block/airbike_dock/assembling/update

execute if block ~ ~-0.5 ~ crafter run function rida:block/airbike_dock/update