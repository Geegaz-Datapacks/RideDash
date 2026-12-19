# Remove the dropper's item
kill @e[type=item,distance=..2,nbt={Age:0s,Item:{id:"minecraft:crafter"}}]
kill @e[type=item,distance=..2,nbt={Age:1s,Item:{id:"minecraft:crafter"}}]

# Cleanup the dock state
execute if entity @s[tag=rida.airbike_dock.assembling] at @s run function rida:block/airbike_dock/assembling/stop
execute if entity @s[tag=rida.airbike_dock.docking] at @s run function rida:block/airbike_dock/docking/stop

# Spawn the actual item
loot spawn ~ ~ ~ loot rida:item/airbike_dock

kill @s