tag @s add rida.airbike_dock.docking

# Store the dock's id
scoreboard players operation $id rida.var = @s rida.id

# Dock the ship
execute as @n[type=cat,tag=rida.ship,tag=!rida.ridden,distance=..3] run function rida:block/airbike_dock/docking/on_ship/dock

execute if block ~ ~-0.5 ~ crafter run function rida:block/airbike_dock/update