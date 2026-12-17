tag @s add rida.airbike_dock.assembling

# Store the dock's id
scoreboard players operation $id rida.var = @s rida.id

data remove storage rida:temp assembling

# Create the display
data modify storage rida:temp assembling.part.slot set value "seat"
data modify storage rida:temp assembling.part.rotation set from entity @s Rotation[0]
execute positioned ~ ~1 ~ run function rida:block/airbike_dock/assembling/create_display with storage rida:temp assembling.part
execute positioned ~ ~1 ~ as @n[type=item_display,tag=rida.new,distance=..0.1] run function rida:block/airbike_dock/assembling/on_display/setup with storage rida:temp assembling.part

# Remove the seat item from the player - the item has already been stored
execute as @p[tag=rida.interacted] run function rida:block/airbike_dock/assembling/on_player/add

data modify storage rida:temp assembling.rida.health set value 20f

# TODO: set health from damage
# TODO: set name from custom item name

function rida:block/airbike_dock/assembling/start