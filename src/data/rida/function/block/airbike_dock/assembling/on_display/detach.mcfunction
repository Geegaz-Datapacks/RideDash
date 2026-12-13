ride @s dismount

tag @s add rida.airbike_dock_display

# Store the id of the parent dock
scoreboard players operation @s rida.id = $id rida.var

# Get the display's items to update the dock
data modify storage rida:temp assembling.slots set from entity @s item.components."minecraft:container"