# Store the dock's id
scoreboard players operation $id rida.var = @s rida.id

# Store the player's item
execute on target run item replace entity 1af80582-f0f6-4ddd-b1c0-ccaf8beee947 container.0 from entity @s weapon.mainhand

# Check what kind of item was used
scoreboard players reset $item_id rida.var
execute store result score $item_id rida.var run function rida:block/airbike_dock/assembling/on_interaction/get_item_id
# Fail if the item is not handled ($item_id unset)
execute unless score $item_id rida.var = $item_id rida.var run return fail

# Prepare the slot data - we put the display's items in storage to avoid serializing the entity's data every time
data modify storage rida:temp assembling set value {slot:{},slots:[]}
data modify storage rida:temp assembling.slot.slot set from entity @s data.rida.slot
data modify storage rida:temp assembling.slots set from entity @n[type=item_display,tag=rida.airbike_dock_display,distance=..2,predicate=rida:technical/matches_id] item.components."minecraft:container"

# Try to get the current slot - sets $slot_filled to 1 on success or 0 otherwise
# The slot index has been set in the setup function
function rida:block/airbike_dock/assembling/on_interaction/slot_macro_get with storage rida:temp assembling.slot

# Used an empty hand - remove the part from the current slot
execute if score $item_id rida.var matches -1 if score $slot_filled rida.var matches 1 run function rida:block/airbike_dock/assembling/on_interaction/part/remove
# Used a ship part - add the part to the ship
execute if score $item_id rida.var matches 0 if score $slot_filled rida.var matches 0 run function rida:block/airbike_dock/assembling/on_interaction/part/add

# TODO: handle other types of item (dyes, banners, addons, etc...)

# Store the items back into the display
data modify entity @n[type=item_display,tag=rida.airbike_dock_display,distance=..2,predicate=rida:technical/matches_id] item.components."minecraft:container" set from storage rida:temp assembling.slots

data remove entity @s interaction