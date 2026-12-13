data merge entity @s {height:2}

tag @s add rida.airbike_dock_interaction
$data modify entity @s data.rida.slot set value $(slot)

# Store the id of the parent dock
scoreboard players operation @s rida.id = $id rida.var
