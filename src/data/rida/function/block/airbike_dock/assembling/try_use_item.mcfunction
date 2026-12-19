# SMITHED: Skip if the item should ignore functionality
execute if items block -30000000 0 1602 container.0 *[custom_data~{smithed:{ignore:{functionality:1b}}}] run return fail
# Try to use an item on the interacted part - make sure to return a number if the item was used successfully !
execute unless items block -30000000 0 1602 container.0 * run return run function rida:block/airbike_dock/assembling/item/use_empty
execute if items block -30000000 0 1602 container.0 *[custom_data~{rida:{part:{}}}] run return run function rida:block/airbike_dock/assembling/item/use_part
execute if items block -30000000 0 1602 container.0 #rida:dyes run return run function rida:block/airbike_dock/assembling/item/use_dye

# TODO: handle other types of item (dyes, banners, addons, etc...)