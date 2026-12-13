# Apply the data 
data modify entity @s data.rida set from storage rida:temp assembling.rida
# Create the interactions
execute positioned ^ ^ ^1 summon interaction run function rida:block/airbike_dock/assembling/on_interaction/setup {slot:0}
execute positioned ^ ^ ^ summon interaction run function rida:block/airbike_dock/assembling/on_interaction/setup {slot:1}
execute positioned ^ ^ ^-1 summon interaction run function rida:block/airbike_dock/assembling/on_interaction/setup {slot:2}

# Update the parts and visuals from the display
function rida:block/airbike_dock/assembling/update

execute if block ~ ~-0.5 ~ crafter run function rida:block/airbike_dock/update