tag @s add rida.assembling_display
$tag @s add rida.assembling_display.$(slot)

# Store the id of the parent dock
scoreboard players operation @s rida.id = $id rida.var

# Assume the item has already been stored
item replace entity @s container.0 from block -30000000 0 1602 container.0
# Extract the part data from the item and store it in the display
data modify entity @s data.rida.part set from entity @s item.components."minecraft:custom_data".rida.part

tag @s remove rida.new




