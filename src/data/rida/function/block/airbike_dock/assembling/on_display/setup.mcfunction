tag @s add rida.assembling_display
$tag @s add rida.assembling_display.$(slot)

# Store the parent dock's id
scoreboard players operation @s rida.id = $id rida.var

# Set the entity's item from the block and get its part data
item replace entity @s container.0 from block -30000000 0 1602 container.0
data modify entity @s data.rida.part set from entity @s item.components."minecraft:custom_data".rida.part

tag @s remove rida.new




