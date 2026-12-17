# Check what kind of item was used
scoreboard players reset $item_id rida.var
execute store result score $item_id rida.var run function rida:block/airbike_dock/assembling/get_item_id
# Fail if the item is not handled ($item_id unset)
execute unless score $item_id rida.var = $item_id rida.var run return fail

# Try to get the interacted part's current item - sets $has_part to 1 on success or 0 otherwise
# If it fails, the item is not changed so container.0 still contains the player's item
function rida:block/airbike_dock/assembling/part/macro_get with storage rida:temp assembling.part

# Used an empty hand - remove the part from the current slot
execute if score $item_id rida.var matches -1 if score $has_part rida.var matches 1 run function rida:block/airbike_dock/assembling/part/remove
# Used a ship part - add the part to the ship
execute if score $item_id rida.var matches 0 if score $has_part rida.var matches 0 run function rida:block/airbike_dock/assembling/part/add

# TODO: handle other types of item (dyes, banners, addons, etc...)