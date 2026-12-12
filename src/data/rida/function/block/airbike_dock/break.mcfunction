# Remove the dropper's item
execute align xyz run kill @e[type=item,dx=0,nbt={Item:{id:"minecraft:crafter"}}]

# Cleanup the dock state
execute if entity @s[tag=rida.airbike_dock.assembling] at @s run function rida:block/airbike_dock/assembling/stop
execute if entity @s[tag=rida.airbike_dock.docking] at @s run function rida:block/airbike_dock/docking/stop

# Spawn the actual item
loot spawn ~ ~ ~ loot rida:item/airbike_dock

kill @s