data merge entity @s {height:2}

rotate @s ~ ~

tag @s add rida.assembling_interaction
$tag @s add rida.assembling_interaction.$(part)
$data modify entity @s data.rida.slot set value $(part)

# Store the id of the parent dock
scoreboard players operation @s rida.id = $id rida.var
