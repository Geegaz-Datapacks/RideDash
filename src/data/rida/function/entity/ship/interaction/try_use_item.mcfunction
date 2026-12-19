# SMITHED: Skip if the item should ignore functionality
execute if items block -30000000 0 1602 container.0 *[custom_data~{smithed:{ignore:{functionality:1b}}}] run return fail

# Try to use the item on the vehicle - make sure to return a number if the item was used successfully !
execute if items block -30000000 0 1602 container.0 minecraft:fire_charge run return run function rida:entity/ship/interaction/item/use_fire_charge
execute if items block -30000000 0 1602 container.0 minecraft:iron_ingot run return run function rida:entity/ship/interaction/item/use_iron_ingot
execute if items block -30000000 0 1602 container.0 #minecraft:banners run return run function rida:entity/ship/interaction/item/use_banner
execute if items block -30000000 0 1602 container.0 #minecraft:axes run return run function rida:entity/ship/interaction/item/use_axe

# TODO: handle dyes while assembling (since each part can now be colored separately)

# TODO: handle other types of item (addons...)