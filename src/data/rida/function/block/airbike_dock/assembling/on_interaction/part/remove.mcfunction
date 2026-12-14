# Since the "get_slot" function succeeded, we know the slot data is stored and can be deleted safely
function rida:block/airbike_dock/assembling/on_interaction/slot_macro_remove with storage rida:temp assembling.slot

# Set the item from its data
data modify entity 1af80582-f0f6-4ddd-b1c0-ccaf8beee947 item set from storage rida:temp assembling.slot.item
# Give the item back to the player
execute on target run function rida:block/airbike_dock/assembling/on_player/remove

# Update the dock and the display
execute as @n[type=item_display,tag=rida.airbike_dock.assembling,distance=..2,predicate=rida:technical/matches_id] at @s run function rida:block/airbike_dock/assembling/update