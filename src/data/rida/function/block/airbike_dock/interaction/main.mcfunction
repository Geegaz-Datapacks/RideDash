# The dock can only start assembling if a bike is docked, or if we click it with an airbike seat
execute if entity @s[tag=rida.airbike_dock.docking] at @s run return run function rida:block/airbike_dock/assembling/start
# TODO: handle airbike seat
execute if entity @s[tag=rida.airbike_dock.assembling] at @s run return run function rida:block/airbike_dock/assembling/stop