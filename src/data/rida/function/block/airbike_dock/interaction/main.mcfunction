# Get the player's item
item replace block -30000000 0 1602 container.0 from entity @p[tag=rida.interacted] weapon.mainhand

# The dock can only start assembling if a bike is docked, or if we click it with an airbike seat
execute if entity @s[tag=rida.airbike_dock.docking] at @s run return run function rida:block/airbike_dock/assembling/start_docked
execute if entity @s[tag=rida.airbike_dock.assembling] at @s run return run function rida:block/airbike_dock/assembling/stop

# If clicked with a bike seat, force the assembling state
execute if items block -30000000 0 1602 container.0 *[custom_data~{rida:{id:"airbike_seat"}}] at @s run function rida:block/airbike_dock/assembling/start_seat