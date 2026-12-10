data remove storage rida:temp interaction
# SMITHED: Skip if the item should ignore functionality
execute if items entity 1af80582-f0f6-4ddd-b1c0-ccaf8beee947 container.0 *[custom_data~{smithed:{ignore:{functionality:1b}}}] run return fail
# Try to use the item on the vehicle
execute if items entity 1af80582-f0f6-4ddd-b1c0-ccaf8beee947 container.0 #rida:dyes run return run function rida:entity/ship/interaction/item/use_dye
execute if items entity 1af80582-f0f6-4ddd-b1c0-ccaf8beee947 container.0 #minecraft:banners run return run function rida:entity/ship/interaction/item/use_banner
execute if items entity 1af80582-f0f6-4ddd-b1c0-ccaf8beee947 container.0 minecraft:fire_charge run return run function rida:entity/ship/interaction/item/use_fire_charge
execute if items entity 1af80582-f0f6-4ddd-b1c0-ccaf8beee947 container.0 minecraft:iron_ingot run return run function rida:entity/ship/interaction/item/use_iron_ingot
execute if items entity 1af80582-f0f6-4ddd-b1c0-ccaf8beee947 container.0 #minecraft:axes run return run function rida:entity/ship/interaction/item/use_axe