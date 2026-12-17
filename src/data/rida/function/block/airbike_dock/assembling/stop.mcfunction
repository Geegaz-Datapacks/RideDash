tag @s remove rida.airbike_dock.assembling

# Store the dock's id
scoreboard players operation $id rida.var = @s rida.id

# Get the number of parts
execute store result score $parts rida.var if entity @e[type=item_display,tag=rida.assembling_display,distance=..2,predicate=rida:technical/matches_id]

# If all the parts have been set, assemble the bike - once it's assembled, it will get docked automatically
execute if score $parts rida.var matches 4 run data modify storage rida:temp assembling.rida set from entity @s data.rida
execute if score $parts rida.var matches 4 run function rida:block/airbike_dock/assembling/create_ship
execute as @n[type=cat,tag=rida.new,distance=..0.1] run function rida:block/airbike_dock/assembling/on_ship/assemble
# Otherwise, remove the displays and drop all the items
execute unless score $parts rida.var matches 4 as @e[type=item_display,tag=rida.assembling_display,distance=..2,predicate=rida:technical/matches_id] run function rida:block/airbike_dock/assembling/on_display/drop

# Remove the interactions
kill @e[type=interaction,tag=rida.assembling_interaction,distance=..1,predicate=rida:technical/matches_id]

execute if block ~ ~-0.5 ~ crafter run function rida:block/airbike_dock/update