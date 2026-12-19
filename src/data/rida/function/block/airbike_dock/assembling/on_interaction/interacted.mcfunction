# Get the player's item
execute on target run item replace block -30000000 0 1602 container.0 from entity @s weapon.mainhand

# Get the parent dock's id
scoreboard players operation $id rida.var = @s rida.id

# Get the slot that was interacted with
data remove storage rida:temp assembling
data modify storage rida:temp assembling.part.slot set from entity @s data.rida.slot

# Try to use the item
scoreboard players reset $used_item rida.var
execute store result score $used_item rida.var as @n[type=item_display,tag=rida.airbike_dock.assembling,distance=..2,predicate=rida:technical/matches_id] at @s run function rida:block/airbike_dock/assembling/try_use_item

data remove entity @s interaction


