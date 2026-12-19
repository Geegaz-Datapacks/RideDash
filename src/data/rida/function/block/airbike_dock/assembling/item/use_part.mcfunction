# Check if the interacted part already exists - sets $has_part to 1 on success or 0 otherwise
function rida:block/airbike_dock/assembling/macro_has_part with storage rida:temp assembling.part
execute if score $has_part rida.var matches 1 run return fail

# Check if this part can be used on this slot - if the command succeeds, it means the slot changed because it wasn't the same one
execute store success score $wrong_part rida.var run data modify storage rida:temp assembling.part.slot set from block -30000000 0 1602 Items[{Slot:0b}].components."minecraft:custom_data".rida.part.slot
execute if score $wrong_part rida.var matches 1 run return fail

# Create the part's display - the slot has already been set from the interaction entity
data modify storage rida:temp assembling.part.rotation set from entity @s Rotation[0]
execute positioned ~ ~0.5 ~ run function rida:block/airbike_dock/assembling/create_display with storage rida:temp assembling.part
execute as @n[type=item_display,tag=rida.new,distance=..1] run function rida:block/airbike_dock/assembling/on_display/setup with storage rida:temp assembling.part

playsound item.armor.equip_iron player @a[distance=..40]

# TODO: Update the dock

# Remove the item from the player
execute as @p[tag=rida.interacted] run function rida:entity/player/use_item_count

return 2