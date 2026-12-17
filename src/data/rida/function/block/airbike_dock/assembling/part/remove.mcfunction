# Since the "macro_get" function succeeded, we know the item is stored and the display can be removed
function rida:block/airbike_dock/assembling/part/macro_remove with storage rida:temp assembling.part

# Give the item back to the player
execute as @p[tag=rida.interacted] run function rida:block/airbike_dock/assembling/on_player/remove

playsound item.bundle.remove_one player @a[distance=..40]

# TODO: Update the dock