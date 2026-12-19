# Get the player's dye id
data modify storage rida:temp assembling.dye.id set from block -30000000 0 1602 Items[{Slot:0b}].id

# Get the part that was interacted with - sets $has_part to 1 on success or 0 otherwise
function rida:block/airbike_dock/assembling/macro_get_part with storage rida:temp assembling.part
execute if score $has_part rida.var matches 0 run return fail

# Get the part's cmd - we need to set a default value in case the component doesn't exists
data modify storage rida:temp assembling.cmd.strings append value ""
data modify storage rida:temp assembling.cmd.strings set from block -30000000 0 1602 Items[{Slot:0b}].components."minecraft:custom_model_data".strings
# Try to set the new dye color - sets $dye_changed to 1 on success or 0 otherwise
execute store success score $dye_changed rida.var run data modify storage rida:temp assembling.cmd.strings[0] set from storage rida:temp assembling.dye.id
execute if score $dye_changed rida.var matches 0 run return fail

# Modify the item's cmd and put it back into the part
data modify block -30000000 0 1602 Items[{Slot:0b}].components."minecraft:custom_model_data" set from storage rida:temp assembling.cmd
function rida:block/airbike_dock/assembling/macro_set_part with storage rida:temp assembling.part

playsound item.dye.use player @a[distance=..40]

# TODO: Update the dock

# Remove the item from the player
execute as @p[tag=rida.interacted] run function rida:entity/player/use_item_count

return 3