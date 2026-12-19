# Try to get the interacted part's current item - sets $has_part to 1 on success or 0 otherwise
function rida:block/airbike_dock/assembling/macro_get_part with storage rida:temp assembling.part
execute if score $has_part rida.var matches 0 run return fail

# Since the "macro_get" function succeeded, we know the item is stored and the display can be removed
function rida:block/airbike_dock/assembling/macro_remove_part with storage rida:temp assembling.part

playsound item.bundle.remove_one player @a[distance=..40]

# TODO: Update the dock

# Give the item back to the player
execute as @p[tag=rida.interacted] run function rida:entity/player/get_item

return 1