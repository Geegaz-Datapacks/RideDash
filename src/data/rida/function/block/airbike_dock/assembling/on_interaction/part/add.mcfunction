# Check if this part can be used on this slot - get the interacted slot & the item's slot and compare them
execute store result score $slot rida.var run data get storage rida:temp assembling.slot.slot
execute store result score $part_slot rida.var run function rida:block/airbike_dock/assembling/on_interaction/part/get_slot

execute unless score $slot rida.var = $part_slot rida.var run return fail

# Get the item's data
data modify storage rida:temp assembling.slot.item set from entity 1af80582-f0f6-4ddd-b1c0-ccaf8beee947 item

# Store the item's data
# We can assume the slot doesn't exist yet since we couldn't get its data
data modify storage rida:temp assembling.slots append from storage rida:temp assembling.slot
# Remove the item from the player
execute on target run function rida:block/airbike_dock/assembling/on_player/add

# Update the dock and the display
execute as @n[type=item_display,tag=rida.airbike_dock.assembling,distance=..2,predicate=rida:technical/matches_id] at @s run function rida:block/airbike_dock/assembling/update