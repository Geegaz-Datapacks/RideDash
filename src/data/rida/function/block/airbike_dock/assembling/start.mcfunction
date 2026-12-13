tag @s add rida.airbike_dock.assembling
tag @s remove rida.airbike_dock.docking

# Store the dock's id
scoreboard players operation $id rida.var = @s rida.id

# Disassemble the bike and store its current data and the display's items
execute as @n[type=cat,tag=rida.ship.docked,distance=..0.1] run function rida:block/airbike_dock/assembling/on_ship/disassemble
data modify entity @s data.rida set from storage rida:temp assembling.rida
# Create the interactions
execute positioned ^1 ^ ^ summon interaction run function rida:block/airbike_dock/assembling/on_interaction/setup {slot:0}
execute positioned ^ ^ ^ summon interaction run function rida:block/airbike_dock/assembling/on_interaction/setup {slot:1}
execute positioned ^-1 ^ ^ summon interaction run function rida:block/airbike_dock/assembling/on_interaction/setup {slot:2}

# Update the parts and visuals from the display
function rida:block/airbike_dock/assembling/update

execute if block ~ ~-0.5 ~ crafter run function rida:block/airbike_dock/update