tag @s remove rida.airbike_dock.assembling

# Store the dock's id
scoreboard players operation $id rida.var = @s rida.id

tag @s add rida.airbike_dock.has_all_parts
# Remove the tag if any part is missing
data modify storage rida:temp assembling.rida set from entity @s data.rida
execute if data storage rida:temp assembling.rida.parts{nose:""} run tag @s remove rida.airbike_dock.has_all_parts
execute if data storage rida:temp assembling.rida.parts{body:""} run tag @s remove rida.airbike_dock.has_all_parts
execute if data storage rida:temp assembling.rida.parts{thruster:""} run tag @s remove rida.airbike_dock.has_all_parts

# If all the parts have been set, assemble the bike - once it's assembled, it will get docked automatically
execute if entity @s[tag=rida.airbike_dock.has_all_parts] run function rida:block/airbike_dock/assembling/create_root
execute as @n[type=cat,tag=rida.ship.assembling,distance=..0.1] run function rida:block/airbike_dock/assembling/on_ship/assemble
# Otherwise, remove the display and drop all the items
execute unless entity @s[tag=rida.airbike_dock.has_all_parts] run function rida:block/airbike_dock/assembling/drop

# Remove the interactions
kill @e[type=interaction,tag=rida.airbike_dock_interaction,distance=..1,predicate=rida:technical/matches_id]

execute if block ~ ~-0.5 ~ crafter run function rida:block/airbike_dock/update