# Get the player's item
item replace entity 1af80582-f0f6-4ddd-b1c0-ccaf8beee947 container.0 from entity @p[tag=rida.interacted] weapon.mainhand

# The dock can only start assembling if a bike is docked, or if we click it with an airbike seat
execute if entity @s[tag=rida.airbike_dock.docking] at @s run return run function rida:block/airbike_dock/assembling/start_docked
execute if entity @s[tag=rida.airbike_dock.assembling] at @s run return run function rida:block/airbike_dock/assembling/stop

# If clicked with a bike seat, force the assembling state
execute if items entity 1af80582-f0f6-4ddd-b1c0-ccaf8beee947 container.0 *[custom_data~{rida:{id:"airbike_seat"}}] at @s run function rida:block/airbike_dock/assembling/start_seat