# Get the parent dock's id
scoreboard players operation $id rida.var = @s rida.id

# Get the slot that was hit
data remove storage rida:temp assembling
data modify storage rida:temp assembling.part.slot set from entity @s data.rida.slot

# Remove the part and drop the item
execute if entity @s[tag=rida.assembling_interaction.nose] as @n[type=item_display,tag=rida.assembling_display.nose,distance=..2,predicate=rida:technical/matches_id] run function rida:block/airbike_dock/assembling/on_display/drop
execute if entity @s[tag=rida.assembling_interaction.body] as @n[type=item_display,tag=rida.assembling_display.body,distance=..2,predicate=rida:technical/matches_id] run function rida:block/airbike_dock/assembling/on_display/drop
execute if entity @s[tag=rida.assembling_interaction.thruster] as @n[type=item_display,tag=rida.assembling_display.thruster,distance=..2,predicate=rida:technical/matches_id] run function rida:block/airbike_dock/assembling/on_display/drop

data remove entity @s attack


