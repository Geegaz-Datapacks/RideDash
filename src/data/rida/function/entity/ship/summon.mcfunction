# Set a placeholder id
scoreboard players set $id rida.var -1

data remove storage rida:temp assembling

# Create parts:
# - create the display with the part slot
# - get the item and use it to setup the display
# This is usually done 1 part at a time when assembling the bike

data modify storage rida:temp assembling.part.rotation set from entity @s Rotation[0]

# Seat
data modify storage rida:temp assembling.part.slot set value "seat"
execute positioned ~ ~0.8 ~ run function rida:block/airbike_dock/assembling/create_display with storage rida:temp assembling.part

loot replace block -30000000 0 1602 container.0 loot rida:item/airbike_seat
execute as @n[type=item_display,tag=rida.new,tag=rida.ship_display.seat,distance=..2] run function rida:block/airbike_dock/assembling/on_display/setup with storage rida:temp assembling.part

# Nose
data modify storage rida:temp assembling.part.slot set value "nose"
execute positioned ~ ~0.8 ~ run function rida:block/airbike_dock/assembling/create_display with storage rida:temp assembling.part

loot replace block -30000000 0 1602 container.0 loot rida:item/racer_nose
execute as @n[type=item_display,tag=rida.new,tag=rida.ship_display.nose,distance=..2] run function rida:block/airbike_dock/assembling/on_display/setup with storage rida:temp assembling.part

# Body
data modify storage rida:temp assembling.part.slot set value "body"
execute positioned ~ ~0.8 ~ run function rida:block/airbike_dock/assembling/create_display with storage rida:temp assembling.part

loot replace block -30000000 0 1602 container.0 loot rida:item/racer_body
execute as @n[type=item_display,tag=rida.new,tag=rida.ship_display.body,distance=..2] run function rida:block/airbike_dock/assembling/on_display/setup with storage rida:temp assembling.part

# Thruster
data modify storage rida:temp assembling.part.slot set value "thruster"
execute positioned ~ ~0.8 ~ run function rida:block/airbike_dock/assembling/create_display with storage rida:temp assembling.part

loot replace block -30000000 0 1602 container.0 loot rida:item/racer_thruster
execute as @n[type=item_display,tag=rida.new,tag=rida.ship_display.thruster,distance=..2] run function rida:block/airbike_dock/assembling/on_display/setup with storage rida:temp assembling.part

# Create the ship itself - by default we use the "racer" model since it's the original airbike model

function rida:block/airbike_dock/assembling/create_ship
data modify storage rida:temp assembling.rida set value {health:20f,parts:{nose:"racer",body:"racer",thruster:"racer"}}
# Attach the displays to the newly summoned ship
execute as @e[type=cat,tag=rida.new,distance=..1] run function rida:block/airbike_dock/assembling/on_ship/assemble

kill @s[tag=rida.summon]