tag @s add rida.airbike_dock.assembling
tag @s remove rida.airbike_dock.docking

# Store the dock's id
scoreboard players operation $id rida.var = @s rida.id

data remove storage rida:temp assembling

# Disassemble the bike and store its current data
execute as @n[type=cat,tag=rida.ship.docked,distance=..0.1] run function rida:block/airbike_dock/assembling/on_ship/disassemble
# Move the diplays closer to the dock
tp @e[type=item_display,tag=rida.assembling_display,distance=..2,predicate=rida:technical/matches_id] ~ ~0.5 ~

function rida:block/airbike_dock/assembling/start