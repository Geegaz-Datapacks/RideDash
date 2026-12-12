# Remove the dropper's item
execute align xyz run kill @e[type=item,dx=0,nbt={Item:{id:"minecraft:crafter"}}]

# Spawn the actual item
loot spawn ~ ~ ~ loot rida:item/airbike_dock

kill @s