tag @s remove rida.airbike_dock.docking

# Store the dock's id
scoreboard players operation $id rida.var = @s rida.id

# Undock the ship
execute as @n[type=cat,tag=rida.ship.docked,distance=..3,predicate=rida:technical/matches_id] run function rida:block/airbike_dock/docking/on_ship/undock

execute if block ~ ~-0.5 ~ crafter run function rida:block/airbike_dock/update