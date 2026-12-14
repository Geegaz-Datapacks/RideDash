tag @s add rida.airbike_dock.assembling

# Store the dock's id
scoreboard players operation $id rida.var = @s rida.id

data remove storage rida:temp assembling
data modify storage rida:temp assembling.rotation set from entity @s Rotation[0]

# Create the display
function rida:block/airbike_dock/assembling/create_display with storage rida:temp assembling
execute positioned ~ ~1 ~ as @n[type=item_display,tag=rida.ship_display,distance=..0.1] run function rida:block/airbike_dock/assembling/on_display/detach

# Get the seat from the player and store its data
execute as @p[tag=rida.interacted] run function rida:block/airbike_dock/assembling/on_player/seat

data modify storage rida:temp assembling.rida.health set value 20f

# TODO: set health from damage
# TODO: set name from custom item name

function rida:block/airbike_dock/assembling/start